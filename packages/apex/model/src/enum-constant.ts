import type { ApexObject } from './values.ts';

export interface EnumConstant {
  name: string;
  ordinal: number;
}

export function enumConstant(obj: ApexObject): EnumConstant | undefined {
  const n = obj.native as Partial<EnumConstant> | undefined;
  return n && typeof n.name === 'string' && typeof n.ordinal === 'number' ? (n as EnumConstant) : undefined;
}
