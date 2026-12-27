/*
Ported from Android's bionic, android-9.0.0_r1, libm/x86_64 (https://android.googlesource.com/platform/bionic).

Copyright (c) 2014, Intel Corporation
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

    * Redistributions of source code must retain the above copyright notice,
    * this list of conditions and the following disclaimer.

    * Redistributions in binary form must reproduce the above copyright notice,
    * this list of conditions and the following disclaimer in the documentation
    * and/or other materials provided with the distribution.

    * Neither the name of Intel Corporation nor the names of its contributors
    * may be used to endorse or promote products derived from this software
    * without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR
ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON
ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*/

import { NotImplementedError } from '@napex/apex-model';
import { EXP_TABLE, LOG10_TABLE, LOG_TABLE, SINE_TABLE, TANGENT_TABLE } from './intel-libm-tables.ts';
import { fromWords, highWord, lowWord, magnitudeWord, withoutLowBits } from './words.ts';

const nearestAwayFromZero = (x: number): number => Math.trunc(x + (x < 0 ? -0.5 : 0.5));

const QUARTER_TURN = 16;

function sineAt(x: number, turn: number): number {
  const n = nearestAwayFromZero(x * 10.185916357881302);
  const [cosine, sine, sineLow, sigma] = SINE_TABLE[(n + turn) & 63] as [number, number, number, number];
  const reduced = x - n * 0.09817477042088285;
  const step = n * 3.798187816439979e-12;
  const r = reduced - step;
  const correction = n * 1.2639164054974691e-22 - (reduced - r - step);
  const square = r * r;
  const fourth = square * square;
  const sinePart = -0.16666666666666666 + 0.008333333333333333 * square + (2.7557319223985893e-06 * reduced * r + -0.0001984126984126984) * fourth;
  const cosinePart = -0.5 + 0.041666666666666664 * square + (2.48015873015873e-05 * reduced * r + -0.001388888888888889) * fourth;
  const slope = cosine + sigma;
  const linear = sigma * r;
  const main = linear + sine;
  const medium = r * cosine;
  const high = medium + main;
  let low = linear + (sine - main);
  low += correction * (sine * r - slope) + sineLow;
  low += main - high + medium;
  low += sinePart * (slope * r * square);
  low += cosinePart * (sine * square);
  return low + high;
}

const SINE_LIMIT = 90112;
const TANGENT_LIMIT = 12800;
const NEGLIGIBLE_ANGLE = 0x30300000;

function largeAngle(name: string, limit: number): never {
  throw new NotImplementedError(`Math.${name} of an angle of ${limit} or more`);
}

export function sin(x: number): number {
  if (!Number.isFinite(x)) return NaN;
  const word = magnitudeWord(x);
  if (Math.abs(x) >= SINE_LIMIT) return largeAngle('sin', SINE_LIMIT);
  return word < NEGLIGIBLE_ANGLE ? x : sineAt(x, 0);
}

export function cos(x: number): number {
  if (!Number.isFinite(x)) return NaN;
  const word = magnitudeWord(x);
  if (Math.abs(x) >= SINE_LIMIT) return largeAngle('cos', SINE_LIMIT);
  return word < NEGLIGIBLE_ANGLE ? 1 : sineAt(x, QUARTER_TURN);
}

function tangentNearZero(x: number): number {
  const square = x * x;
  const sum = (((0.008973320742177588 * square + 0.021868240060138665) * square + 0.05396826038703869) * square + 0.1333333333189392) * square + 0.3333333333333438;
  return sum * (x * square) + x;
}

function tangentPolynomial(row: readonly number[], lane: 0 | 1, r: number, square: number, fourth: number): number {
  const at = (index: number): number => row[index + lane]!;
  const low = at(2) * r + at(0) + (at(6) * r + at(4)) * square + at(8) * fourth;
  const high = at(12) * r + at(10) + at(14) * square;
  return low + high * (r * fourth);
}

export function tan(x: number): number {
  if (!Number.isFinite(x)) return NaN;
  const word = magnitudeWord(x);
  if (Math.abs(x) >= TANGENT_LIMIT) return largeAngle('tan', TANGENT_LIMIT);
  if (word < 0x3e200000) return x;
  if (word < 0x3fba0000) return tangentNearZero(x);

  const n = nearestAwayFromZero(x * 10.185916357881302);
  const quarters = nearestAwayFromZero(x * 0.6366197723675814) * 16;
  const row = TANGENT_TABLE[(n + 469248) & 31]!;
  const [tangent, tangentLow, sigma, slope, tau, usesReciprocal] = row.slice(16) as [number, number, number, number, number, number];

  const quarterReduced = x - quarters * 0.0981747704247482;
  const quarterStep = quarters * -6.716466596861444e-14;
  const quarterRest = quarterReduced - quarterStep;
  const divisor = withoutLowBits(quarters * 6.716466596857464e-14 + quarterReduced, 0xfffc0000);
  const divisorLow = quarterReduced - quarterRest - quarterStep - quarters * 3.9801982271943437e-26 + (quarterRest - divisor);

  const reduced = x - n * 0.09817477042452083;
  const step = n * 1.6020900947399724e-13;
  const r = reduced - step;
  const correction = reduced - r - step - n * 6.601874416867142e-25;

  const square = r * r;
  const fourth = square * square;
  const polynomial = fourth * fourth * tangentPolynomial(row, 0, r, square, fourth) + tangentPolynomial(row, 1, r, square, fourth);
  const linear = r * sigma;
  const medium = r * slope;
  const main = linear + medium;
  let low = polynomial + ((sigma + slope) * correction + tangentLow + (medium + (linear - main)));

  const reciprocal = 1 / divisor;
  const reciprocalHigh = usesReciprocal ? fromWords(highWord(reciprocal) & 0xfffffff8, 0) : 0;
  const reciprocalLow = (1 - divisor * reciprocalHigh - divisorLow * reciprocal) * (reciprocal * tau);
  const constant = reciprocalHigh - tangent;
  const high = main - constant;
  low += main - (constant + high);
  low -= reciprocalLow;
  return low + high;
}

