// A custom metadata type no metadata relationship points at lists no child relationships.
System.debug(Sb_KinNone__mdt.SObjectType.getDescribe().getChildRelationships().size());
for (Schema.ChildRelationship c : Sb_KinNone__mdt.SObjectType.getDescribe().getChildRelationships()) {
    System.debug(c.getChildSObject());
    System.debug(c.getField());
    System.debug(c.getRelationshipName());
    System.debug(c.isCascadeDelete());
    System.debug(c.isRestrictedDelete());
    System.debug(c.isDeprecatedAndHidden());
    System.debug(c.getJunctionIdListNames());
    System.debug(c.getJunctionReferenceTo());
}
System.debug(Sb_KinOnly__mdt.SObjectType.getDescribe().getChildRelationships().size());
