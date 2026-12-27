// LastViewedDate and LastReferencedDate: on a custom object with a tab, not on one without
void show(String name, Schema.SObjectType type) {
    Map<String, Schema.SObjectField> fields = type.getDescribe().fields.getMap();
    List<String> names = new List<String>(fields.keySet());
    names.sort();
    System.debug(name + ' ' + names);
    for (String field : new List<String>{ 'lastvieweddate', 'LastReferencedDate' }) {
        System.debug(name + ' ' + field + ' containsKey=' + fields.containsKey(field));
        if (!fields.containsKey(field)) {
            continue;
        }
        Schema.DescribeFieldResult d = fields.get(field).getDescribe();
        System.debug(d.getName() + ' | ' + d.getLabel() + ' | ' + d.getType() + ' | ' + d.getSoapType() + ' | ' + fields.get(field));
        System.debug('accessible=' + d.isAccessible() + ' createable=' + d.isCreateable() + ' updateable=' + d.isUpdateable() + ' permissionable=' + d.isPermissionable());
        System.debug('nillable=' + d.isNillable() + ' filterable=' + d.isFilterable() + ' sortable=' + d.isSortable() + ' groupable=' + d.isGroupable());
        System.debug('defaulted=' + d.isDefaultedOnCreate() + ' custom=' + d.isCustom() + ' calculated=' + d.isCalculated() + ' length=' + d.getLength() + ' help=' + d.getInlineHelpText());
    }
}
show('tabbed', Sb_Tabbed__c.SObjectType);
show('untabbed', Sb_Untabbed__c.SObjectType);
Schema.SObjectField viewed = Sb_Tabbed__c.LastViewedDate;
Schema.SObjectField referenced = Sb_Tabbed__c.LastReferencedDate;
System.debug(viewed);
System.debug(referenced);
System.debug(viewed == Sb_Tabbed__c.SObjectType.getDescribe().fields.getMap().get('LastViewedDate'));
System.debug(Schema.SObjectType.Sb_Tabbed__c.fields.LastReferencedDate.getName());
