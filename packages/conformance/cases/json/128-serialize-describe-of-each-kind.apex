// JSON.serialize of a describe, its child relationships by count and names since the text is too long: standard objects of several kinds, custom objects with a tab, with search and with record types, and selected relationships of User, whose whole list is case json/131. Each org gives a custom object its own key prefix, so as the getKeyPrefix cases do, only its length shows.
String mask(String json) {
  String cut = json.substringBefore('"childRelationships":[') + json.substring(json.indexOf('"compactLayoutable"'));
  return cut.replaceAll('("keyPrefix":)"a\\w{2}"', '$1"***"').replaceAll('012[0-9A-Za-z]{15}', '012');
}
Map<String, Schema.SObjectType> all = Schema.getGlobalDescribe();
for (String name : new List<String>{ 'User', 'Account', 'Profile', 'PermissionSet', 'AccountShare', 'Task', 'Sb_Tabbed__c', 'Sb_Private__c', 'Sb_Untabbed__c', 'Sb_Nest__c' }) {
  String body = JSON.serialize(all.get(name).getDescribe(), true);
  System.debug(name + ' -> ' + mask(body));
  List<String> children = new List<String>();
  for (Object c : (List<Object>) ((Map<String, Object>) JSON.deserializeUntyped(body)).get('childRelationships')) {
    Map<String, Object> child = (Map<String, Object>) c;
    String relationship = (String) child.get('relationshipName');
    children.add(child.get('childSObject') + '.' + child.get('field') + (relationship == null ? '' : ':' + relationship));
  }
  if (name != 'User') System.debug(name + ' children ' + children.size() + ' ' + String.join(children, ' '));
  Matcher m = Pattern.compile('/v(\\d+\\.0)').matcher(body);
  System.debug(name + ' version ' + (m.find() ? m.group(1) : ''));
}
String described = JSON.serialize(User.SObjectType.getDescribe(), true);
for (String child : new List<String>{ 'Account","deprecatedAndHidden":false,"field":"OwnerId', 'Contact","deprecatedAndHidden":false,"field":"ReportsToId', 'User","deprecatedAndHidden":false,"field":"ManagerId', 'PermissionSetAssignment","deprecatedAndHidden":false,"field":"AssigneeId' }) {
  Matcher m = Pattern.compile('\\{"cascadeDelete":\\w+,"childSObject":"' + child + '"[^{}]*\\}').matcher(described);
  System.debug(m.find() ? m.group() : 'none');
}
