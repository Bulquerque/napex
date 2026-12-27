// The children of Account, Contact and Opportunity whose objects getGlobalDescribe() does not list still describe: name, key prefix, label and field, and their flags.
Map<String, Schema.SObjectType> everything = Schema.getGlobalDescribe();
Set<String> outside = new Set<String>{ 'ActivityRecurrence2', 'ActivityRecurrence2Exception', 'CollabDocumentMetricRecord', 'CollabTemplateMetricRecord', 'CollabUserEngmtRecordLink', 'FileBasedDataImport' };
Map<String, Schema.DescribeSObjectResult> seen = new Map<String, Schema.DescribeSObjectResult>();
for (Schema.SObjectType parent : new List<Schema.SObjectType>{ Account.SObjectType, Contact.SObjectType, Opportunity.SObjectType }) {
    for (Schema.ChildRelationship c : parent.getDescribe().getChildRelationships()) {
        String child = String.valueOf(c.getChildSObject());
        if (!outside.contains(child)) continue;
        Schema.DescribeSObjectResult d = c.getChildSObject().getDescribe(SObjectDescribeOptions.DEFERRED);
        seen.put(child, d);
        System.debug(parent + ' ' + d.getName() + ' ' + d.getKeyPrefix() + ' ' + d.getLabel() + ' ' + String.valueOf(c.getField()));
    }
}
for (String name : new List<String>{ 'ActivityRecurrence2', 'ActivityRecurrence2Exception', 'CollabDocumentMetricRecord', 'CollabTemplateMetricRecord', 'CollabUserEngmtRecordLink', 'FileBasedDataImport' }) {
    Schema.DescribeSObjectResult d = seen.get(name);
    System.debug(name + ' listed ' + everything.containsKey(name.toLowerCase()) + ' ' + d.getLabelPlural() + ' custom ' + d.isCustom() + ' ' + d.isCustomSetting() + ' access ' + d.isAccessible() + ' query ' + d.isQueryable() + ' dml ' + d.isCreateable() + d.isUpdateable() + d.isDeletable() + d.isUndeletable() + ' search ' + d.isSearchable() + ' merge ' + d.isMergeable() + ' feed ' + d.isFeedEnabled() + ' hidden ' + d.isDeprecatedAndHidden());
}
