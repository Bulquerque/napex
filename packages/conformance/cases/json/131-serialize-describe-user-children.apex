// The child relationships of User's describe JSON, by count and names. Napex lacks those the system fields of the org's custom objects and their shares give User, and those of the Localization objects.
String body = JSON.serialize(User.SObjectType.getDescribe(), true);
List<String> children = new List<String>();
for (Object c : (List<Object>) ((Map<String, Object>) JSON.deserializeUntyped(body)).get('childRelationships')) {
  Map<String, Object> child = (Map<String, Object>) c;
  String relationship = (String) child.get('relationshipName');
  children.add(child.get('childSObject') + '.' + child.get('field') + (relationship == null ? '' : ':' + relationship));
}
System.debug('User children ' + children.size() + ' ' + String.join(children, ' '));
