// A child relationship of a custom metadata type found by its child SObjectType names the children a deserialized record carries.
String relationshipName;
for (Schema.ChildRelationship c : Sb_KinOne__mdt.SObjectType.getDescribe().getChildRelationships()) {
    if (c.getChildSObject() == Sb_KinOnly__mdt.SObjectType) {
        relationshipName = c.getRelationshipName();
        System.debug(c.getField() == Sb_KinOnly__mdt.Parent__c);
        break;
    }
}
System.debug(relationshipName);
Sb_KinOne__mdt parent = (Sb_KinOne__mdt) JSON.deserialize(
    '{"DeveloperName":"Sb_Top","' + relationshipName + '":{"totalSize":1,"done":true,"records":[{"DeveloperName":"Sb_Under"}]}}',
    Sb_KinOne__mdt.class);
for (SObject child : parent.getSObjects(relationshipName)) {
    System.debug(child.get('DeveloperName'));
}
System.debug(parent.Sb_KinOnlies__r.size());
