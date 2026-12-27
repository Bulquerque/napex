// variant: multi-account-contacts
// Every standard object of the org but AccountBrand, which the standard schema has and this org lacks: each answers no record type info, or the one of Master; the names that answer Master.
Map<String, Schema.SObjectType> globals = Schema.getGlobalDescribe();
List<String> keys = new List<String>(globals.keySet());
keys.sort();
List<String> master = new List<String>();
for (String key : keys) {
    if (key.contains('__') || key == 'accountbrand') continue;
    Schema.DescribeSObjectResult d = globals.get(key).getDescribe(SObjectDescribeOptions.DEFERRED);
    List<Schema.RecordTypeInfo> infos = d.getRecordTypeInfos();
    if (infos.isEmpty()) continue;
    Schema.RecordTypeInfo i = infos[0];
    String shape = infos.size() + ' ' + i.getDeveloperName() + ' ' + i.getName() + ' ' + i.getRecordTypeId() + ' ' + i.isMaster() + ' ' + i.isActive() + ' ' + i.isAvailable() + ' ' + i.isDefaultRecordTypeMapping();
    if (shape != '1 Master Master 012000000000000AAA true true true true') System.debug(d.getName() + ' ' + shape);
    master.add(d.getName());
}
for (Integer at = 0; at < master.size(); at += 20) {
    List<String> line = new List<String>();
    for (Integer i = at; i < Math.min(at + 20, master.size()); i++) line.add(master[i]);
    System.debug(String.join(line, ','));
}
