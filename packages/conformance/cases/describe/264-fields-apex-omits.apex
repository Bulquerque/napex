// The fields a describe lists for objects the schema holds more fields of than Apex's describe does.
for (String name : new List<String>{ 'RecordType', 'ApexClass', 'ApexLog', 'AsyncApexJob', 'NamedCredential', 'StaticResource', 'EmailTemplate' }) {
    List<String> fields = new List<String>(Schema.getGlobalDescribe().get(name).getDescribe().fields.getMap().keySet());
    fields.sort();
    System.debug(name + ' ' + String.join(fields, ','));
}
