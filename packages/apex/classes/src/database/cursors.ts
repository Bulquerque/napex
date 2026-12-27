// Query cursors (cases soql/151, 152, 491): Database.getCursor and getPaginationCursor, with and without binds. The query runs once, when the cursor is made, and fixes which rows it holds; a fetch reads them as they are then and counts as a query (cases soql/482-484, limits/018, tests/Tst_CursorLimits).

import { boundMap, queryText } from './database-results.ts';
import { ApexException, NotImplementedError, defineNativeClasses, integer, ref, type ApexObject, type NativeContext, type Query, type Value } from '@napex/apex-model';
import { checkAccessLevel, modeOf, withAccessLevels } from './access-level.ts';
import { immutableCopy } from '@napex/apex-values';
import { countCursor, countCursorFetch } from '@napex/org/records';
import { orgRun, querierOf } from '../apex-host/index.ts';
import { heldPage, heldRows, holdRows, type HeldPage, type HeldQuery } from '@napex/org/querying';

const cursorOf = (self: Value): HeldQuery => (self as { v: { native: HeldQuery } }).v.native;
const pageOf = (self: Value): HeldPage => (self as { v: { native: HeldPage } }).v.native;
const numberOfRecords = { params: [], returns: 'Integer', impl: (_: NativeContext, self: Value) => integer(cursorOf(self).ids.length) };

function whole(ctx: NativeContext, v: Value | undefined, what: string): number {
  if (v === null || v === undefined) throw new NotImplementedError(`a null ${what} of a cursor fetch`, ctx.loc);
  if (v.t !== 'Integer') throw new NotImplementedError(`a ${what} of a cursor fetch that is no Integer`, ctx.loc);
  return v.v;
}

function bounds(ctx: NativeContext, self: Value, start: Value | undefined, count: Value | undefined): { held: HeldQuery; from: number; size: number } {
  const [from, size] = [whole(ctx, start, 'position'), whole(ctx, count, 'size')];
  const held = cursorOf(self);
  if (from < 0) throw new ApexException('System.InvalidParameterValueException', `Start position cannot be a negative value: ${from}`);
  if (size < 0) throw new ApexException('System.InvalidParameterValueException', `Fetch size cannot be a negative value: ${size}`);
  if (from + size > held.ids.length) throw new ApexException('System.InvalidParameterValueException', `Fetch beyond bound detected: ${from + size}`);
  return { held, from, size };
}

function fetched(ctx: NativeContext, rows: ApexObject[], atLeast = 0): Value {
  const list = ctx.listOf('SObject', rows.map(ref));
  countCursorFetch(orgRun(ctx), list, ctx.loc, atLeast);
  return list;
}

export const cursorsClasses = defineNativeClasses({
  name: 'apex-classes/cursors',
  register(r) {
    const made = (ctx: NativeContext, type: string, query: Query): Value => {
      const held = holdRows(orgRun(ctx), querierOf(ctx), query);
      countCursor(orgRun(ctx), held.ids.length, type === 'Database.PaginationCursor', ctx.loc);
      return ctx.newObject({ name: type, args: [] }, held);
    };
    const withBinds = (ctx: NativeContext, type: string, q: Value | undefined, binds: Value | undefined, level: Value | undefined): Value => {
      checkAccessLevel(ctx, level, 3);
      const text = queryText(q, 1);
      const query = ctx.parseQuery(text, boundMap(ctx, text, binds, (name) => `Key '${name}' does not exist in the bindMap`));
      const mode = modeOf(level);
      return made(ctx, type, mode === 'system' ? { ...query, mode } : mode === 'user' ? { ...query, userMode: true } : query);
    };
    const plain = (ctx: NativeContext, type: string, q: Value | undefined): Value => made(ctx, type, ctx.parseQuery(queryText(q, 1)));
    r.defineClass('Cursor', {
      namespace: 'Database',
      copy: immutableCopy,
      instance: {
        getNumRecords: numberOfRecords,
        fetch: {
          params: ['Integer', 'Integer'],
          returns: 'List<SObject>',
          impl: (ctx: NativeContext, self: Value, [start, count]: Value[]) => {
            const { held, from, size } = bounds(ctx, self, start, count);
            return fetched(ctx, heldRows(orgRun(ctx), querierOf(ctx), held, from, size));
          },
        },
      },
    });
    r.defineClass('PaginationCursor', {
      namespace: 'Database',
      copy: immutableCopy,
      instance: {
        getNumRecords: numberOfRecords,
        fetchPage: {
          params: ['Integer', 'Integer'],
          returns: 'Database.CursorFetchResult',
          impl: (ctx: NativeContext, self: Value, [start, count]: Value[]) => {
            const { held, from, size } = bounds(ctx, self, start, count);
            const page = heldPage(orgRun(ctx), querierOf(ctx), held, from, size);
            fetched(ctx, page.rows, 1);
            return ctx.newObject({ name: 'Database.CursorFetchResult', args: [] }, page);
          },
        },
      },
    });
    r.defineClass('CursorFetchResult', {
      notSerializable: 'unrecorded',
      namespace: 'Database',
      instance: {
        getRecords: { params: [], returns: 'List<SObject>', impl: (ctx: NativeContext, self: Value) => ctx.listOf('SObject', pageOf(self).rows.map(ref)) },
        getNextIndex: { params: [], returns: 'Integer', impl: (_: NativeContext, self: Value) => integer(pageOf(self).next) },
        getNumDeletedRecords: { params: [], returns: 'Integer', impl: (_: NativeContext, self: Value) => integer(pageOf(self).deleted) },
      },
    });
    r.defineClass('Database', {
      statics: withAccessLevels({
        getCursor: [{ params: ['String'], returns: 'Database.Cursor', impl: (ctx, [q]) => plain(ctx, 'Database.Cursor', q) }],
        getPaginationCursor: [{ params: ['String'], returns: 'Database.PaginationCursor', impl: (ctx, [q]) => plain(ctx, 'Database.PaginationCursor', q) }],
        getCursorWithBinds: [{ params: ['String', 'Map<String,Object>', 'System.AccessLevel'], returns: 'Database.Cursor', impl: (ctx, [q, b, level]) => withBinds(ctx, 'Database.Cursor', q, b, level) }],
        getPaginationCursorWithBinds: [
          { params: ['String', 'Map<String,Object>', 'System.AccessLevel'], returns: 'Database.PaginationCursor', impl: (ctx, [q, b, level]) => withBinds(ctx, 'Database.PaginationCursor', q, b, level) },
        ],
      }),
    });
  },
});
