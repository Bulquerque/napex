// Test.* helpers that set up records: setCreatedDate (case tests/Tst_B3_TestData) and getStandardPricebookId (case tests/Tst_StandardPricebook).

import { ApexException, defineNativeClasses, ref, sobjectTypeName, string, type NativeContext, type Value } from '@napex/apex-model';
import { setStoredCreatedDate, STANDARD_PRICEBOOK_ID } from '@napex/org/records';
import { loadData } from '@napex/org/saving';
import { orgRun, querierOf, saveHost } from '../apex-host/index.ts';

function setCreatedDate(ctx: NativeContext, [id, date]: Value[]): void {
  if (id === null || id === undefined) {
    throw new ApexException('System.InvalidParameterValueException', 'Provide the ID of a test-context sObject as the first parameter for setCreatedDate().');
  }
  if (!setStoredCreatedDate(orgRun(ctx), (id as { v: string }).v, date ?? null)) {
    throw new ApexException('System.InvalidParameterValueException', 'Provide a DateTime value as the second parameter for setCreatedDate().');
  }
}

function loaded(ctx: NativeContext, [type, resource]: Value[]): Value {
  const object = type?.t === 'Ref' ? sobjectTypeName(type.v)! : null;
  return ctx.listOf('SObject', loadData(saveHost(ctx), querierOf(ctx), object, resource?.t === 'String' ? resource.v : null).map(ref));
}

export const testDataClasses = defineNativeClasses({
  name: 'apex-classes/test-data',
  register(r) {
    r.defineClass('Test', {
      statics: {
        getStandardPricebookId: { params: [], returns: 'Id', impl: () => string(STANDARD_PRICEBOOK_ID) },
        setCreatedDate: { params: ['Id', 'Datetime'], returns: 'void', impl: setCreatedDate },
        loadData: { params: ['Schema.SObjectType', 'String'], returns: 'List<SObject>', impl: loaded },
        calculatePermissionSetGroup: [
          { params: ['Id'], returns: 'void', impl: () => undefined },
          { params: ['List<Id>'], returns: 'void', impl: () => undefined },
        ],
      },
    });
  },
});
