/*
 * Ported from fdlibm 5.3 (https://netlib.org/fdlibm).
 *
 * Copyright (C) 1993 by Sun Microsystems, Inc. All rights reserved.
 *
 * Developed at SunSoft, a Sun Microsystems, Inc. business.
 * Permission to use, copy, modify, and distribute this
 * software is freely granted, provided that this notice
 * is preserved.
 */

import { fromWords, highWord, lowWord, magnitudeWord, scaledByPowerOfTwo, withoutLowBits } from './words.ts';

const HALF_PI = 1.5707963267948966;
const HALF_PI_LOW = 6.123233995736766e-17;
const QUARTER_PI = 0.7853981633974483;
const PI = 3.141592653589793;
const PI_LOW = 1.2246467991473532e-16;
const LN2_HIGH = 6.93147180369123816490e-01;
const LN2_LOW = 1.90821492927058770002e-10;
const INVERSE_LN2 = 1.44269504088896338700;
const LARGEST_EXPONENT = 7.09782712893383973096e+02;

const TWO_TO_MINUS_55 = 0x3c800000;
const TWO_TO_MINUS_54 = 0x3c900000;
const TWO_TO_MINUS_28 = 0x3e300000;
const HALF = 0x3fe00000;
const ONE = 0x3ff00000;
const TWENTY_TWO = 0x40360000;
const PAST_EXPONENT_RANGE = 0x40862e42;

function arcSineRatio(t: number): number {
  const p = t * (1.66666666666666657415e-01 + t * (-3.25565818622400915405e-01 + t * (2.01212532134862925881e-01
    + t * (-4.00555345006794114027e-02 + t * (7.91534994289814532176e-04 + t * 3.47933107596021167570e-05)))));
  const q = 1 + t * (-2.40339491173441421878 + t * (2.02094576023350569471 + t * (-6.88283971605453293030e-01 + t * 7.70381505559019352791e-02)));
  return p / q;
}

export function asin(x: number): number {
  const size = Math.abs(x);
  if (!(size <= 1)) return NaN;
  if (size === 1) return x * HALF_PI + x * HALF_PI_LOW;
  const word = magnitudeWord(x);
  if (word < 0x3e400000) return x;
  if (word < HALF) return x + x * arcSineRatio(x * x);
  const t = (1 - size) * 0.5;
  const ratio = arcSineRatio(t);
  const root = Math.sqrt(t);
  let angle: number;
  if (word >= 0x3fef3333) {
    angle = HALF_PI - (2 * (root + root * ratio) - HALF_PI_LOW);
  } else {
    const high = withoutLowBits(root, 0);
    const c = (t - high * high) / (root + high);
    const p = 2 * root * ratio - (HALF_PI_LOW - 2 * c);
    const q = QUARTER_PI - 2 * high;
    angle = QUARTER_PI - (p - q);
  }
  return x > 0 ? angle : -angle;
}

export function acos(x: number): number {
  const size = Math.abs(x);
  if (!(size <= 1)) return NaN;
  if (size === 1) return x > 0 ? 0 : PI + 2 * HALF_PI_LOW;
  const word = magnitudeWord(x);
  if (word < HALF) {
    if (word <= 0x3c600000) return HALF_PI + HALF_PI_LOW;
    return HALF_PI - (x - (HALF_PI_LOW - x * arcSineRatio(x * x)));
  }
  const z = (1 - size) * 0.5;
  const root = Math.sqrt(z);
  const ratio = arcSineRatio(z);
  if (x < 0) return PI - 2 * (root + (ratio * root - HALF_PI_LOW));
  const high = withoutLowBits(root, 0);
  const c = (z - high * high) / (root + high);
  return 2 * (high + (ratio * root + c));
}

