import { describe, expect, it } from 'vitest';
import { connectedPorts } from '../index.ts';
import { createRuntime } from '@napex/apex-interpreter';
import { builtInClasses } from '@napex/apex-classes';

const run = (script: string) => createRuntime({ nativeClasses: builtInClasses, ...connectedPorts() }).runAnonymous(script, 'script.apex');

describe('the Math functions of a large angle', () => {
  it.each([
    ['sin', 90112],
    ['cos', 90112],
    ['tan', 12800],
  ])('Math.%s stops at an angle of %i, on either side of zero', (name, limit) => {
    const gap = `not implemented: Math.${name} of an angle of ${limit} or more`;
    expect(run(`System.debug(Math.${name}(${limit - 1}));`).notImplemented).toBeNull();
    expect(run(`System.debug(Math.${name}(${limit}));`).notImplemented).toContain(gap);
    expect(run(`System.debug(Math.${name}(-${limit}.0));`).notImplemented).toContain(gap);
  });
});
