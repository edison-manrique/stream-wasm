/**
 * ═══════════════════════════════════════════════════════════════════════════
 *  arena.ts — Arena global zero-alloc para stream-wasm HLS/MPEG-TS/Audio WASM
 * ═══════════════════════════════════════════════════════════════════════════
 *
 * Reserva TODO en el DATA SEGMENT (`memory.data`): NUNCA heap.alloc, NUNCA
 * memory.grow en tiempo de ejecución. Regiones disjuntas fijas:
 *
 *   1) PARAM_IN       I/O entrada (1 KiB)
 *   2) PARAM_OUT      I/O salida & telemetría (1 KiB)
 *   3) SCRATCH_WORK   Arena bump save/restore para RBSP/headers (32 KiB)
 *   4) CRC32_TABLE    Tabla IEEE CRC32 precomputada (1 KiB)
 *   5) TS_INPUT       Buffer de entrada MPEG-TS / AAC ADTS (16 MiB)
 *   6) DEMUX_SOA      PES Video/Audio + SPS/PPS + ADTS carry + Carriles SoA
 *   7) SPECTRUM_IO    Buffer dedicado para bins FFT (1 KiB) + salida f32 (256 B)
 *   8) AUDIO_MDAT     Staging de frames AAC crudos (1 MiB)
 *   9) FMP4_OUT       Init ftyp+moov (8 KiB) + Media zero-copy [moof][mdat] (16 MiB)
 */

// ═══════════════════════════════════════════════════════════════════════════
// CAPACIDAD ESTÁTICA Y TAMAÑOS (alineados a 16 bytes)
// ═══════════════════════════════════════════════════════════════════════════

export const MAX_VIDEO_SAMPLES: i32 = 2048;
export const MAX_AUDIO_SAMPLES: i32 = 4096;
export const MAX_AU_NALUS: i32 = 1024;
export const MAX_SPECTRUM_BINS: i32 = 64;
export const SPECTRUM_IN_SIZE: usize = 1024;       // 1 KiB FFT input aislado de TS_INPUT
export const MAX_SPS_PPS_BYTES: usize = 256;
export const VIDEO_HDR_BUF_SIZE: usize = 320;
export const ADTS_CARRY_SIZE: usize = 8192;        // 8 KiB remanente ADTS entre segmentos

export const PARAM_IN_SIZE: usize = 1024;          // 1 KiB
export const PARAM_OUT_SIZE: usize = 1024;         // 1 KiB
export const WORK_SIZE: usize = 32768;             // 32 KiB bump scratch
export const CRC32_TABLE_SIZE: usize = 1024;       // 256 x u32 lookup table

export const TS_INPUT_SIZE: usize = 16777216;      // 16 MiB max segment input
export const VIDEO_PES_SIZE: usize = 4194304;      // 4 MiB PES reassembly
export const AUDIO_PES_SIZE: usize = 262144;       // 256 KiB PES reassembly

// Video SoA: u64 pts + u64 dts + i32 off + i32 size + u8 key (sin V_DUR: pase fusionado en trun)
export const V_U64_BYTES: usize = (<usize>MAX_VIDEO_SAMPLES) << 3;
export const V_U32_BYTES: usize = (<usize>MAX_VIDEO_SAMPLES) << 2;
export const V_U8_BYTES: usize = <usize>MAX_VIDEO_SAMPLES;
export const VIDEO_SOA_SIZE: usize = V_U64_BYTES * 2 + V_U32_BYTES * 2 + V_U8_BYTES;
export const AU_NAL_BYTES: usize = (<usize>MAX_AU_NALUS) << 2;

// Audio SoA: u64 pts + i32 off + i32 size + u32 dur
export const A_U64_BYTES: usize = (<usize>MAX_AUDIO_SAMPLES) << 3;
export const A_U32_BYTES: usize = (<usize>MAX_AUDIO_SAMPLES) << 2;
export const AUDIO_SOA_SIZE: usize = A_U64_BYTES + A_U32_BYTES * 3;

export const SPECTRUM_OUT_SIZE: usize = (<usize>MAX_SPECTRUM_BINS) << 2; // 256 B f32