const ATAN_HIGH = [4.63647609000806093515e-01, 7.85398163397448278999e-01, 9.82793723247329054082e-01, 1.57079632679489655800];
const ATAN_LOW = [2.26987774529616870924e-17, 3.06161699786838301793e-17, 1.39033110312309984516e-17, 6.12323399573676603587e-17];

function reducedTangent(size: number, word: number): [part: number, x: number] {
  if (word < 0x3fe60000) return [0, (2 * size - 1) / (2 + size)];
  if (word < 0x3ff30000) return [1, (size - 1) / (size + 1)];
  if (word < 0x40038000) return [2, (size - 1.5) / (1 + 1.5 * size)];
  return [3, -1 / size];
}

function arcTangentSum(x: number): number {
  const z = x * x;
  const w = z * z;
  const odd = z * (3.33333333333329318027e-01 + w * (1.42857142725034663711e-01 + w * (9.09088713343650656196e-02
    + w * (6.66107313738753120669e-02 + w * (4.97687799461593236017e-02 + w * 1.62858201153657823623e-02)))));
  const even = w * (-1.99999999998764832476e-01 + w * (-1.11111104054623557880e-01 + w * (-7.69187620504482999495e-02
    + w * (-5.83357013379057348645e-02 + w * -3.65315727442169155270e-02))));
  return odd + even;
}

export function atan(x: number): number {
  if (Number.isNaN(x)) return x;
  const word = magnitudeWord(x);
  if (word >= 0x44100000) return x > 0 ? HALF_PI + HALF_PI_LOW : -HALF_PI - HALF_PI_LOW;
  if (word < 0x3e200000) return x;
  if (word < 0x3fdc0000) return x - x * arcTangentSum(x);
  const [part, reduced] = reducedTangent(Math.abs(x), word);
  const angle = ATAN_HIGH[part]! - ((reduced * arcTangentSum(reduced) - ATAN_LOW[part]!) - reduced);
  return x < 0 ? -angle : angle;
}

export function atan2(y: number, x: number): number {
  if (!Number.isFinite(x) || !Number.isFinite(y) || x === 0 || y === 0) return Math.atan2(y, x);
  if (x === 1) return atan(y);
  const exponents = (magnitudeWord(y) - magnitudeWord(x)) >> 20;
  let angle: number;
  if (exponents > 60) angle = HALF_PI + 0.5 * PI_LOW;
  else if (x < 0 && exponents < -60) angle = 0;
  else angle = atan(Math.abs(y / x));
  if (x > 0) return y > 0 ? angle : -angle;
  return y > 0 ? PI - (angle - PI_LOW) : (angle - PI_LOW) - PI;
}

export function cbrt(x: number): number {
  if (!Number.isFinite(x) || x === 0) return x;
  const size = Math.abs(x);
  const word = highWord(size);
  const smallest = word < 0x00100000;
  const scaled = smallest ? highWord(size * 2 ** 54) : word;
  let t = fromWords(Math.floor(scaled / 3) + (smallest ? 696219795 : 715094163), 0);
  if (smallest) t = fromWords(highWord(t), lowWord(size * 2 ** 54));
  const s = 5.42857142857142815906e-01 + (t * t / size) * t;
  t *= 3.57142857142857150787e-01 + 1.60714285714285720630 / (s + 1.41428571428571436819 + -7.05306122448979611050e-01 / s);
  t = fromWords(highWord(t) + 1, 0);
  const quotient = size / (t * t);
  const root = t + t * ((quotient - t) / (t + t + quotient));
  return x < 0 ? -root : root;
}

function fdlibmExp(x: number): number {
  const word = magnitudeWord(x);
  if (word < TWO_TO_MINUS_28) return 1 + x;
  let k = 0;
  let high = x;
  let low = 0;
  if (word > 0x3fd62e42) {
    k = word < 0x3ff0a2b2 ? 1 : Math.trunc(INVERSE_LN2 * x + 0.5);
    high = x - k * LN2_HIGH;
    low = k * LN2_LOW;
  }
  const r = high - low;
  const t = r * r;
  const c = r - t * (1.66666666666666019037e-01 + t * (-2.77777777770155933842e-03 + t * (6.61375632143793436117e-05
    + t * (-1.65339022054652515390e-06 + t * 4.13813679705723846039e-08))));
  if (k === 0) return 1 - ((r * c) / (c - 2) - r);
  return scaledByPowerOfTwo(1 - ((low - (r * c) / (2 - c)) - high), k);
}

