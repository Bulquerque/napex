// A custom metadata type with one metadata relationship pointing at it, and every getter of the child.
System.debug(Sb_KinOne__mdt.SObjectType.getDescribe().getChildRelationships().size());
for (Schema.ChildRelationship c : Sb_KinOne__mdt.SObjectType.getDescribe().getChildRelationships()) {
    System.debug(c.getChildSObject());
    System.debug(c.getField());
    System.debug(c.getRelationshipName());
    System.debug(c.isCascadeDelete());
    System.debug(c.isRestrictedDelete());
    System.debug(c.isDeprecatedAndHidden());
    System.debug(c.getJunctionIdListNames());
    System.debug(c.getJunctionReferenceTo());
}
