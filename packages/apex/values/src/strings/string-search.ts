import { foldCase } from './string-case.ts';

function indexOfLetter(text: string, wanted: (letter: string) => boolean): number {
  let index = 0;
  for (const letter of text) {
    if (wanted(letter)) return index;
    index += letter.length;
  }
  return -1;
}

export function indexOfAny(text: string, letters: string): number {
  const set = new Set(letters);
  return indexOfLetter(text, (c) => set.has(c));
}

export function indexOfAnyBut(text: string, letters: string): number {
  const set = new Set(letters);
  return set.size === 0 ? -1 : indexOfLetter(text, (c) => !set.has(c));
}

export function indexOfDifference(a: string, b: string): number {
  if (a === b) return -1;
  let i = 0;
  while (i < a.length && i < b.length && a[i] === b[i]) i++;
  return i;
}

export function levenshteinDistance(a: string, b: string): number {
  let previous = Array.from({ length: b.length + 1 }, (_, j) => j);
  for (let i = 1; i <= a.length; i++) {
    const current = [i];
    for (let j = 1; j <= b.length; j++) {
      current.push(Math.min(current[j - 1]! + 1, previous[j]! + 1, previous[j - 1]! + (a[i - 1] === b[j - 1] ? 0 : 1)));
    }
    previous = current;
  }
  return previous[b.length]!;
}

export function indexOfIgnoreCase(text: string, sought: string, start: number): number {
  const from = Math.max(start, 0);
  if (from > text.length - sought.length + 1) return -1;
  return sought === '' ? from : foldCase(text).indexOf(foldCase(sought), from);
}

export function lastIndexOfIgnoreCase(text: string, sought: string, start: number): number {
  const from = Math.min(start, text.length - sought.length);
  return from < 0 ? -1 : foldCase(text).lastIndexOf(foldCase(sought), from);
}
