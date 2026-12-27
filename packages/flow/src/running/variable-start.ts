// Flow runner: what each variable of an interview starts with: the input given for it, or else its default, which may name another resource (cases core/209-215).

import { childText, childrenNamed, type FlowVariable } from '@napex/schema';
import { Decimal, boolean, dateValue, datetimeValue, decimal, string, type Value } from '@napex/apex-model';
import { parseIsoDate, parseIsoDatetime, setScale } from '@napex/apex-values';
import type { Frame } from './compiled.ts';
import { flowGap } from './gap.ts';

const WHOLE_MERGE = /^\{!(.*)\}$/s;
const DECIMALS = /\.(\d*?)0*$/;
const EXPONENT_FROM = 1e7;

const REFERABLE: Readonly<Record<string, string>> = { String: 'String', Boolean: 'Boolean', Number: 'Number', Currency: 'Number', Date: 'Date', DateTime: 'DateTime' };

const isNumber = (v: FlowVariable): boolean => !v.isCollection && (v.dataType === 'Number' || v.dataType === 'Currency');

function shortest(d: Decimal): Value {
  let { unscaled, scale } = d;
  while (scale > 1 && unscaled % 10n === 0n) [unscaled, scale] = [unscaled / 10n, scale - 1];
  return decimal(scale < 1 ? new Decimal(unscaled * 10n ** BigInt(1 - scale), 1) : new Decimal(unscaled, scale));
}

function wholeNumber(n: number): Value {
  if (Math.abs(n) < EXPONENT_FROM) return shortest(new Decimal(BigInt(n), 0));
  const [mantissa = '', exponent = ''] = n.toExponential().split('e');
  const [units = '', fraction = '0'] = mantissa.split('.');
  return decimal(new Decimal(BigInt(units + fraction), fraction.length - Number(exponent)));
}

function givenNumber(frame: Frame, v: FlowVariable, value: Value): Value {
  if (value === null) return null;
  if (value.t === 'Decimal') return shortest(value.v);
  if (value.t === 'Double') return shortest(Decimal.parse(String(value.v)));
  if (value.t === 'Integer' || value.t === 'Long') {
    const n = Number(value.v);
    if (Number.isSafeInteger(n)) return wholeNumber(n);
  }
  throw flowGap(frame, v.name, `a ${value.t} given to a ${v.dataType} variable`);
}

export function startVariables(frame: Frame, inputs: ReadonlyMap<string, Value> | undefined): void {
  const variables = [...frame.flow.def.variables.values()];
  const started = new Set<number>();

  const start = (i: number): Value => {
    const v = variables[i]!;
    if (!started.has(i)) {
      started.add(i);
      if (v.value) frame.slots[i] = defaultOf(v);
    }
    return frame.slots[i]!;
  };

  const defaultOf = (v: FlowVariable): Value => {
    const literal = v.value!.children[0];
    const gap = () => flowGap(frame, v.name, `the default value of ${v.isInput ? 'an input' : 'a'} ${v.dataType} ${v.isCollection ? 'collection' : 'variable'}`);
    if (v.isCollection || !literal) throw gap();
    if (literal.name === 'elementReference') return referenced(v, literal.text, gap);
    switch (`${v.dataType} ${literal.name}`) {
      case 'String stringValue': {
        const merged = WHOLE_MERGE.exec(literal.text)?.[1];
        if (merged === undefined) return string(literal.text);
        if (merged.includes('}')) return null;
        if (!/^\w+$/.test(merged)) throw gap();
        return referenced(v, merged, gap);
      }
      case 'Boolean booleanValue':
        return boolean(literal.text === 'true');
      case 'Number numberValue':
      case 'Currency numberValue':
        if (Math.abs(Number(literal.text)) >= EXPONENT_FROM) throw gap();
        if (v.scale !== undefined && (DECIMALS.exec(literal.text)?.[1]?.length ?? 0) > v.scale) throw gap();
        return shortest(Decimal.parse(literal.text));
      case 'Date dateValue': {
        const days = parseIsoDate(literal.text);
        if (days === undefined) throw gap();
        return dateValue(days);
      }
      case 'DateTime dateTimeValue': {
        const ms = parseIsoDatetime(literal.text);
        if (ms === undefined) throw gap();
        return datetimeValue(ms);
      }
      default:
        throw gap();
    }
  };

  const referenced = (v: FlowVariable, name: string, gap: () => Error): Value => {
    const lower = name.toLowerCase();
    const i = variables.findIndex((x) => x.name.toLowerCase() === lower);
    const other = variables[i];
    if (other) {
      if (other.isCollection || other.dataType !== REFERABLE[v.dataType]) throw gap();
      const value = start(i);
      if (!isNumber(v) || value?.t !== 'Decimal') return value;
      return shortest(v.scale !== undefined && value.v.scale > v.scale ? setScale(value.v, v.scale, 'HALF_UP') : value.v);
    }
    if (v.dataType !== 'String') throw gap();
    const template = [...frame.flow.def.textTemplates.values()].find((t) => t.name.toLowerCase() === lower);
    if (template) return string(template.text);
    const constant = childrenNamed(frame.flow.def.node, 'constants').find((c) => childText(c, 'name')?.toLowerCase() === lower);
    const fixed = constant?.children.find((c) => c.name === 'value')?.children[0];
    if (fixed?.name !== 'stringValue' || fixed.text.includes('{!')) throw gap();
    return string(fixed.text);
  };

  variables.forEach((v, i) => {
    const given = v.isInput ? inputs?.get(v.name.toLowerCase()) : undefined;
    if (given === undefined) return;
    frame.slots[i] = isNumber(v) ? givenNumber(frame, v, given) : given;
    started.add(i);
  });
  variables.forEach((_, i) => start(i));
}
