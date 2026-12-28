// What an exception held by an async job says of the copy it is, read by the jobs' port (case async/041).

import type { ApexObject, Value } from '@napex/apex-model';

export interface QueuedCopy {
  cause: Value;
  copied?: boolean;
  rebuilt?: boolean;
}

export function keepsTheTraceItWasQueuedWith(obj: ApexObject): boolean {
  const { copied, rebuilt, cause } = obj.native as QueuedCopy;
  return (!!copied && !rebuilt) || (cause !== null && keepsTheTraceItWasQueuedWith((cause as { v: ApexObject }).v));
}