function expm1(value: number): number {
  let x = value;
  const word = magnitudeWord(x);
  let k = 0;
  let c = 0;
  if (word > 0x3fd62e42) {
    const sign = x < 0 ? -1 : 1;
    k = word < 0x3ff0a2b2 ? sign : Math.trunc(INVERSE_LN2 * x + sign * 0.5);
    const high = x - k * LN2_HIGH;
    const low = k * LN2_LOW;
    x = high - low;
    c = (high - x) - low;
  } else if (word < TWO_TO_MINUS_54) {
    return x;
  }
  const half = 0.5 * x;
  const square = x * half;
  const r = 1 + square * (-3.33333333333331316428e-02 + square * (1.58730158725481460165e-03 + square * (-7.93650757867487942473e-05
    + square * (4.00821782732936239552e-06 + square * -2.01099218183624371326e-07))));
  const t = 3 - r * half;
  let e = square * ((r - t) / (6 - x * t));
  if (k === 0) return x - (x * e - square);
  e = x * (e - c) - c;
  e -= square;
  if (k === -1) return 0.5 * (x - e) - 0.5;
  if (k === 1) return x < -0.25 ? -2 * (e - (x + 0.5)) : 1 + 2 * (x - e);
  if (k <= -2 || k > 56) return scaledByPowerOfTwo(1 - (e - x), k) - 1;
  const power = 2 ** -k;
  if (k < 20) return scaledByPowerOfTwo(1 - power - (e - x), k);
  return scaledByPowerOfTwo(x - (e + power) + 1, k);
}

function halfOfExp(size: number, sign: number): number {
  if (magnitudeWord(size) < PAST_EXPONENT_RANGE) return sign * 0.5 * fdlibmExp(size);
  if (size * 0.5 > LARGEST_EXPONENT) return sign * Infinity;
  const root = fdlibmExp(0.5 * size);
  return sign * 0.5 * root * root;
}

export function cosh(x: number): number {
  if (!Number.isFinite(x)) return x * x;
  const size = Math.abs(x);
  const word = magnitudeWord(x);
  if (word < 0x3fd62e43) {
    const t = expm1(size);
    const w = 1 + t;
    return word < TWO_TO_MINUS_55 ? w : 1 + (t * t) / (w + w);
  }
  if (word >= TWENTY_TWO) return halfOfExp(size, 1);
  const t = fdlibmExp(size);
  return 0.5 * t + 0.5 / t;
}

export function sinh(x: number): number {
  if (!Number.isFinite(x)) return x;
  const size = Math.abs(x);
  const word = magnitudeWord(x);
  if (word < TWO_TO_MINUS_28) return x;
  const sign = x < 0 ? -1 : 1;
  if (word >= TWENTY_TWO) return halfOfExp(size, sign);
  const t = expm1(size);
  const half = sign * 0.5;
  return word < ONE ? half * (2 * t - t * t / (t + 1)) : half * (t + t / (t + 1));
}

export function tanh(x: number): number {
  if (Number.isNaN(x)) return x;
  const sign = x < 0 ? -1 : 1;
  const word = magnitudeWord(x);
  if (word >= TWENTY_TWO) return sign;
  if (word < TWO_TO_MINUS_55) return x * (1 + x);
  const size = Math.abs(x);
  if (word >= ONE) return sign * (1 - 2 / (expm1(2 * size) + 2));
  const t = expm1(-2 * size);
  return sign * (-t / (t + 2));
}
