import { describe, expect, it } from 'vitest';
import { NotImplementedError } from '@napex/apex-model';
import { parseAnonymous, parseClass } from '@napex/apex-parser';

const of = (member: string) => () => parseClass(`public class Held {\n    ${member}\n}`);

describe('a class declaring a word the org reads as syntax', () => {
  it('is refused in the words of the org', () => {
    expect(of('Integer select;')).toThrow("Unexpected token 'select'.");
    expect(of('Integer break;')).toThrow("Unexpected token 'break'.");
  });

  it('stops with a Gap where no recording words the refusal', () => {
    expect(of('List<Integer> limit;')).toThrow(NotImplementedError);
    expect(of('enum Colour { A, select }')).toThrow(NotImplementedError);
  });

  it('keeps the error of a source that is broken in another way', () => {
    expect(of('void run() { return null }')).toThrow("missing ';' at '}'");
  });

  it('refuses it in anonymous Apex too', () => {
    expect(() => parseAnonymous('Integer select = 1;')).toThrow("Unexpected token 'select'.");
  });
});
