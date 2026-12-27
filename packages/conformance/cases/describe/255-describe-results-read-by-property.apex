// Every getter of a field describe, an object describe and a picklist entry read as a property.
for (Schema.SObjectField token : new List<Schema.SObjectField>{ Account.Name, Account.Industry, Account.AnnualRevenue, Contact.AccountId, Account.Id, Sb_Auto__c.Plain__c, Sb_Auto__c.Dated__c, Sb_RollKid__c.Name, Case.CaseNumber, Sb_Trig__c.Code__c }) {
    Schema.DescribeFieldResult f = token.getDescribe();
    System.debug(f.name + ' autoNumber=' + f.autoNumber);
    System.debug(f.name + ' calculated=' + f.calculated);
    System.debug(f.name + ' cascadeDelete=' + f.cascadeDelete);
    System.debug(f.name + ' caseSensitive=' + f.caseSensitive);
    System.debug(f.name + ' compoundFieldName=' + f.compoundFieldName);
    System.debug(f.name + ' createable=' + f.createable);
    System.debug(f.name + ' custom=' + f.custom);
    System.debug(f.name + ' defaultedOnCreate=' + f.defaultedOnCreate);
    System.debug(f.name + ' defaultValue=' + f.defaultValue);
    System.debug(f.name + ' defaultValueFormula=' + f.defaultValueFormula);
    System.debug(f.name + ' externalId=' + f.externalId);
    System.debug(f.name + ' filterable=' + f.filterable);
    System.debug(f.name + ' groupable=' + f.groupable);
    System.debug(f.name + ' inlineHelpText=' + f.inlineHelpText);
    System.debug(f.name + ' nameField=' + f.nameField);
    System.debug(f.name + ' nillable=' + f.nillable);
    System.debug(f.name + ' permissionable=' + f.permissionable);
    System.debug(f.name + ' precision=' + f.precision);
    System.debug(f.name + ' relationshipOrder=' + f.relationshipOrder);
    System.debug(f.name + ' restrictedPicklist=' + f.restrictedPicklist);
    System.debug(f.name + ' scale=' + f.scale);
    System.debug(f.name + ' soapType=' + f.soapType);
    System.debug(f.name + ' sobjectField=' + f.sobjectField);
    System.debug(f.name + ' sortable=' + f.sortable);
    System.debug(f.name + ' unique=' + f.unique);
    System.debug(f.name + ' updateable=' + f.updateable);
    System.debug(f.name + ' length=' + f.length);
    System.debug(f.name + ' relationshipName=' + f.relationshipName);
    System.debug(f.name + ' referenceTo=' + f.referenceTo);
    System.debug(f.name + ' picklistValues=' + f.picklistValues.size());
}
List<Schema.PicklistEntry> entries = Account.Industry.getDescribe().picklistValues;
System.debug(entries[0].value + ' ' + entries[0].label + ' ' + entries[0].active + ' ' + entries[0].defaultValue);
System.debug(Account.Name.getDescribe().picklistValues);
System.debug(Schema.SObjectType.Account.fields.Industry.PICKLISTVALUES.size() == entries.size());
for (Schema.SObjectType token : new List<Schema.SObjectType>{ Account.SObjectType, Sb_Rec__c.SObjectType, Sb_Parent__c.SObjectType }) {
    Schema.DescribeSObjectResult d = token.getDescribe();
    System.debug(d.name + ' accessible=' + d.accessible);
    System.debug(d.name + ' createable=' + d.createable);
    System.debug(d.name + ' custom=' + d.custom);
    System.debug(d.name + ' customSetting=' + d.customSetting);
    System.debug(d.name + ' deletable=' + d.deletable);
    System.debug(d.name + ' deprecatedAndHidden=' + d.deprecatedAndHidden);
    System.debug(d.name + ' feedEnabled=' + d.feedEnabled);
    System.debug(d.name + ' keyPrefix=' + d.keyPrefix);
    System.debug(d.name + ' label=' + d.label);
    System.debug(d.name + ' labelPlural=' + d.labelPlural);
    System.debug(d.name + ' localName=' + d.localName);
    System.debug(d.name + ' mergeable=' + d.mergeable);
    System.debug(d.name + ' name=' + d.name);
    System.debug(d.name + ' queryable=' + d.queryable);
    System.debug(d.name + ' searchable=' + d.searchable);
    System.debug(d.name + ' sobjectType=' + d.sobjectType);
    System.debug(d.name + ' undeletable=' + d.undeletable);
    System.debug(d.name + ' updateable=' + d.updateable);
    System.debug(d.recordTypeInfos.size());
    System.debug(d.recordTypeInfos[0].name);
    System.debug(d.recordTypeInfosByName.keySet());
    System.debug(d.recordTypeInfosByDeveloperName.keySet());
    System.debug(d.recordTypeInfosById.size());
    System.debug(d.childRelationships.size() == d.getChildRelationships().size());
}
Schema.DescribeFieldResult none;
try {
    System.debug(none.picklistValues);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
