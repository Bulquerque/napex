const float = new Float64Array(1);
const words = new Uint32Array(float.buffer);
const HIGH = new Uint8Array(new Uint32Array([1]).buffer)[0] === 1 ? 1 : 0;
const LOW = 1 - HIGH;

export function highWord(x: number): number {
  float[0] = x;
  return words[HIGH]!;
}

export function lowWord(x: number): number {
  float[0] = x;
  return words[LOW]!;
}

export function fromWords(high: number, low: number): number {
  words[HIGH] = high;
  words[LOW] = low;
  return float[0]!;
}

export const magnitudeWord = (x: number): number => highWord(x) & 0x7fffffff;

export const withoutLowBits = (x: number, mask: number): number => fromWords(highWord(x), (lowWord(x) & mask) >>> 0);

export const scaledByPowerOfTwo = (x: number, exponent: number): number => fromWords(highWord(x) + exponent * 0x100000, lowWord(x));