export const MOOF_RESERVE: usize = 81920;          // 80 KiB reservados para moof + 8B header mdat
export const INIT_OUT_CAP: usize = 8192;           // 8 KiB
export const MEDIA_OUT_CAP: usize = 16777216;      // 16 MiB
export const VIDEO_MDAT_CAP: usize = MEDIA_OUT_CAP - MOOF_RESERVE; // escritura zero-copy directa
export const AUDIO_MDAT_CAP: usize = 1048576;      // 1 MiB

export const DEMUX_STATE_SIZE: usize =
  VIDEO_PES_SIZE +
  AUDIO_PES_SIZE +
  MAX_SPS_PPS_BYTES * 2 +
  VIDEO_HDR_BUF_SIZE +
  ADTS_CARRY_SIZE +
  VIDEO_SOA_SIZE +
  AU_NAL_BYTES * 2 +
  AUDIO_SOA_SIZE +
  SPECTRUM_IN_SIZE +
  SPECTRUM_OUT_SIZE;

export const MDAT_STAGE_SIZE: usize = AUDIO_MDAT_CAP;
export const FMP4_OUT_SIZE: usize = INIT_OUT_CAP + MEDIA_OUT_CAP;

export const TOTAL_ARENA_SIZE: usize =
  PARAM_IN_SIZE +
  PARAM_OUT_SIZE +
  WORK_SIZE +
  CRC32_TABLE_SIZE +
  TS_INPUT_SIZE +
  DEMUX_STATE_SIZE +
  MDAT_STAGE_SIZE +
  FMP4_OUT_SIZE;

// ═══════════════════════════════════════════════════════════════════════════
// RESERVA ÚNICA EN DATA SEGMENT (alineada a 16 bytes)
// ═══════════════════════════════════════════════════════════════════════════

const ARENA_BASE: usize = memory.data(<i32>TOTAL_ARENA_SIZE, 16);

// ═══════════════════════════════════════════════════════════════════════════
// PUNTEROS ESTÁTICOS DE LOS MUNDOS DISJUNTOS
// ═══════════════════════════════════════════════════════════════════════════

export const PARAM_IN_PTR: usize = ARENA_BASE;
export const PARAM_OUT_PTR: usize = PARAM_IN_PTR + PARAM_IN_SIZE;
export const SCRATCH_WORK_PTR: usize = PARAM_OUT_PTR + PARAM_OUT_SIZE;
export const CRC32_TABLE_PTR: usize = SCRATCH_WORK_PTR + WORK_SIZE;
export const TS_INPUT_PTR: usize = CRC32_TABLE_PTR + CRC32_TABLE_SIZE;

export const VIDEO_PES_PTR: usize = TS_INPUT_PTR + TS_INPUT_SIZE;
export const AUDIO_PES_PTR: usize = VIDEO_PES_PTR + VIDEO_PES_SIZE;
export const SPS_BUF_PTR: usize = AUDIO_PES_PTR + AUDIO_PES_SIZE;
export const PPS_BUF_PTR: usize = SPS_BUF_PTR + MAX_SPS_PPS_BYTES;
export const VIDEO_HDR_BUF_PTR: usize = PPS_BUF_PTR + MAX_SPS_PPS_BYTES;
export const ADTS_CARRY_PTR: usize = VIDEO_HDR_BUF_PTR + VIDEO_HDR_BUF_SIZE;

// Carriles SoA de muestras de video
export const V_PTS_PTR: usize = ADTS_CARRY_PTR + ADTS_CARRY_SIZE;
export const V_DTS_PTR: usize = V_PTS_PTR + V_U64_BYTES;
export const V_OFF_PTR: usize = V_DTS_PTR + V_U64_BYTES;
export const V_SIZE_PTR: usize = V_OFF_PTR + V_U32_BYTES;
export const V_KEY_PTR: usize = V_SIZE_PTR + V_U32_BYTES;
export const AU_NAL_OFF_PTR: usize = V_KEY_PTR + V_U8_BYTES;
export const AU_NAL_LEN_PTR: usize = AU_NAL_OFF_PTR + AU_NAL_BYTES;

