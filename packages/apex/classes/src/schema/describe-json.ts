// JSON.serialize of a Schema.DescribeSObjectResult (cases json/*-serialize-describe-*).
import { accessView } from '@napex/org/access';
import { LATEST_API_VERSION, NotImplementedError, boolean, string, type ChildRelationship, type DescribeWrite, type JsonValue, type NativeContext, type RecordType, type SObjectDescribe } from '@napex/apex-model';
import { describeFactsOf, inChildOrder, inDescribeOrder, isCustomObject, isRecordTypeAvailable } from '@napex/org/records';
import { orgRun } from '../apex-host/index.ts';
import { objectLabel } from './describe-translations.ts';

const SERVICES = `/services/data/v${LATEST_API_VERSION.toFixed(1)}/`;

const members = (entries: Record<string, JsonValue>): JsonValue => ({ members: Object.entries(entries) });
const items = (values: readonly JsonValue[]): JsonValue => ({ items: values });
const text = (v: string | undefined): JsonValue => (v === undefined ? null : string(v));
const strings = (values: readonly string[]): JsonValue => items(values.map(string));

export function describeJson(ctx: NativeContext, d: SObjectDescribe, option: string): JsonValue {
  const gap = (what: string) => new NotImplementedError(`JSON.serialize of the describe of ${d.name}, ${what}`, ctx.loc, 'project-data');
  const facts = describeFactsOf(d, ctx.loc);
  const access = accessView(orgRun(ctx), ctx);
  if (facts.writes.some((op) => !access.canObject(d, op))) throw new NotImplementedError(`JSON.serialize of the describe of ${d.name} for a user who cannot write it`, ctx.loc);
  const children = d.childRelationships;
  if (!children || d.partialChildren) throw gap('whose child relationships the schema lists only in part');
  const label = objectLabel(ctx, d, false);
  const labelPlural = objectLabel(ctx, d, true);
  if (label === undefined || labelPlural === undefined) throw gap('whose label the schema lacks');
  const recordTypes = access.recordTypes(d).recordTypes;
  if (!recordTypes) throw gap('whose record types the schema lacks');

  const is = (flag: string) => boolean(facts.flags.includes(flag));
  const writes = (op: DescribeWrite) => boolean(facts.writes.includes(op));
  const url = (path: string) => string(`${SERVICES}${path}`);

  const child = (c: ChildRelationship): JsonValue => {
    if (!c.field) throw gap(`whose child relationship ${c.childSObject} lacks its field`);
    const junction = facts.junctions?.find((j) => j.childSObject === c.childSObject && j.field === c.field) ?? c;
    return members({
      cascadeDelete: boolean(!!c.cascadeDelete),
      childSObject: string(c.childSObject),
      deprecatedAndHidden: boolean(false),
      field: string(c.field),
      junctionIdListNames: strings(junction.junctionIdListNames ?? []),
      junctionReferenceTo: strings(junction.junctionReferenceTo ?? []),
      relationshipName: text(c.relationshipName),
      restrictedDelete: boolean(!!c.restrictedDelete),
    });
  };

  const recordType = (rt: RecordType): JsonValue => {
    if (!rt.id) throw gap(`whose record type ${rt.developerName} lacks its Id`);
    return members({
      active: boolean(!!rt.active),
      available: boolean(isRecordTypeAvailable(rt)),
      defaultRecordTypeMapping: boolean(!!rt.default),
      developerName: string(rt.developerName),
      master: boolean(!!rt.master),
      name: string(rt.name),
      recordTypeId: string(rt.id),
      urls: members({ layout: url(`sobjects/${d.name}/describe/layouts/${rt.id}`) }),
    });
  };

  return members({
    actionOverrides: null,
    activateable: is('activateable'),
    associateEntityType: text(facts.associateEntityType),
    associateParentEntity: text(facts.associateParentEntity),
    childRelationships: items(inChildOrder(children).map(child)),
    compactLayoutable: is('compactLayoutable'),
    createable: writes('create'),
    custom: boolean(isCustomObject(d)),
    customSetting: boolean(!!d.customSetting),
    deepCloneable: is('deepCloneable'),
    defaultImplementation: null,
    deletable: writes('delete'),
    deprecatedAndHidden: boolean(false),
    extendedBy: null,
    extendsInterfaces: null,
    feedEnabled: boolean(d.feedEnabled ?? facts.flags.includes('feedEnabled')),
    fields: null,
    hasSubtypes: boolean(false),
    implementedBy: text(facts.implementedBy),
    implementsInterfaces: text(facts.implementsInterfaces),
    isInterface: is('isInterface'),
    isSubtype: boolean(false),
    keyPrefix: text(d.keyPrefix),
    label: string(label),
    labelPlural: string(labelPlural),
    layoutable: is('layoutable'),
    listviewable: null,
    lookupLayoutable: null,
    mergeable: is('mergeable'),
    mruEnabled: is('mruEnabled'),
    name: string(d.name),
    namedLayoutInfos: null,
    networkScopeFieldName: null,
    queryable: is('queryable'),
    recordTypeInfos: items(inDescribeOrder(recordTypes).map(recordType)),
    replicateable: is('replicateable'),
    retrieveable: is('retrieveable'),
    searchLayoutable: is('searchLayoutable'),
    searchable: is('searchable'),
    sobjectDescribeOption: string(option),
    supportedScopes: null,
    triggerable: is('triggerable'),
    undeletable: is('undeletable'),
    updateable: writes('edit'),
    urls: members(Object.fromEntries(facts.urls.map(([key, path]) => [key, url(path)]))),
  });
}
