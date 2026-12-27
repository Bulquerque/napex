import { ApexException, findField, newSObject, sobjectOf, string, type ApexObject, type EventFlow, type SObjectDescribe } from '@napex/apex-model';
import { describe, expect, it } from 'vitest';
import { fakeHost, type Trigger } from '../../../test/fake-host.ts';
import { ownUserId, runAs, runningUserId } from '../../records/index.ts';
import { deliverEvents, save, type FlowPort } from '../index.ts';

const field = (name: string, type = 'string') => ({ name, type, createable: true, updateable: true, nillable: true });
const pingWith = (...eventFlows: EventFlow[]) => ({ name: 'Ping__e', fields: ['ReplayId', 'EventUuid', 'CreatedById', 'Note__c'].map((n) => field(n)), eventFlows }) as unknown as SObjectDescribe;
const widget = { name: 'Widget__c', keyPrefix: 'a01', fields: [field('Id', 'id'), field('Name')] } as unknown as SObjectDescribe;
const OTHER = '005000000000009AAA';

const row = (d: SObjectDescribe, name: string, value: string): ApexObject => {
  const made = newSObject(d);
  sobjectOf(made)!.fields.set(name.toLowerCase(), { name: findField(d, name)!.name, value: string(value) });
  return made;
};
const noteOf = (e: ApexObject) => (sobjectOf(e)!.fields.get('note__c')!.value as { v: string }).v;

function bus(ping: SObjectDescribe, fails: (note: string, flow: string) => boolean = () => false, triggers: Record<string, Trigger> = {}) {
  const ran: string[] = [];
  const flows: FlowPort = {
    run: () => [],
    unbuiltActs: () => false,
    runOnEvents: ({ flow, events }) => {
      const notes = events.map(noteOf);
      ran.push(`${runningUserId(host.run) === OTHER ? 'other' : 'own'}: ${notes.join(',')}`);
      save(host, { verb: 'insert', rows: notes.map((n) => row(widget, 'Name', n)), allOrNone: true });
      return notes.flatMap((n, i) => (fails(n, flow) ? [i] : []));
    },
  };
  const { host } = fakeHost([ping, widget], triggers, { flows, freshStatics: () => void ran.push('fresh statics'), warn: (message) => void ran.push(message) });
  return {
    ran,
    host,
    publish: (...notes: string[]) => save(host, { verb: 'insert', rows: notes.map((n) => row(ping, 'Note__c', n)), allOrNone: false, entry: 'eventBus' }),
    deliver: () => deliverEvents(host.run, host),
    names: () => [...host.run.store.records.rowsOf(widget)].map((r) => (r.fields.get('name')?.value as { v: string }).v),
  };
}

describe('the flow of an event (case events/Tst_EventFlow)', () => {
  it('takes the events of each publisher in turn, as that user and with fresh statics', () => {
    const at = bus(pingWith({ name: 'OnPing' }));
    at.publish('a');
    runAs(at.host.run, OTHER, () => at.publish('b'));
    at.publish('c');
    at.deliver();
    expect(at.ran).toEqual(['fresh statics', 'own: a,c', 'fresh statics', 'other: b']);
  });

  it('runs every event as the default workflow user when it says so', () => {
    const at = bus(pingWith({ name: 'OnPing', asWorkflowUser: true }));
    runAs(at.host.run, OTHER, () => (at.publish('a'), at.deliver()));
    expect(at.ran).toEqual(['fresh statics', 'own: a']);
    expect(ownUserId(at.host.run)).not.toBe(OTHER);
  });

  it('undoes a batch in which events fail and runs it again without them', () => {
    const at = bus(pingWith({ name: 'OnPing' }), (note) => note === 'bad');
    at.publish('a', 'bad', 'b');
    at.deliver();
    expect(at.ran).toEqual(['fresh statics', 'own: a,bad,b', 'own: a,b']);
    expect(at.names()).toEqual(['a', 'b']);
  });

  it('runs beside a trigger with a warning, as the org promises no order', () => {
    const at = bus(pingWith({ name: 'OnPing' }), undefined, { Ping__e: ({ event }) => void (event === 'after insert' && at.ran.push('trigger')) });
    at.publish('a');
    at.deliver();
    expect(at.ran).toEqual(['trigger', expect.stringContaining('the org promises no order'), 'fresh statics', 'own: a']);
  });

  it('is a gap beside a trigger that asks for its events again', () => {
    const at = bus(pingWith({ name: 'OnPing' }), undefined, { Ping__e: ({ event }) => (event === 'after insert' ? { trigger: 'Ping__e_Trg', message: 'EventBus.RetryableException: again', stackTrace: '', retry: { message: 'again' } } : undefined) });
    at.publish('a');
    expect(at.deliver).toThrow('beside the trigger Ping__e_Trg, which asks to be run again');
  });

  it('is one subscriber of several: what one undoes, the others keep', () => {
    const at = bus(pingWith({ name: 'A' }, { name: 'B' }), (note, flow) => note === 'bad' && flow === 'A');
    at.publish('a', 'bad');
    at.deliver();
    expect(at.ran).toEqual([expect.stringContaining('flow A, flow B run on Ping__e: the org promises no order'), 'fresh statics', 'own: a,bad', 'own: a', 'fresh statics', 'own: a,bad']);
    expect(at.names()).toEqual(['a', 'a', 'bad']);
  });

  it('is a gap when more events fail in the run again, and for more events than a recording holds', () => {
    const seen: string[] = [];
    const at = bus(pingWith({ name: 'OnPing' }), (note) => note === 'a' || seen.push(note) > 1);
    at.publish('a', 'b');
    expect(at.deliver).toThrow('in which more events fail when it runs again');
    const many = bus(pingWith({ name: 'OnPing' }));
    many.publish(...new Array<string>(451).fill('a'));
    expect(many.deliver).toThrow('451 events of Ping__e delivered to a flow at once');
  });

  it('is a gap when it ends in an exception', () => {
    const at = bus(pingWith({ name: 'OnPing' }), () => {
      throw new ApexException('System.LimitException', 'Too many DML statements: 151');
    });
    at.publish('a');
    expect(at.deliver).toThrow('event-triggered flow OnPing on Ping__e that ends in System.LimitException');
  });
});
