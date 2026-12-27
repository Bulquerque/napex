import { integer, type Value } from '@napex/apex-model';
import { describe, expect, it } from 'vitest';
import { fakeFlows, flow, literal, reference } from './fake-flow-host.ts';

const held = (name: string, dataType: string, value: string, more = '') => `<variables><name>${name}</name><dataType>${dataType}</dataType><isCollection>false</isCollection><isInput>false</isInput><isOutput>true</isOutput>${more}<value>${value}</value></variables>`;
const run = (body: string, inputs: Record<string, Value> = {}) => fakeFlows([flow('Starts', body)]).invoke(inputs);

describe('a default that names another resource', () => {
  it('rounds half up to the scale of the variable it starts (case core/212)', () => {
    const out = run(held('vCut', 'Number', reference('vHalf'), '<scale>0</scale>') + held('vHalf', 'Number', '<numberValue>2.5</numberValue>', '<scale>1</scale>'));
    expect(String(out.vCut)).toBe('3.0');
  });

  it.each([
    ['a formula', held('vOut', 'String', reference('f'))],
    ['a field', held('vOut', 'String', literal('{!$Record.Name}'))],
    ['a resource of another type', held('vOut', 'String', literal('{!vOn}')) + held('vOn', 'Boolean', '<booleanValue>true</booleanValue>')],
  ])('stops with a Gap for %s', (_, body) => {
    expect(() => run(body)).toThrow('flow Starts.vOut: the default value of a String variable');
  });
});

it.each(['Number', 'Currency'])('a %s default with more decimals than the variable holds stops with a Gap, which no org deploys', (type) => {
  expect(() => run(held('vOut', type, '<numberValue>1.75</numberValue>', '<scale>0</scale>'))).toThrow(`flow Starts.vOut: the default value of a ${type} variable`);
});

it('a Number default whose extra decimals are zeros starts the variable, as the org deploys it', () => {
  expect(String(run(held('vOut', 'Number', '<numberValue>1.00</numberValue>', '<scale>0</scale>')).vOut)).toBe('1.0');
});

it('a collection default stops with a Gap, which no org deploys', () => {
  const body = '<variables><name>vOut</name><dataType>String</dataType><isCollection>true</isCollection><isInput>false</isInput><isOutput>true</isOutput><value><stringValue>a</stringValue></value></variables>';
  expect(() => run(body)).toThrow('flow Starts.vOut: the default value of a String collection');
});

it('a Number input past the recorded whole numbers is taken as the org converts it (case core/214)', () => {
  const body = '<variables><name>vIn</name><dataType>Number</dataType><isCollection>false</isCollection><isInput>true</isInput><isOutput>true</isOutput></variables>';
  expect(String(run(body, { vIn: integer(10000000) }).vIn)).toBe('1.0E+7');
});
