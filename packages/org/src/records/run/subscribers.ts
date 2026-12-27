// What the event bus holds for a subscriber of a platform event: its retry count, its last error and the events it asked to be run again with.

import type { OrgRun, Subscriber } from './run-state.ts';

export const subscriberOf = ({ events }: OrgRun, trigger: string): Subscriber => events.subscribers.get(trigger) ?? { retries: 0, lastError: null, held: [] };