// Carriles SoA de muestras de audio
export const A_PTS_PTR: usize = AU_NAL_LEN_PTR + AU_NAL_BYTES;
export const A_OFF_PTR: usize = A_PTS_PTR + A_U64_BYTES;
export const A_SIZE_PTR: usize = A_OFF_PTR + A_U32_BYTES;
export const A_DUR_PTR: usize = A_SIZE_PTR + A_U32_BYTES;

// Buffers dedicados para análisis de espectro de audio
export const SPECTRUM_IN_PTR: usize = A_DUR_PTR + A_U32_BYTES;
export const SPECTRUM_OUT_PTR: usize = SPECTRUM_IN_PTR + SPECTRUM_IN_SIZE;

// Staging de audio y salida fMP4 zero-copy
export const AUDIO_MDAT_PTR: usize = SPECTRUM_OUT_PTR + SPECTRUM_OUT_SIZE;
export const INIT_OUT_PTR: usize = AUDIO_MDAT_PTR + AUDIO_MDAT_CAP;
export const MEDIA_OUT_PTR: usize = INIT_OUT_PTR + INIT_OUT_CAP;

// ═══════════════════════════════════════════════════════════════════════════
// OFFSETS DE PARAM_IN & PARAM_OUT & CÓDIGOS DE ERROR
// ═══════════════════════════════════════════════════════════════════════════

export const IN_BYTE_LENGTH: usize = 0;        // i32: bytes válidos en TS_INPUT_PTR
export const IN_MODE_FLAGS: usize = 4;         // i32: 0 = MPEG-TS, 1 = AAC ADTS

export const OUT_HAS_OUTPUT: usize = 0;        // i32: 1 si hay segmento fMP4 listo
export const OUT_INIT_LEN: usize = 4;          // i32: bytes de ftyp+moov generados
export const OUT_MEDIA_LEN: usize = 8;         // i32: bytes de moof+mdat generados
export const OUT_VIDEO_PID: usize = 12;        // i32: PID de video o -1
export const OUT_AUDIO_PID: usize = 16;        // i32: PID de audio o -1
export const OUT_WIDTH: usize = 20;            // i32: ancho H.264 desde SPS
export const OUT_HEIGHT: usize = 24;           // i32: alto H.264 desde SPS
export const OUT_SAMPLE_RATE: usize = 28;      // i32: Hz de audio AAC
export const OUT_CHANNELS: usize = 32;         // i32: canales de audio
export const OUT_PACKETS: usize = 36;          // i32: paquetes TS procesados
export const OUT_KEYFRAMES: usize = 40;        // i32: IDR frames en segmento
export const OUT_AVC_CODEC: usize = 44;        // i32: (profile<<16)|(compat<<8)|level
export const OUT_AUDIO_PROFILE: usize = 48;    // i32: AAC Audio Object Type
export const OUT_ERROR_FLAGS: usize = 52;      // i32: bitmask de errores/advertencias
export const OUT_LAST_PTS_MS: usize = 56;      // f64: último PTS en ms (8B aligned)
export const OUT_FIRST_PTS_MS: usize = 64;     // f64: primer tfdt del segmento en ms (8B aligned)
export const OUT_TRACK_FLAGS: usize = 72;      // i32: bit0=video, bit1=audio, bit2=trackAdded

export const ERR_INPUT_TOO_LARGE: i32 = 1 << 0;
export const ERR_VIDEO_PES_OVERFLOW: i32 = 1 << 1;
export const ERR_VIDEO_MDAT_OVERFLOW: i32 = 1 << 2;
export const ERR_AUDIO_MDAT_OVERFLOW: i32 = 1 << 3;
export const ERR_VIDEO_SAMPLES_OVERFLOW: i32 = 1 << 4;
export const ERR_AUDIO_SAMPLES_OVERFLOW: i32 = 1 << 5;
export const ERR_MEDIA_OUT_OVERFLOW: i32 = 1 << 6;
export const ERR_TS_PACKET_LOSS: i32 = 1 << 7;

