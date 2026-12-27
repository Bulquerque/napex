// SOQL: a parsed query goes in and its rows come out, in steps: validate, find rows, filter, group, sort, shape (cases soql/*).
import { type ApexObject, type Query } from '@napex/apex-model';
import { countQuery, type OrgRun } from '../../records/index.ts';
import { inMode, refuseUnrecordedGrants } from '../../access/index.ts';
import { asking, type Answer, type Asking, type Querier } from '../querier.ts';
import { semiJoined } from './semi-join.ts';
import { refuseViewAggregate, sourceRows } from '../views/computed-views.ts';
import { matches } from './filter.ts';
import { aggregateColumns, grouped, isAggregate } from './group.ts';
import { describeOf } from './paths.ts';
import { unqualified } from './qualified.ts';
import { arranged, shaped } from './shape.ts';
import { admit } from './validate.ts';

export function query(run: OrgRun, querier: Querier, q: Query): Answer {
  return inQueryMode(run, querier, q, answer);
}

type Read = (sub: Query) => ApexObject[];

export function inQueryMode<T>(run: OrgRun, querier: Querier, q: Query, answering: (at: Asking, q: Query, read: Read) => T): T {
  if (q.mode === 'system') return inMode(run, 'system', () => inQueryMode(run, querier, { ...q, mode: undefined }, answering));
  if (q.userMode) return inMode(run, 'user', () => inQueryMode(run, querier, { ...q, userMode: undefined }, answering));
  if (q.securityEnforced) return inMode(run, 'securityEnforced', () => inQueryMode(run, querier, { ...q, securityEnforced: undefined }, answering));
  const at = asking(run, querier);
  const read: Read = (sub) => query(run, querier, sub).rows;
  return at.access.defaultsToSystem() ? inMode(run, 'system', () => answering(at, q, read)) : answering(at, q, read);
}

export function countedQuery(run: OrgRun, querier: Querier, q: Query): ApexObject[] {
  const { rows, queryRows } = query(run, querier, q);
  countQuery(run, queryRows, querier.loc);
  return rows;
}

function answer(at: Asking, written: Query, read: Read): Answer {
  const d = describeOf(at, written.from);
  const unprefixed = unqualified(d, written);
  admit(at, d, unprefixed);
  const q = semiJoined(unprefixed, read, at.loc);
  const aggregate = isAggregate(q);
  if (aggregate) refuseViewAggregate(at, d, q);
  const columns = aggregate ? aggregateColumns(at, d, q) : undefined;
  const found = at.access.readable(d, sourceRows(at, d, q));
  const matched = q.where ? found.filter((r) => matches(at, d, r, q.where!, q.allRows)) : found;
  if (d.name === 'ObjectPermissions') refuseUnrecordedGrants(at.run, at.loc, d, matched);
  if (columns) return grouped(at, d, matched, q, columns);
  const rows = arranged(at, d, matched, q);
  if (!q.select.some((s) => s.kind === 'count')) return shaped(at, d, rows, q);
  return { type: d.name, rows: [], count: rows.length, queryRows: 1 };
}
