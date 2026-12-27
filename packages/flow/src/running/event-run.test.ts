import type { InvocableAction, NativeContext } from '@napex/apex-model';
import { ApexException } from '@napex/apex-model';
import { describe, expect, it } from 'vitest';
import { fakeFlows, flow, read, record, to, widget } from './fake-flow-host.ts';

const start = (more = '') => `<start><object>Widget__c</object><triggerType>PlatformEvent</triggerType>${more}${to('first')}</start>`;
const create = (name: string, next?: string) => `<recordCreates><name>${name}</name><object>Widget__c</object><inputAssignments><field>Tag__c</field><value><elementReference>$Record.Tag__c</elementReference></value></inputAssignments>${to(next)}</recordCreates>`;
const action = (name: string, model: string, next?: string) => `<actionCalls><name>${name}</name><actionName>Act</actionName><actionType>apex</actionType><flowTransactionModel>${model}</flowTransactionModel>${to(next)}</actionCalls>`;

const delivered = (body: string, tags: string[], call?: InvocableAction['call'], more = '') => {
  const def = flow('OnPing', `${body}${start(more)}`);
  const flows = fakeFlows([def], call && { invocable: () => ({ inputs: [], outputs: [], call }) });
  const failed = flows.runner.runEventFlow({} as NativeContext, { flow: 'OnPing', events: tags.map((Tag__c) => record(widget, { Tag__c })) });
  return { failed, saved: flows.saved.map(({ rows }) => rows.map((r) => read(r, 'Tag__c'))) };
};

describe('a flow on platform events', () => {
  it('serves the events of a batch together', () => {
    expect(delivered(create('first'), ['a', 'b'])).toEqual({ failed: [], saved: [['a', 'b']] });
  });

  it('names the events an unhandled fault stops', () => {
    const boom = () => {
      throw new ApexException('System.MathException', 'Divide by 0');
    };
    expect(delivered(action('first', 'CurrentTransaction'), ['a', 'b'], boom).failed).toEqual([0, 1]);
  });

  it('ends at an action in a new transaction', () => {
    const called: number[] = [];
    const call: InvocableAction['call'] = (requests) => (called.push(requests.length), requests.map(() => new Map()));
    const body = create('first', 'later') + action('later', 'NewTransaction', 'last') + create('last');
    expect(delivered(body, ['a'], call)).toEqual({ failed: [], saved: [['a']] });
    expect(called).toEqual([]);
  });

  it('is a gap at a transaction model no recording holds, in a subflow too', () => {
    const call: InvocableAction['call'] = (requests) => requests.map(() => new Map());
    expect(() => delivered(action('first', 'Automatic'), ['a'], call)).toThrow('an action of the transaction model Automatic');
    const child = flow('Child', `${action('inner', 'NewTransaction')}<start>${to('inner')}</start>`);
    const parent = flow('OnPing', `<subflows><name>first</name><flowName>Child</flowName></subflows>${start()}`);
    const { runner } = fakeFlows([parent, child], { invocable: () => ({ inputs: [], outputs: [], call }) });
    expect(() => runner.runEventFlow({} as NativeContext, { flow: 'OnPing', events: [record(widget, { Tag__c: 'a' })] })).toThrow('flow Child.inner: an action of the transaction model NewTransaction');
  });

  it('is a gap with entry conditions, which no org deploys', () => {
    const filter = '<filterLogic>and</filterLogic><filters><field>Tag__c</field><operator>EqualTo</operator><value><stringValue>go</stringValue></value></filters>';
    expect(() => delivered(create('first'), ['a'], undefined, filter)).toThrow('flow OnPing: entry conditions on a platform event');
  });
});
