// The Database.DmlOptions a caller passes, read into the SaveOptions of the call (cases dml/149, 267, order/053, 054): DuplicateRuleHeader.allowSave, allowFieldTruncation, and the assignment and auto-response rules it asks for.

import type { ApexObject, AskedRules, Value } from '@napex/apex-model';
import type { SaveOptions } from '@napex/org/saving';

type Fields = ApexObject['fields'] | undefined;

const headerOf = (fields: Fields, name: string): Fields => {
  const header = fields?.get(name);
  return header?.t === 'Ref' ? (header.v as ApexObject).fields : undefined;
};

const isTrue = (fields: Fields, name: string): boolean => {
  const v = fields?.get(name);
  return v?.t === 'Boolean' && v.v;
};

function askedRules(fields: Fields): AskedRules | undefined {
  const assignment = headerOf(fields, 'assignmentRuleHeader');
  const id = assignment?.get('assignmentRuleId');
  const asked: AskedRules = {
    ...(id?.t === 'String' ? { assignment: { id: id.v } } : isTrue(assignment, 'useDefaultRule') && { assignment: 'default' as const }),
    ...(isTrue(headerOf(fields, 'emailHeader'), 'triggerAutoResponseEmail') && { autoResponse: true as const }),
  };
  return Object.keys(asked).length ? asked : undefined;
}

export function dmlOptionsOf(options: Value | undefined): SaveOptions {
  const fields = options?.t === 'Ref' ? (options.v as ApexObject).fields : undefined;
  const asksRules = askedRules(fields);
  return { allowSave: isTrue(headerOf(fields, 'duplicateRuleHeader'), 'allowSave'), allowFieldTruncation: isTrue(fields, 'allowFieldTruncation'), ...(asksRules && { asksRules }) };
}
