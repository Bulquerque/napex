// Platform Cache capacity: what a value counts for, and what a put over the capacity evicts.

import { deflateRawSync } from 'node:zlib';
import type { Value } from '@napex/apex-model';

const BYTES_PER_MB = 1024 * 1024;
const COUNTED_TIMES = { org: 1, session: 2 };
const HELD_AFTER_EVICTION = 0.8;
const ITEM_LIMIT = 100 * 1024;
const NOT_HELD = new Set(['t', 'type', 'user', 'describe']);

export interface HeldSize {
  readonly low: number;
  readonly high: number;
  readonly mayBeEvicted: boolean;
}

export type Fate = 'kept' | 'evicted' | 'undecided';

interface Contents {
  readonly seen: Set<object>;
  readonly parts: Buffer[];
  readonly classes: Set<unknown>;
  structures: number;
}

function collect(node: unknown, into: Contents): void {
  if (typeof node === 'string') return void into.parts.push(Buffer.from(node));
  if (typeof node === 'number' || typeof node === 'bigint') return void into.parts.push(Buffer.from(String(node)));
  if (typeof node === 'boolean') return void into.parts.push(Buffer.from(node ? '1' : '0'));
  if (node instanceof Uint8Array) return void into.parts.push(Buffer.from(node));
  if (typeof node !== 'object' || node === null || into.seen.has(node)) return;
  into.seen.add(node);
  if ('t' in node && (node.t === 'Ref' || node.t === 'Decimal')) into.structures++;
  if ('user' in node && node.user) into.classes.add(node.user);
  if (node instanceof Map) for (const entry of node) collect(entry, into);
  else if (node instanceof Set || Array.isArray(node)) for (const item of node) collect(item, into);
  else for (const [key, item] of Object.entries(node)) if (!NOT_HELD.has(key)) collect(item, into);
}

export function measure(value: NonNullable<Value>): { size: HeldSize; mayPassItemLimit: boolean } {
  const contents: Contents = { seen: new Set(), parts: [], classes: new Set(), structures: 0 };
  collect(value, contents);
  const packed = deflateRawSync(Buffer.concat(contents.parts)).length;
  if (value.t === 'String') return { size: { low: packed * 0.99, high: packed * 1.06 + 60, mayBeEvicted: false }, mayPassItemLimit: packed + 150 > ITEM_LIMIT };
  const high = packed * 1.1 + 10 * contents.structures + 800 * (1 + contents.classes.size);
  return { size: { low: 0, high, mayBeEvicted: false }, mayPassItemLimit: high > ITEM_LIMIT };
}

export const capacityBytes = (kind: keyof typeof COUNTED_TIMES, megabytes: number): number => (megabytes * BYTES_PER_MB) / COUNTED_TIMES[kind];

export function fatesAfterPut(oldestFirst: readonly HeldSize[], capacity: number): Fate[] {
  const target = capacity * HELD_AFTER_EVICTION;
  const lowIfHeld = (s: HeldSize) => (s.mayBeEvicted ? 0 : s.low);
  const fates = oldestFirst.map((s): Fate => (s.mayBeEvicted ? 'undecided' : 'kept'));
  if (oldestFirst.reduce((sum, s) => sum + s.high, 0) <= capacity) return fates;
  const surelyEvicts = oldestFirst.reduce((sum, s) => sum + lowIfHeld(s), 0) > capacity;
  let newerLow = 0;
  let newerHigh = 0;
  for (let i = oldestFirst.length - 1; i >= 0; i--) {
    const size = oldestFirst[i]!;
    if (newerHigh + size.high > target) fates[i] = surelyEvicts && newerLow + size.low > target ? 'evicted' : 'undecided';
    newerLow += lowIfHeld(size);
    newerHigh += size.high;
  }
  return fates;
}
