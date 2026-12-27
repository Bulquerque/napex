// X.SObjectType on an object that has a field named SobjectType, in each spelling, beside an object that has no such field.
void show(String label, Object value) {
    System.debug(label + ': ' + value + ' field=' + (value instanceof Schema.SObjectField) + ' type=' + (value instanceof Schema.SObjectType));
}
show('SobjectType', ObjectPermissions.SobjectType);
show('SObjectType', ObjectPermissions.SObjectType);
show('sobjecttype', objectpermissions.sobjecttype);
show('Schema SobjectType', Schema.ObjectPermissions.SobjectType);
show('Schema SObjectType', Schema.ObjectPermissions.SObjectType);
show('getSObjectType()', ObjectPermissions.getSObjectType());
show('instance getSObjectType()', new ObjectPermissions().getSObjectType());
show('control', Account.SObjectType);
show('describe name', Schema.SObjectType.ObjectPermissions.getName());
show('describe fields', Schema.SObjectType.ObjectPermissions.fields.SobjectType.getSObjectField());
System.debug('SobjectType getDescribe: ' + ObjectPermissions.SobjectType.getDescribe().getName());
System.debug('SObjectType getDescribe: ' + ObjectPermissions.SObjectType.getDescribe().getName());
System.debug('Schema getDescribe: ' + Schema.ObjectPermissions.SObjectType.getDescribe().getName());
System.debug('getDescribe getSObjectType: ' + ObjectPermissions.SObjectType.getDescribe().getSObjectType());
ObjectPermissions built = new ObjectPermissions();
built.put(ObjectPermissions.SObjectType, 'Account');
System.debug('put with the token: ' + built.SobjectType + ' ' + built.get(ObjectPermissions.SobjectType));
