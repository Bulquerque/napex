// What a query refused for access names in getInaccessibleFields(): every field the running user may not read, by object, the object in FROM first (cases tests/Tst_QueryInaccessibleFields, ...Edges, ...Joins).

import { ApexException, relationshipType, type FieldDescribe, type SObjectDescribe } from '@napex/apex-model';
import type { Asking } from '../querier.ts';

export type InaccessibleFields = readonly (readonly [object: string, fields: readonly string[]])[] | 'unrecorded';

interface QueryRefusal {
  inaccessible: InaccessibleFields;
}

export function inaccessibleFields(data: unknown): InaccessibleFields | undefined {
  return (data as QueryRefusal | undefined)?.inaccessible;
}

export class Refusals {
  first?: ApexException;
  unrecorded = false;
  private readonly fields = new Map<string, Set<string>>();

  constructor(at: SObjectDescribe) {
    this.fields.set(at.name, new Set());
  }

  refuse(error: ApexException): void {
    this.first ??= error;
  }

  name(at: Asking, on: SObjectDescribe, f: FieldDescribe): void {
    if (f.name.toLowerCase() === 'id' || at.access.canField(on, f, 'read') || leadsOutOfReach(at, f)) return;
    if (f.compoundFieldUnrecorded || (f.custom && f.compoundFieldName)) this.unrecorded = true;
    const named = this.fields.get(on.name) ?? new Set<string>();
    this.fields.set(on.name, named.add(f.compoundFieldName ?? f.name));
  }

  report(at: Asking, error: ApexException): ApexException {
    if (at.access.securityEnforced()) return error;
    const named = [...this.fields].filter(([, fields]) => fields.size).map(([object, fields]) => [object, [...fields]] as const);
    error.data = { inaccessible: this.unrecorded ? 'unrecorded' : named } satisfies QueryRefusal;
    return error;
  }
}

function leadsOutOfReach(at: Asking, f: FieldDescribe): boolean {
  if (f.type !== 'reference') return false;
  const target = relationshipType(f);
  const d = target === 'SObject' ? undefined : at.sobject(target);
  return !!d && !at.access.canObject(d, 'read');
}
