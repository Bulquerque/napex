// The order of collection keys: how Sets and Maps print them and how List.sort orders primitives (cases collections/*). A Decimal NaN is neither before nor after anything, so the sort that meets one is the org's merge sort (case collections/227).

import { holdsNaN, NotImplementedError, pow10, type Value } from '@napex/apex-model';

export function printOrder<T>(items: T[], keyOf: (t: T) => Value): T[] {
  if (items.some((t) => holdsNaN(keyOf(t)))) return items;
  const tags = new Set(items.map(keyOf).filter((k) => k !== null).map((k) => k!.t));
  if (tags.size === 0 || (tags.size === 1 && tags.has('Ref'))) return items;
  if (tags.size > 1) throw new NotImplementedError(`debug format of a Set or Map whose keys mix ${[...tags].join(', ')}`);
  return [...items].sort((x, y) => compareKeys(keyOf(x), keyOf(y)));
}

export function sortKeys(items: Value[]): void {
  if (!items.some(holdsNaN)) {
    items.sort(compareKeys);
    return;
  }
  mergeSort([...items], items, 0, items.length);
}

function mergeSort(from: Value[], to: Value[], low: number, high: number): void {
  if (high - low < 7) {
    for (let i = low; i < high; i++) for (let j = i; j > low && compareKeys(to[j - 1]!, to[j]!) > 0; j--) [to[j - 1], to[j]] = [to[j]!, to[j - 1]!];
    return;
  }
  const middle = (low + high) >>> 1;
  mergeSort(to, from, low, middle);
  mergeSort(to, from, middle, high);
  const ordered = compareKeys(from[middle - 1]!, from[middle]!) <= 0;
  for (let i = low, left = low, right = middle; i < high; i++) {
    const takesLeft = ordered ? i < middle : right >= high || (left < middle && compareKeys(from[left]!, from[right]!) <= 0);
    to[i] = takesLeft ? from[left++]! : from[right++]!;
  }
}

function compareKeys(a: Value, b: Value): number {
  if (a === null || b === null) return a === b ? 0 : a === null ? -1 : 1;
  if (holdsNaN(a) || holdsNaN(b)) return 0;
  if (a.t === 'Double' && b.t === 'Double' && (Number.isNaN(a.v) || Number.isNaN(b.v))) return Number(Number.isNaN(a.v)) - Number(Number.isNaN(b.v));
  if (a.t === 'Decimal' && b.t === 'Decimal') {
    const scale = Math.max(a.v.scale, b.v.scale);
    const x = a.v.unscaled * pow10(scale - a.v.scale);
    const y = b.v.unscaled * pow10(scale - b.v.scale);
    return x < y ? -1 : x > y ? 1 : 0;
  }
  if (a.t === 'Ref' || b.t === 'Ref' || a.t === 'Decimal' || b.t === 'Decimal') return 0;
  const x = a.v as number | bigint | string | boolean;
  const y = b.v as number | bigint | string | boolean;
  return x < y ? -1 : x > y ? 1 : 0;
}
