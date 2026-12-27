import { ApexException, Decimal, NotImplementedError, boolean, dateValue, datetimeValue, decimal, integer, string, type FieldDescribe, type SourceLoc, type Value } from '@napex/apex-model';
import { parseIsoDate, parseIsoDatetime } from '@napex/apex-values';
import { loadError } from './refusals.ts';

export const NOT_A_NUMBER = Symbol('a number the save refuses');

const TEXT = new Set(['string', 'textarea', 'picklist', 'multipicklist', 'combobox', 'phone', 'email', 'url']);
const NUMBER = /^[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?d?$/;
const JAVA_NUMBER = /^[+-]?(Infinity|INF|NaN|0[xX].*|[\d.]+([eE][+-]?\d+)?[dDfF])$/;
const ZONE = /(Z|[+-]\d{2}:?\d{2})$/;

export const trimmed = (text: string): string => text.replace(/^[\x00-\x20]+|[\x00-\x20]+$/g, '');

const refused = (text: string, why: string): ApexException => loadError('System.StringException', `CSV Parse error: '${text}' ${why}`);

function numberOf(written: string, loc: SourceLoc): Value | typeof NOT_A_NUMBER {
  const text = trimmed(written);
  if (text === 'INF' || text === 'NaN') return NOT_A_NUMBER;
  if (NUMBER.test(text)) {
    const read = Number(text.replace(/d$/, ''));
    if (Number.isFinite(read)) return decimal(Decimal.fromDouble(read));
  }
  if (NUMBER.test(text) || JAVA_NUMBER.test(text)) throw new NotImplementedError(`Test.loadData of the number ${text}`, loc);
  throw refused(written, 'is not valid for the type xsd:double');
}

function integerOf(written: string): Value {
  const text = trimmed(written);
  const read = /^[+-]?\d+$/.test(text) ? Number(text) : NaN;
  if (read >= -2147483648 && read <= 2147483647) return integer(read);
  throw refused(written, 'is not a valid value for the type xsd:int');
}

function booleanOf(written: string): Value {
  const text = trimmed(written);
  const read = text.toLowerCase();
  if (read === 'true' || read === '1') return boolean(true);
  if (read === 'false' || read === '0') return boolean(false);
  throw refused(written, "is not valid for type xsd:boolean, should be '0', '1', 'true' or 'false'");
}

function dateOf(written: string, loc: SourceLoc): Value {
  const text = trimmed(written);
  const days = parseIsoDate(text.slice(0, 10));
  const rest = text.slice(10);
  if (days !== undefined && (!rest || (/^(Z|[+-]\d{2}:\d{2})$/.test(rest) && parseIsoDatetime(`${text.slice(0, 10)}T00:00:00${rest}`) !== undefined) || (ZONE.test(rest) && parseIsoDatetime(text) !== undefined))) return dateValue(days);
  if (days !== undefined) throw new NotImplementedError(`Test.loadData of the date ${text}`, loc);
  throw refused(written, 'is not a valid value for the type xsd:date');
}

function datetimeOf(written: string, loc: SourceLoc): Value {
  const text = trimmed(written);
  const ms = parseIsoDatetime(ZONE.test(text.slice(10)) ? text : `${text}Z`);
  if (ms !== undefined) return datetimeValue(ms);
  if (/^\d{4}-\d{2}-\d{2}(T.*|Z|[+-]\d{2}:?\d{2})$/.test(text)) throw new NotImplementedError(`Test.loadData of the date and time ${text}`, loc);
  throw refused(written, 'is not a valid value for the type xsd:dateTime');
}

export function csvValue(field: FieldDescribe, written: string, loc: SourceLoc): Value | typeof NOT_A_NUMBER {
  if (TEXT.has(field.type)) return string(trimmed(written));
  switch (field.type) {
    case 'double':
    case 'currency':
    case 'percent':
      return numberOf(written, loc);
    case 'int':
      return integerOf(written);
    case 'boolean':
      return booleanOf(written);
    case 'date':
      return dateOf(written, loc);
    case 'datetime':
      return datetimeOf(written, loc);
    default:
      throw new NotImplementedError(`Test.loadData of a ${field.type} field (${field.name})`, loc);
  }
}