// ═══════════════════════════════════════════════════════════════════════════
// UTILIDADES DE ALINEACIÓN Y ARENA BUMP (SCRATCH_WORK)
// ═══════════════════════════════════════════════════════════════════════════

// @ts-ignore
@inline
export function align8(ptr: usize): usize {
  return (ptr + 7) & ~7;
}

// @ts-ignore
@inline
export function align16(ptr: usize): usize {
  return (ptr + 15) & ~15;
}

// @ts-ignore
@final
export class Arena {
  static current: usize = SCRATCH_WORK_PTR;

  // @ts-ignore
  @inline
  static alloc(size: usize): usize {
    const ptr = align8(Arena.current);
    const next = ptr + size;
    if (next > SCRATCH_WORK_PTR + WORK_SIZE) unreachable();
    Arena.current = next;
    return ptr;
  }

  // @ts-ignore
  @inline
  static alloc16(size: usize): usize {
    const ptr = align16(Arena.current);
    const next = ptr + size;
    if (next > SCRATCH_WORK_PTR + WORK_SIZE) unreachable();
    Arena.current = next;
    return ptr;
  }

  // @ts-ignore
  @inline
  static reset(): void {
    Arena.current = SCRATCH_WORK_PTR;
  }

  // @ts-ignore
  @inline
  static save(): usize {
    return Arena.current;
  }

  // @ts-ignore
  @inline
  static restore(savedPtr: usize): void {
    Arena.current = savedPtr;
  }

  // @ts-ignore
  @inline
  static wipe(): void {
    memory.fill(ARENA_BASE, 0, TOTAL_ARENA_SIZE);
    Arena.current = SCRATCH_WORK_PTR;
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// CURSOR ZERO-ALLOC PARA ESCRITURA EN BUFFERS ESTÁTICOS DEL ARENA (bswap nativo)
// ═══════════════════════════════════════════════════════════════════════════

// @ts-ignore
@inline
export function wU8(base: usize, pos: i32, v: u32): i32 {
  store<u8>(base + <usize>pos, <u8>(v & 0xFF));
  return pos + 1;
}

// @ts-ignore
@inline
export function wU16(base: usize, pos: i32, v: u32): i32 {
  store<u16>(base + <usize>pos, bswap<u16>(<u16>(v & 0xFFFF)));
  return pos + 2;
}

// @ts-ignore
@inline
export function wU24(base: usize, pos: i32, v: u32): i32 {
  const p = base + <usize>pos;
  store<u16>(p, bswap<u16>(<u16>((v >> 8) & 0xFFFF)));
  store<u8>(p + 2, <u8>(v & 0xFF));
  return pos + 3;
}

// @ts-ignore
@inline
export function wU32(base: usize, pos: i32, v: u32): i32 {
  store<u32>(base + <usize>pos, bswap<u32>(v));
  return pos + 4;
}

// @ts-ignore
@inline
export function wU64(base: usize, pos: i32, v: u64): i32 {
  store<u64>(base + <usize>pos, bswap<u64>(v));
  return pos + 8;
}

// @ts-ignore
@inline
export function wFourCC(base: usize, pos: i32, a: u8, b: u8, c: u8, d: u8): i32 {
  const p = base + <usize>pos;
  store<u8>(p, a);
  store<u8>(p + 1, b);
  store<u8>(p + 2, c);
  store<u8>(p + 3, d);
  return pos + 4;
}

// @ts-ignore
@inline
export function wZeros(base: usize, pos: i32, count: i32): i32 {
  if (count <= 0) return pos;
  memory.fill(base + <usize>pos, 0, <usize>count);
  return pos + count;
}

// @ts-ignore
@inline
export function wCopy(base: usize, pos: i32, srcPtr: usize, len: i32): i32 {
  if (len <= 0) return pos;
  memory.copy(base + <usize>pos, srcPtr, <usize>len);
  return pos + len;
}

// @ts-ignore
@inline
export function patchU32(base: usize, offset: i32, v: u32): void {
  store<u32>(base + <usize>offset, bswap<u32>(v));
}
