// The order and getters of several metadata relationships pointing at one custom metadata type, beside an entity-definition relationship on a child.
System.debug(Sb_KinMany__mdt.SObjectType.getDescribe().getChildRelationships().size());
for (Schema.ChildRelationship c : Sb_KinMany__mdt.SObjectType.getDescribe().getChildRelationships()) {
    System.debug(c.getChildSObject());
    System.debug(c.getField());
    System.debug(c.getRelationshipName());
    System.debug(c.isCascadeDelete());
    System.debug(c.isRestrictedDelete());
    System.debug(c.isDeprecatedAndHidden());
    System.debug(c.getJunctionIdListNames());
    System.debug(c.getJunctionReferenceTo());
}
System.debug(Sb_KinZeta__mdt.SObjectType.getDescribe().getChildRelationships().size());
System.debug(Sb_KinAnt__mdt.SObjectType.getDescribe().getChildRelationships().size());
