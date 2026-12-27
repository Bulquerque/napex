// The pattern language of String.format: the ICU MessageFormat over arguments that are already text (cases strings/012, 252 to 255).

import { ApexException, NotImplementedError, type SourceLoc } from '@napex/apex-model';

interface Placeholder {
  index: number;
  type?: string;
  style?: string;
}

interface Parsed {
  parts: (string | Placeholder)[];
  named: boolean;
}

const BLANK = String.raw`[\t-\r \x85\u200e\u200f\u2028\u2029]`;
const IS_BLANK = new RegExp(BLANK);
const STYLE_EDGES = /^[\s\x1c\x85\u200e\u200f]+|[\s\x1c\x85\u200e\u200f]+$/g;
const SYNTAX = /^[!-/:-@[-^`{-~]$/;
const KNOWN_NAME_CHARACTER = /^[\x1c\x21-\x7e\u00a0\u1680\u2003\u3000\ufeff]$/;
const COMPLEX_TYPES = ['choice', 'plural', 'select', 'selectordinal'];
const NUMBER_TYPES = ['number', 'spellout', 'ordinal', 'duration'];
const NAMED_NUMBER_STYLE = /^(?:integer|currency|percent)$/i;
const NUMBER_STYLE = /^[#,]*0*(?:\.0*#*)?$/;
const GROUPED_NUMBER_STYLE = /^((?:,*#)*(?:,*0)*,*)(?:\.0*#*)?$/;
const NAMED_DATE_STYLE = /^(?:short|medium|long|full)$/i;
const DATE_STYLE = /^[yMdHm :-]*$/;
const CHOICE_PART = String.raw`${BLANK}*\d+${BLANK}*[#<](?:[^'{}|]|\{\d+(?:,number)?\})*`;
const CHOICE_STYLE = new RegExp(String.raw`^${CHOICE_PART}(?:\|${CHOICE_PART})*$`);
const LEADING_BLANKS = new RegExp(`^${BLANK}+`);
const HIGHEST_ARGUMENT = 32767;
const OVERFLOWING_ARGUMENT = 2147483647;

const failure = (message: string) => new ApexException('System.StringException', message);

function context(pattern: string, start: number): string {
  const rest = pattern.slice(start);
  if (rest.length > 24 && /[\ud800-\udbff]/.test(rest[19]!)) throw new NotImplementedError('String.format of a pattern error that cuts a character in two');
  const shown = rest.length <= 24 ? rest : `${rest.slice(0, 20)} ...`;
  return start === 0 ? `"${shown}"` : `[at pattern index ${start}] "${shown}"`;
}

function parsePattern(pattern: string, loc?: SourceLoc): Parsed {
  const gap = (feature: string) => new NotImplementedError(`String.format of ${feature}`, loc);
  const unmatched = () => failure(`Unmatched '{' braces in message ${context(pattern, 0)}`);
  const parsed: Parsed = { parts: [], named: false };
  let text = '';
  let i = 0;
  const skipBlanks = () => { while (i < pattern.length && IS_BLANK.test(pattern[i]!)) i++; };

  const quoted = () => {
    for (i += 1; i < pattern.length; i++) {
      if (pattern[i] !== "'") text += pattern[i];
      else if (pattern[i + 1] === "'") { text += "'"; i++; } else break;
    }
    i++;
  };

  const styleText = () => {
    const start = i;
    let nested = 0;
    for (; i < pattern.length; i++) {
      const c = pattern[i]!;
      if (c === "'") {
        i = pattern.indexOf("'", i + 1);
        if (i < 0) throw gap('a placeholder style with an unclosed quote');
      } else if (c === '{') nested++;
      else if (c === '}') {
        if (nested === 0) return pattern.slice(start, i++);
        nested--;
      }
    }
    throw unmatched();
  };

  const checkChoiceSyntax = (style: string, start: number) => {
    if (style.trim() === '') throw failure(`Missing choice argument pattern in ${context(pattern, 0)}`);
    if (style.includes("'")) return;
    const malformed = (part: string) => {
      const rest = part.replace(LEADING_BLANKS, '');
      return rest === '' || !/[#<\u2264]/.test(rest) || /^[\s\x1c]/.test(rest);
    };
    if (!style.includes('{') && style.split('|').some(malformed)) throw failure(`Bad choice pattern syntax: ${context(pattern, start)}`);
    for (const nested of style.matchAll(/\{(\d+)/g)) {
      const name = nested[1]!;
      if (/^0\d/.test(name) || Number(name) >= OVERFLOWING_ARGUMENT) throw failure(`Bad argument syntax: ${context(pattern, start + nested.index + 1)}`);
      if (Number(name) > HIGHEST_ARGUMENT) throw gap(`an argument number above ${HIGHEST_ARGUMENT}`);
    }
  };

  const placeholder = (): Placeholder | undefined => {
    i++;
    skipBlanks();
    if (i >= pattern.length) throw unmatched();
    const nameStart = i;
    const badSyntax = () => failure(`Bad argument syntax: ${context(pattern, nameStart)}`);
    while (i < pattern.length && !IS_BLANK.test(pattern[i]!) && !SYNTAX.test(pattern[i]!)) {
      if (!KNOWN_NAME_CHARACTER.test(pattern[i]!)) throw gap('a placeholder with a character no recording shows');
      i++;
    }
    const name = pattern.slice(nameStart, i);
    if (name === '' || /^0\d+$/.test(name) || (/^\d+$/.test(name) && Number(name) >= OVERFLOWING_ARGUMENT)) throw badSyntax();
    const numbered = /^\d+$/.test(name);
    if (numbered && Number(name) > HIGHEST_ARGUMENT) throw gap(`an argument number above ${HIGHEST_ARGUMENT}`);
    if (!numbered) parsed.named = true;
    const found: Placeholder = { index: Number(name) };
    skipBlanks();
    if (i >= pattern.length) throw unmatched();
    if (pattern[i] === '}') { i++; return numbered ? found : undefined; }
    if (pattern[i] !== ',') throw badSyntax();
    i++;
    skipBlanks();
    const typeStart = i;
    while (/[A-Za-z]/.test(pattern[i] ?? '')) i++;
    const type = pattern.slice(typeStart, i);
    skipBlanks();
    if (i >= pattern.length) throw unmatched();
    if (type === '' || (pattern[i] !== ',' && pattern[i] !== '}')) throw badSyntax();
    found.type = type;
    if (pattern[i++] === ',') {
      const styleStart = i;
      found.style = styleText();
      if (type.toLowerCase() === 'choice') checkChoiceSyntax(found.style, styleStart);
    }
    else if (COMPLEX_TYPES.includes(type.toLowerCase())) throw failure(`No style field for complex argument: ${context(pattern, nameStart)}`);
    return numbered ? found : undefined;
  };

  while (i < pattern.length) {
    const c = pattern[i]!;
    if (c === "'") {
      const next = pattern[i + 1];
      if (next === "'") { text += "'"; i += 2; }
      else if (next === '{' || next === '}') quoted();
      else { text += c; i++; }
    } else if (c === '{') {
      const found = placeholder();
      if (found) { parsed.parts.push(text, found); text = ''; }
    } else {
      text += c;
      i++;
    }
  }
  parsed.parts.push(text);
  return parsed;
}

function checkNumberStyle(style: string, loc?: SourceLoc): void {
  const bare = style.replace(STYLE_EDGES, '');
  if (NAMED_NUMBER_STYLE.test(bare)) return;
  const integer = GROUPED_NUMBER_STYLE.exec(bare)?.[1];
  const refused = (why: string, position: number) => failure(`Malformed pattern for ICU DecimalFormat: "${style}": ${why} at position ${position}`);
  if (integer?.endsWith(',') && bare === style) throw refused('Trailing grouping separator is invalid', integer.length);
  if (integer === bare && style.endsWith(',,#')) throw refused('Grouping width of zero is invalid', style.length);
  if (!NUMBER_STYLE.test(bare) || bare.includes(',,') || integer?.endsWith(',')) throw new NotImplementedError(`String.format of the number style ${style}`, loc);
}

function checkType({ type, style }: Placeholder, loc?: SourceLoc): void {
  if (type === undefined) return;
  const gap = (feature: string) => new NotImplementedError(`String.format of ${feature}`, loc);
  const kind = type.toLowerCase();
  if (kind === 'number') {
    if (style !== undefined) checkNumberStyle(style, loc);
  } else if (NUMBER_TYPES.includes(kind)) {
    if (style !== undefined) throw gap(`a ${kind} style`);
  } else if (kind === 'date' || kind === 'time') {
    const bare = style?.replace(STYLE_EDGES, '') ?? '';
    if (!NAMED_DATE_STYLE.test(bare) && !DATE_STYLE.test(bare)) throw gap(`the ${kind} style ${style}`);
  } else if (kind === 'choice') {
    if (!CHOICE_STYLE.test(style!)) throw gap(`the choice style ${style}`);
  } else if (COMPLEX_TYPES.includes(kind)) {
    throw gap(`a ${kind} placeholder`);
  } else {
    throw failure(`Unknown format type "${type}"`);
  }
}

function typedValue(type: string, value: string): never {
  const kind = type.toLowerCase();
  if (kind === 'choice') throw failure(`'${value}' is not a Number`);
  if (kind === 'date' || kind === 'time') throw failure('Cannot format given Object (java.lang.String) as a Date');
  throw failure('Cannot format given Object as a Number');
}

export function fillFormatPattern(pattern: string, args: readonly string[], loc?: SourceLoc): string {
  const { parts, named } = parsePattern(pattern, loc);
  for (const part of parts) if (typeof part !== 'string') checkType(part, loc);
  if (named) throw failure('This method is not available in MessageFormat objects that use alphanumeric argument names.');
  return parts.map((part) => {
    if (typeof part === 'string') return part;
    const value = args[part.index];
    if (value === undefined) return `{${part.index}}`;
    return part.type === undefined ? value : typedValue(part.type, value);
  }).join('');
}