function belowNormal(small: number, table: number, exponent: number, kept: number): number {
  const high = Math.trunc(table * kept) / kept;
  const low = table - high + small;
  return high * 2 ** exponent + low * 2 ** exponent;
}

export function exp(x: number): number {
  if (Number.isNaN(x)) return x;
  const word = magnitudeWord(x);
  if (word < 0x3c900000) return 1 + x;
  if (word >= 0x40900000) return x > 0 ? Infinity : 0;
  const shifter = 6755399441055744;
  const n = x * 92.33248261689366 + shifter - shifter;
  const [tableLow, table] = EXP_TABLE[n & 63] as [number, number];
  const r = x - n * 0.010830424696223417 - n * 2.572804622327669e-14;
  const square = r * r;
  const cube = square * r;
  const small = cube * square * (0.001388874731341548 * r + 0.008333368243348653);
  const main = cube * (0.04166666666952449 * r + 0.16666666666523347);
  const sum = main + (r + tableLow + small) + square * 0.4999999999999999;
  const exponent = n >> 6;
  const lostBits = -1022 - exponent;
  if (lostBits > 0 && lostBits <= 52) return belowNormal(sum * table, table, exponent, 2 ** (52 - lostBits));
  const half = exponent >> 1;
  return (sum * table + table) * 2 ** half * 2 ** (exponent - half);
}

interface Parts {
  sixteenths: number;
  mantissa: number;
}

function partsOf(x: number): Parts {
  const normal = magnitudeWord(x) >= 0x00100000;
  const scaled = normal ? x : x * 2 ** 128;
  const word = highWord(scaled);
  const exponent = (word >>> 20) - (normal ? 1023 : 1151);
  return { sixteenths: exponent * 16, mantissa: fromWords((word & 0xfffff) | 0x3ff00000, lowWord(scaled)) };
}

const outsideLogarithm = (x: number): number | undefined => {
  if (x === 0) return -Infinity;
  if (Number.isNaN(x) || x < 0) return NaN;
  return x === Infinity ? x : undefined;
};

const toSevenBits = (x: number): number => fromWords((highWord(x) + 0x1000) & 0xffffe000, 0);

export function log(x: number): number {
  const outside = outsideLogarithm(x);
  if (outside !== undefined) return outside;
  const { sixteenths, mantissa } = partsOf(x);
  const inverse = toSevenBits(1 / mantissa);
  const mantissaHigh = fromWords(highWord(mantissa) & 0xffffe000, 0);
  const [tableHigh, tableLow] = LOG_TABLE[Math.round((inverse - 0.5) * 256)] as [number, number];
  const r = (mantissa - mantissaHigh) * inverse + (mantissaHigh * inverse - 1);
  const square = r * r;
  const start = sixteenths * 0.043321698784993146 + tableHigh;
  const high = start + r;
  let low = r + (start - high);
  low += sixteenths * 3.436201886692732e-15 + tableLow;
  low += ((-0.16666772842235003 * r + 0.2) * r + 0.14285714285714285 * r * square) * (square * square);
  low += (0.3333333333333333 * r + -0.5 + -0.25 * square) * square;
  return low + high;
}

const LOG10_E_HIGH = 0.43359375;

export function log10(x: number): number {
  const outside = outsideLogarithm(x);
  if (outside !== undefined) return outside;
  const { sixteenths, mantissa } = partsOf(x);
  const inverse = toSevenBits((1 / mantissa) * LOG10_E_HIGH);
  const mantissaHigh = withoutLowBits(mantissa, 0xf8000000);
  const inverseWord = highWord(inverse);
  const [tableHigh, tableLow] = LOG10_TABLE[((inverseWord >>> 13) & 0xff) - 94] as [number, number];
  const r = (mantissa - mantissaHigh) * inverse + (mantissaHigh * inverse - LOG10_E_HIGH);
  const square = r * r;
  const start = sixteenths * 0.018814374728997052 + tableHigh;
  const high = start + r;
  let low = r + (start - high);
  low += r * 0.0016161024074997105;
  low += sixteenths * 1.7727121594403103e-15 + tableLow;
  low += ((-10.892755279966737 * r + 5.667600625964639) * r + 21.5330315618641 * r * square) * (square * square);
  low += (1.7758816353482645 * r + -1.1550167667401798 + -3.071795261142944 * square) * square;
  return low + high;
}
