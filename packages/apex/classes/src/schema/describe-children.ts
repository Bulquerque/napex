// Schema child relationships (case describe/015): getChildRelationships() of a DescribeSObjectResult and the getters of Schema.ChildRelationship, from the org's schema.

import { NotImplementedError, boolean, defineNativeClasses, ref, sobjectFieldValue, sobjectTypeValue, string, type NativeContext, type SObjectDescribe, type Value } from '@napex/apex-model';

import { inChildOrder } from '@napex/org/records';

import { readAsProperties } from './describe-properties.ts';
import { identityMethods } from './describe-identity.ts';

const CHILD_RELATIONSHIP = 'Schema.ChildRelationship';

type Child = NonNullable<SObjectDescribe['childRelationships']>[number];

const childOf = (self: Value) => (self as { t: 'Ref'; v: { native: Child } }).v.native;

export function childRelationshipsValue(ctx: NativeContext, d: SObjectDescribe): Value {
  if (!d.childRelationships || d.partialChildren) throw new NotImplementedError(`the child relationships of ${d.name}, which the schema lists only in part`, ctx.loc, 'project-data');
  return ctx.listOf(CHILD_RELATIONSHIP, inChildOrder(d.childRelationships).map((child) => ref({ type: { name: CHILD_RELATIONSHIP, args: [] }, fields: new Map(), native: child })));
}

function junctionsOf(ctx: NativeContext, self: Value, elementType: string, method: string): Value {
  if (!/__mdt$/i.test(childOf(self).childSObject)) throw new NotImplementedError(`Schema.ChildRelationship.${method}() of the child relationship ${childOf(self).childSObject}`, ctx.loc);
  return ctx.listOf(elementType, []);
}

export const describeChildrenClasses = defineNativeClasses({
  name: 'apex-classes/describe-children',
  register(r) {
    r.defineClass('ChildRelationship', {
      namespace: 'Schema',
      ...readAsProperties('ChildRelationship', {
        ...identityMethods((self) => `${childOf(self).childSObject}.${childOf(self).field}.${childOf(self).relationshipName}`.toLowerCase()),
        getChildSObject: { params: [], returns: 'Schema.SObjectType', impl: (_, self) => sobjectTypeValue(childOf(self).childSObject) },
        getField: { params: [], returns: 'Schema.SObjectField', impl: (ctx, self) => {
            const c = childOf(self);
            if (!c.field) throw new NotImplementedError(`the field of the child relationship ${c.childSObject}, which the schema lacks`, ctx.loc, 'project-data');
            return sobjectFieldValue(c.childSObject, c.field);
          } },
        getRelationshipName: { params: [], returns: 'String', impl: (_, self) => (childOf(self).relationshipName ? string(childOf(self).relationshipName!) : null) },
        isCascadeDelete: { params: [], returns: 'Boolean', impl: (_, self) => boolean(!!childOf(self).cascadeDelete) },
        isRestrictedDelete: { params: [], returns: 'Boolean', impl: (_, self) => boolean(!!childOf(self).restrictedDelete) },
        isDeprecatedAndHidden: { params: [], returns: 'Boolean', impl: () => boolean(false) },
        getJunctionIdListNames: { params: [], returns: 'List<String>', impl: (ctx, self) => junctionsOf(ctx, self, 'String', 'getJunctionIdListNames') },
        getJunctionReferenceTo: { params: [], returns: 'List<Schema.SObjectType>', impl: (ctx, self) => junctionsOf(ctx, self, 'Schema.SObjectType', 'getJunctionReferenceTo') },
      }),
    });
  },
});
