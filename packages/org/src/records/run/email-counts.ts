// The email invocations a limit context has used.

import type { OrgRun } from './run-state.ts';

export const emailInvocations = ({ email }: OrgRun): number => email.counts.at(-1)!;
