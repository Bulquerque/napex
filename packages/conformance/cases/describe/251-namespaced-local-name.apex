// getLocalName() of an installed package's objects and fields, asked by code outside the package's namespace: the prefix stays.
System.debug(btcdev__AsyncResult__c.SObjectType.getDescribe().getLocalName());
System.debug(btcdev__AsyncResult__c.SObjectType.getDescribe().getName());
System.debug(Schema.SObjectType.btcdev__AsyncResult__c.getLocalName());
System.debug(Schema.getGlobalDescribe().get('btcdev__asyncresult__c').getDescribe().getLocalName());
System.debug(btcdev__QueueableJobSetting__mdt.SObjectType.getDescribe().getLocalName());
System.debug(btcdev__QueueableJobSetting__mdt.btcdev__MaxRetries__c.getDescribe().getLocalName());
System.debug(btcdev__QueueableJobSetting__mdt.btcdev__MaxRetries__c.getDescribe().getName());
System.debug(Schema.SObjectType.btcdev__QueueableJobSetting__mdt.fields.btcdev__MaxRetries__c.getLocalName());
System.debug(btcdev__QueueableJobSetting__mdt.DeveloperName.getDescribe().getLocalName());
Set<String> cut = new Set<String>();
for (Schema.SObjectField f : btcdev__AsyncResult__c.SObjectType.getDescribe().fields.getMap().values()) {
    if (f.getDescribe().getLocalName() != f.getDescribe().getName()) {
        cut.add(f.getDescribe().getName());
    }
}
System.debug(cut);
