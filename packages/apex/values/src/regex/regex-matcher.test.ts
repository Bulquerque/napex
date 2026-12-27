import { describe, expect, it } from 'vitest';
import { newState, search, translate } from '../index.ts';
import { setRegion } from './regex-matcher.ts';

const found = (pattern: string) => {
  const matcher = newState(translate(undefined, pattern), 'a');
  return { matcher, hit: search(undefined, matcher, 'find') };
};

describe('Matcher.hitEnd where no recording settles it', () => {
  it.each([
    ['\\R', 'hitEnd and requireEnd of \\R'],
    ['a\\b', 'hitEnd and requireEnd of a pattern with lookaround'],
  ])('stops with a Gap for %s', (pattern, feature) => {
    const { matcher } = found(pattern);
    expect(() => matcher.ends(undefined)).toThrow(feature);
  });

  it('finds in such a pattern as long as hitEnd is not asked', () => {
    expect(found('a\\b').hit).toMatchObject({ index: 0, end: 1 });
  });
});

describe('a region with transparent, non-anchoring bounds', () => {
  const inRegion = (pattern: string, input: string, from: number, to: number) => {
    const matcher = newState(translate(undefined, pattern), input);
    setRegion(matcher, from, to);
    Object.assign(matcher, { transparent: true, anchoring: false });
    return matcher;
  };

  it('ends a match at the end of the region in a long input', { timeout: 2000 }, () => {
    const matcher = inRegion('(?s).+', '1 '.repeat(150_000), 0, 131_072);
    expect(search(undefined, matcher, 'find')).toMatchObject({ index: 0, end: 131_072 });
    expect(search(undefined, matcher, 'find')).toBeNull();
  });

  it('gives the places of the input, not of the region', () => {
    expect(search(undefined, inRegion('(a)b', 'ab ab ab', 2, 6), 'find')).toMatchObject({ index: 3, end: 5, spans: [[3, 5], [3, 4]] });
  });

  it('still sees the text outside the region through a lookahead', () => {
    expect(search(undefined, inRegion('a(?=b)', 'ab', 0, 1), 'find')).toMatchObject({ index: 0, end: 1 });
  });
});
