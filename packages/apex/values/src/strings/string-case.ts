const language = (locale: string): string => locale.split(/[-_]/, 1)[0]!.toLowerCase();

const LOCALES_THAT_LOWER_THEIR_OWN_WAY = new Set(['tr', 'az', 'lt']);

export function lowerCase(s: string, locale = ''): string {
  const plain = s.replaceAll('\u0130', 'i');
  const own = language(locale);
  return LOCALES_THAT_LOWER_THEIR_OWN_WAY.has(own) ? plain.toLocaleLowerCase(own) : plain.toLowerCase();
}

export function upperCase(s: string, locale = ''): string {
  return language(locale) === 'tr' ? s.split('\u00df').map((part) => part.toLocaleUpperCase('tr')).join('\u00df') : s.toUpperCase();
}

const lowerLetter = (c: string): string => (c === '\u0130' ? 'i' : c.toLowerCase());

function upperLetter(c: string): string {
  const full = c.toUpperCase();
  if ([...full].length === 1) return full;
  const code = c.codePointAt(0)!;
  if (code >= 0x1f80 && code <= 0x1faf) return String.fromCodePoint(code | 8);
  if (code === 0x1fb3 || code === 0x1fc3 || code === 0x1ff3) return String.fromCodePoint(code + 9);
  return c;
}

export const swapCase = (s: string): string =>
  Array.from(s, (c) => (/[\p{Uppercase}\p{Lt}]/u.test(c) ? lowerLetter(c) : /\p{Lowercase}/u.test(c) ? upperLetter(c) : c)).join('');

export const foldCase = (s: string): string => Array.from(s, (c) => lowerLetter(upperLetter(c))).join('');
