// Every getter of a field set, its members and a child relationship read as a property.
for (String name : new List<String>{ 'Sb_Listing', 'Sb_Empty' }) {
    Schema.FieldSet fs = Sb_Rec__c.SObjectType.getDescribe().fieldSets.getMap().get(name);
    System.debug(fs.name);
    System.debug(fs.label);
    System.debug(fs.description);
    System.debug(fs.namespace);
    System.debug(fs.sobjectType);
    System.debug(fs.fields.size());
    for (Schema.FieldSetMember m : fs.fields) {
        System.debug(m.fieldPath + ' | ' + m.label + ' | ' + m.required + ' | ' + m.dbRequired + ' | ' + m.type + ' | ' + m.sobjectField);
    }
}
for (Schema.FieldSetMember m : Schema.SObjectType.Sb_Child__c.fieldSets.Sb_Path.fields) {
    System.debug(m.fieldPath + ' | ' + m.label + ' | ' + m.required + ' | ' + m.dbRequired + ' | ' + m.type + ' | ' + m.sobjectField);
}
for (Schema.ChildRelationship c : Sb_Parent__c.SObjectType.getDescribe().childRelationships) {
    if (String.valueOf(c.childSObject).endsWith('__c')) {
        System.debug(c.childSObject + ' | ' + c.field + ' | ' + c.relationshipName + ' | ' + c.cascadeDelete + ' | ' + c.restrictedDelete + ' | ' + c.deprecatedAndHidden);
    }
}
