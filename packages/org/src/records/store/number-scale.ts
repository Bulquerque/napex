// A number field's value has the field's decimal places (cases dml/150, 151, 153): 5 saved to a Number(18, 2) field is 5.00, in a trigger's records and when read back; a number too large for the field keeps its exponent for the refusal (case dml/997).

import { DECIMAL_FIELD_TYPES, Decimal, decimal, findField, pow10, type FieldDescribe, type SObjectDescribe, type Slot } from '@napex/apex-model';

const tooLargeExponent = (value: Decimal, f: FieldDescribe): boolean =>
  value.scale < 0 && !!f.precision && String(value.unscaled).replace('-', '').length - value.scale > f.precision - f.scale!;

export function padToScale(d: SObjectDescribe, fields: Map<string, Slot>): void {
  for (const [key, slot] of fields) {
    const v = slot.value;
    if (v === null || (v.t !== 'Decimal' && v.t !== 'Integer' && v.t !== 'Long')) continue;
    const f = findField(d, slot.name);
    if (!f?.scale || !DECIMAL_FIELD_TYPES.has(f.type) || /(Latitude|Longitude)(__s)?$/.test(f.name)) continue;
    const value = v.t === 'Decimal' ? v.v : Decimal.fromInt(v.v);
    if (value.scale >= f.scale || tooLargeExponent(value, f)) continue;
    fields.set(key, { ...slot, value: decimal(new Decimal(value.unscaled * pow10(f.scale - value.scale), f.scale)) });
  }
}
