import { ApexException, NotImplementedError, type SourceLoc } from '@napex/apex-model';
import { loadError } from './refusals.ts';

const refused = (line: number, why: string): ApexException => loadError('System.StringException', `CSV Parse error (line ${line}): ${why}`);

export function* csvRows(text: string, loc: SourceLoc): Generator<string[]> {
  let pos = 0;
  let line = 1;

  const lineEnd = (): number => {
    if (text[pos] === '\n') return 1;
    if (text[pos] !== '\r') return 0;
    if (text[pos + 1] !== '\n') throw new NotImplementedError('Test.loadData of a CSV with a carriage return alone', loc);
    return 2;
  };
  const cellEnds = (): boolean => pos >= text.length || text[pos] === ',' || lineEnd() > 0;

  const quoted = (): string => {
    let value = '';
    for (pos++; ; pos++) {
      if (pos >= text.length) throw refused(line, 'EOF reached before closing an opened quote');
      if (text[pos] === '"' && text[pos + 1] === '"') pos++;
      else if (text[pos] === '"') break;
      if (text[pos] === '\n') line++;
      value += text[pos];
    }
    pos++;
    if (!cellEnds()) throw refused(line, 'Not expecting more text after end quote');
    return value;
  };
  const plain = (): string => {
    const start = pos;
    for (; !cellEnds(); pos++) if (text[pos] === '"') throw refused(line, 'Found unescaped quote. A value with quote should be within a quote');
    return text.slice(start, pos);
  };

  while (pos < text.length) {
    const blank = lineEnd();
    if (!blank) {
      const cells = [text[pos] === '"' ? quoted() : plain()];
      while (text[pos] === ',') {
        pos++;
        cells.push(text[pos] === '"' ? quoted() : plain());
      }
      yield cells;
    }
    if (pos < text.length) {
      pos += lineEnd();
      line++;
    }
  }
}
