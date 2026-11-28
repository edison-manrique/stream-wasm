export interface TimelineSegmentRef {
  uri: string;
  sequence: number;
}

export interface LiveTrackCursorState {
  seenUris: Set<string>;
  seenUriOrder: string[];
  maxEnqueuedSequence: number | null;
  pendingResetCount: number;
}

export interface BufferedTimeRange {
  start: number;
  end: number;
}

const MAX_SEEN_URIS = 300;
const SEQUENCE_RESET_GAP_THRESHOLD = 50;

export function createLiveTrackCursor(): LiveTrackCursorState {
  return {
    seenUris: new Set<string>(),
    seenUriOrder: [],
    maxEnqueuedSequence: null,
    pendingResetCount: 0,
  };
}

export function recordCursorSegment(state: LiveTrackCursorState, seg: TimelineSegmentRef): void {
  if (!state.seenUris.has(seg.uri)) {
    state.seenUris.add(seg.uri);
    state.seenUriOrder.push(seg.uri);
    if (state.seenUriOrder.length > MAX_SEEN_URIS) {
      const evicted = state.seenUriOrder.shift();
      if (evicted !== undefined) {
        state.seenUris.delete(evicted);
      }
    }
  }
  if (state.maxEnqueuedSequence === null || seg.sequence > state.maxEnqueuedSequence) {
    state.maxEnqueuedSequence = seg.sequence;
  }
}

/**
 * Seeds the cursor with the entire initial live manifest so skipped warm-up
 * segments before `startIdx` are remembered and never enqueued out-of-order
 * if a CDN edge returns an older playlist snapshot on a later poll.
 */
export function seedInitialLiveWindow<T extends TimelineSegmentRef>(
  segments: T[],
  startIdx: number,
  state: LiveTrackCursorState,
): T[] {
  const safeStart = Math.max(0, Math.min(startIdx, segments.length));
  for (let i = 0; i < segments.length; i++) {
    recordCursorSegment(state, segments[i]);
  }
  state.pendingResetCount = 0;
  return segments.slice(safeStart);
}

/**
 * Selects strictly newer segments from a live manifest poll.
 *
 * Uses URI overlap first so both stale CDN edge responses (which repeat or lag
 * behind already-seen URIs) and broken servers that hardcode MEDIA-SEQUENCE:0
 * advance cleanly without out-of-order appends.
 */
export function selectNewLiveSegments<T extends TimelineSegmentRef>(
  segments: T[],
  state: LiveTrackCursorState,
): T[] {
  if (segments.length === 0) return [];

  let lastKnownUriIdx = -1;
  for (let i = segments.length - 1; i >= 0; i--) {
    if (state.seenUris.has(segments[i].uri)) {
      lastKnownUriIdx = i;
      break;
    }
  }

  if (lastKnownUriIdx >= 0) {
    state.pendingResetCount = 0;
    const anchorSeq = segments[lastKnownUriIdx].sequence;
    const selected: T[] = [];
    for (let i = lastKnownUriIdx + 1; i < segments.length; i++) {
      const seg = segments[i];
      if (state.seenUris.has(seg.uri)) continue;
      if (anchorSeq > 0 && seg.sequence < anchorSeq) continue;
      selected.push(seg);
      recordCursorSegment(state, seg);
    }
    return selected;
  }

  // No URI overlap with previously seen segments
  const maxSeq = state.maxEnqueuedSequence;
  if (maxSeq === null) {
    state.pendingResetCount = 0;
    for (const seg of segments) {
      recordCursorSegment(state, seg);
    }
    return segments.slice();
  }

  const listMaxSeq = segments[segments.length - 1].sequence;
  if (listMaxSeq <= maxSeq) {
    // Small lag behind maxEnqueuedSequence indicates a stale CDN edge cache node
    if (maxSeq - listMaxSeq < SEQUENCE_RESET_GAP_THRESHOLD) {
      state.pendingResetCount = 0;
      return [];
    }

    // Huge backwards sequence jump: wait for two consecutive confirming polls
    // to distinguish a genuine encoder restart from a single stale edge node.
    state.pendingResetCount++;
    if (state.pendingResetCount < 2) {
      return [];
    }
    state.pendingResetCount = 0;
    state.maxEnqueuedSequence = null;
    for (const seg of segments) {
      recordCursorSegment(state, seg);
    }
    return segments.slice();
  }

  state.pendingResetCount = 0;
  const selected: T[] = [];
  for (const seg of segments) {
    if (seg.sequence > maxSeq && !state.seenUris.has(seg.uri)) {
      selected.push(seg);
      recordCursorSegment(state, seg);
    }
  }
  return selected;
}

export function computeBufferedAhead(ranges: BufferedTimeRange[], currentTime: number): number {
  let total = 0;
  for (let i = 0; i < ranges.length; i++) {
    const r = ranges[i];
    if (r.end > currentTime - 0.1) {
      total += Math.max(0, r.end - Math.max(r.start, currentTime));
    }
  }
  return total;
}

/**
 * Finds a safe forward target timestamp if HTMLVideoElement playback is blocked
 * before the buffered window, stranded inside an MSE micro-gap, or stalled near
 * a range boundary / frame drop with valid buffered media ahead.
 */
export function findGapJumpTarget(
  ranges: BufferedTimeRange[],
  currentTime: number,
  readyState: number,
  isPaused: boolean,
  stalledMs: number,
): number | null {
  if (ranges.length === 0 || isPaused) return null;

  const first = ranges[0];
  if (currentTime < first.start - 0.1) {
    return Math.min(first.end, first.start + 0.05);
  }

  for (let i = 0; i < ranges.length - 1; i++) {
    const curRange = ranges[i];
    const nextRange = ranges[i + 1];

    // Inside a gap between curRange and nextRange
    if (currentTime >= curRange.end - 0.05 && currentTime < nextRange.start) {
      if (currentTime >= curRange.end - 0.02 || readyState <= 2 || stalledMs >= 450) {
        return Math.min(nextRange.end, nextRange.start + 0.05);
      }
    }

    // Approaching the tail of curRange while stalled/waiting
    if (
      currentTime >= curRange.start &&
      currentTime < curRange.end &&
      curRange.end - currentTime <= 0.35 &&
      (readyState <= 2 || stalledMs >= 700)
    ) {
      return Math.min(nextRange.end, nextRange.start + 0.05);
    }
  }

  if (!isPaused && readyState <= 2 && stalledMs >= 1500) {
    const last = ranges[ranges.length - 1];
    if (currentTime + 0.3 < last.end) {
      for (let i = 0; i < ranges.length; i++) {
        if (currentTime < ranges[i].start) {
          return Math.min(ranges[i].end, ranges[i].start + 0.05);
        }
        if (currentTime <= ranges[i].end && i + 1 < ranges.length) {
          return Math.min(ranges[i + 1].end, ranges[i + 1].start + 0.05);
        }
      }
      const nudge = Math.min(last.end - 0.1, currentTime + 0.15);
      if (nudge > currentTime + 0.04) {
        return nudge;
      }
    }
  }

  return null;
}
