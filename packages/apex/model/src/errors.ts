import type { SourceLoc } from './gap.ts';
import type { ApexObject } from './values.ts';

export * from './gap.ts';

export type TriggerChain = 'depth' | { code: string; message: string; fields: string[] };

export class ApexException extends Error {
  readonly type: string;
  loc?: SourceLoc | null;

  constructor(type: string, message: string, loc?: SourceLoc | null) {
    super(message);
    this.type = type;
    this.loc = loc;
    this.name = 'ApexException';
  }

  object?: ApexObject;

  uncatchable = false;

  data?: unknown;

  systemCode?: boolean;

  bareInTestResult?: boolean;

  triggerChain?: TriggerChain;

  externalEntryOnly?: boolean;

  externalEntry?: boolean;

  noApexFrame?: boolean;

  nullMessage?: boolean;
}

export function uncatchableException(type: string, message: string): ApexException {
  const err = new ApexException(type, message);
  err.uncatchable = true;
  return err;
}

export const nullPointer = () => new ApexException('System.NullPointerException', 'Attempt to de-reference a null object');

export const unsupportedInJson = (message: string) => (): never => {
  throw new ApexException('System.JSONException', message);
};

export const nullArgument = () => new ApexException('System.NullPointerException', 'Argument cannot be null.');

export function required<T>(v: T | null | undefined): T {
  if (v === null || v === undefined) throw nullArgument();
  return v;
}

export const nullArgumentAt = (position: number) => new ApexException('System.NullPointerException', `Argument ${position} cannot be null`);
