// The sobjectDescribeOption a describe's JSON names, and the API version of its urls, by how the describe was asked for and by the class's apiVersion.
void show(String label, Object v) {
  String json = JSON.serialize(v);
  Matcher option = Pattern.compile('"sobjectDescribeOption":"(\\w+)"').matcher(json);
  Matcher version = Pattern.compile('/v(\\d+\\.0)').matcher(json);
  System.debug(label + ' ' + (option.find() ? option.group(1) : '') + ' ' + (version.find() ? version.group(1) : ''));
}
System.debug('class at 58.0 ' + Json_OldVersion.describe().substringBetween('"sobject":"', '"'));
show('getDescribe', PermissionSet.SObjectType.getDescribe());
show('FULL', PermissionSet.SObjectType.getDescribe(SObjectDescribeOptions.FULL));
show('DEFERRED', PermissionSet.SObjectType.getDescribe(SObjectDescribeOptions.DEFERRED));
show('DEFAULT', PermissionSet.SObjectType.getDescribe(SObjectDescribeOptions.DEFAULT));
show('static', Schema.SObjectType.PermissionSet);
show('describeSObjects', Schema.describeSObjects(new List<String>{ 'PermissionSet' })[0]);
show('describeSObjects FULL', Schema.describeSObjects(new List<String>{ 'PermissionSet' }, SObjectDescribeOptions.FULL)[0]);
Schema.DescribeSObjectResult used = PermissionSet.SObjectType.getDescribe();
String before = JSON.serialize(used);
used.fields.getMap();
used.getChildRelationships();
used.getRecordTypeInfos();
System.debug('same after use ' + (before == JSON.serialize(used)));
