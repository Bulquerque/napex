// The other standard objects with a field named SobjectType.
String show(Object value) {
    return value + ' field=' + (value instanceof Schema.SObjectField) + ' type=' + (value instanceof Schema.SObjectType);
}
System.debug('FieldPermissions: ' + show(FieldPermissions.SObjectType) + ' / ' + show(FieldPermissions.SobjectType));
System.debug('RecordType: ' + show(RecordType.SObjectType));
System.debug('ListView: ' + show(ListView.SObjectType));
System.debug('QueueSobject: ' + show(QueueSobject.SObjectType));
System.debug('AssignmentRule: ' + show(AssignmentRule.SObjectType));
System.debug('DuplicateRule: ' + show(DuplicateRule.SObjectType));
System.debug('RecordType getDescribe: ' + RecordType.SObjectType.getDescribe().getName());
System.debug('Schema RecordType: ' + show(Schema.RecordType.SObjectType));
