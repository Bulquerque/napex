// Mapper: reserved names — a class declaring a word the org reads as syntax is refused in the org's words (cases compile/128-135, 151, 162; in anonymous Apex and triggers cases core/216-221, compile/160).

import { NotImplementedError } from '@napex/apex-model';

const SYNTAX_WORDS = new Set(
  `abstract and as asc break bulk by catch class commit continue delete desc do else enum extends false final finally for from global
  having if implements in insert instanceof interface like limit list map merge new not null nulls on or override private protected
  public return select static super testmethod this throw trigger true try undelete update upsert using virtual webservice where while`.split(/\s+/),
);

const PLACEHOLDER_WORDS: ReadonlySet<string> = new Set([...SYNTAX_WORDS, 'void']);

export const RESERVED_NAMES: ReadonlySet<string> = new Set(
  `activate any array autonomous begin bigdecimal blob boolean byte case cast char collect const currency date datetime decimal default
  double end exception exit export float goto group hint import inner int integer into join long loop number object of outer package
  parallel pragma retrieve rollback set short sobject sort string switch synchronized system then time transaction void when`.split(/\s+/),
);

export interface Token {
  text: string;
  line: number;
  column: number;
  start: number;
  stop: number;
  channel: number;
  tokenIndex: number;
}

export function reservedAt(recognizer: unknown, offending: unknown): Token | undefined {
  const stream = (recognizer as { _input?: { get?(i: number): Token } })._input;
  if (typeof offending !== 'object' || !offending || !stream?.get) return undefined;
  const found = offending as Token;
  let previous: Token | undefined;
  for (let i = found.tokenIndex - 1; i >= 0 && previous?.channel !== 0; i--) previous = stream.get(i);
  return [found, previous].find((t) => t && PLACEHOLDER_WORDS.has(t.text.toLowerCase()));
}

interface Attempt {
  readonly listener: { readonly errors: readonly unknown[]; readonly reserved: Token | undefined };
  check(): void;
}

function replaced(text: string, word: Token, placeholder: string): string | undefined {
  const lines = text.split('\n');
  const line = [...lines[word.line - 1]!];
  if (line.slice(word.column, word.column + word.text.length).join('') !== word.text) return undefined;
  line.splice(word.column, word.text.length, placeholder);
  lines[word.line - 1] = line.join('');
  return lines.join('\n');
}

export function parsedAroundReserved<P extends Attempt>(source: string, parse: (text: string) => P) {
  const words = new Map<string, string>();
  let text = source;
  let failed: (() => void) | undefined;
  let first: string | undefined;
  for (;;) {
    const parsed = parse(text);
    const { errors, reserved } = parsed.listener;
    const next = errors.length && reserved ? replaced(text, reserved, `zq_reserved_${words.size}`) : undefined;
    if (next === undefined) {
      if (errors.length) (failed ?? parsed.check)();
      const confirm = (restored: ReadonlySet<string>) => {
        if (first && !restored.has(first)) failed!();
      };
      return { parsed, words, confirm };
    }
    const key = `${reserved!.line}:${reserved!.column + 1}`;
    words.set(key, reserved!.text);
    first ??= key;
    failed ??= parsed.check;
    text = next;
  }
}

export type NamePlace =
  | { kind: 'name' }
  | { kind: 'member' }
  | { kind: 'local'; initialized: boolean; first: boolean }
  | { kind: 'constant'; only: boolean };

export interface WrittenType {
  shape: 'plain' | 'generic' | 'array';
  base: string;
}

const BARE_QUIRKS = new Set('and commit false for in limit list map new null or super this true update using'.split(' '));
const MISSING_SEMICOLON = new Set('false for list map new null super this true update'.split(' '));
const EXPECTING_SEMICOLON = new Set('and commit limit or using in'.split(' '));
const TYPED_QUIRKS_RECORDED = new Set(['select', 'break']);

const unexpected = (token: string): string => `Unexpected token '${token}'.`;

function genericLocal(name: string, base: string, initialized: boolean): string | undefined {
  const collection = base.toLowerCase();
  if (collection === 'list' || (collection === 'map' && !initialized)) return unexpected(base);
  return collection === 'set' && initialized ? unexpected(name) : undefined;
}

function typedRefusal(name: string, place: NamePlace, { shape, base }: WrittenType): string | undefined {
  if (!TYPED_QUIRKS_RECORDED.has(name.toLowerCase()) || place.kind === 'constant') return undefined;
  if (place.kind === 'member') return unexpected(shape === 'array' ? '[' : '<');
  if (place.kind === 'local' && place.first) return shape === 'array' ? "Missing ';' at '['" : genericLocal(name, base, place.initialized);
  return unexpected(name);
}

function localRefusal(word: string, name: string, place: { initialized: boolean; first: boolean }): string | undefined {
  const quirk = word === 'instanceof' || BARE_QUIRKS.has(word) || MISSING_SEMICOLON.has(word);
  if (!quirk) return undefined;
  if (!place.first) throw new NotImplementedError(`the reserved word ${name} as a later variable of a declaration`);
  if (!place.initialized) return word === 'instanceof' ? "Unexpected token ';'." : `Extra ';', at '${name}'.`;
  if (word === 'instanceof') return "Unexpected token '='.";
  if (MISSING_SEMICOLON.has(word)) return `Missing ';' at '${name}'`;
  return EXPECTING_SEMICOLON.has(word) ? `Expecting ';' but was: '${name}'` : undefined;
}

export function reservedRefusal(name: string, place: NamePlace, type: WrittenType): string | undefined {
  const word = name.toLowerCase();
  if (!SYNTAX_WORDS.has(word)) return undefined;
  if (type.shape !== 'plain') {
    const typed = typedRefusal(name, place, type);
    if (typed) return typed;
    throw new NotImplementedError(`the reserved word ${name} as a name after a ${type.shape} type`);
  }
  if (place.kind === 'constant') {
    if (!place.only) throw new NotImplementedError(`the reserved word ${name} as one of several enum constants`);
    return `Extra '}', at '${name}'.`;
  }
  return (place.kind === 'local' ? localRefusal(word, name, place) : undefined) ?? unexpected(name);
}
