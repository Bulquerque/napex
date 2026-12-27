// Overloads of SObjectField, SObjectType and String, called with X.SObjectType where the object has a field of that name.
class Sb_Builder {
    public String which = '';
    public Sb_Builder withOverride(String name, Object value) { which += 'String;'; return this; }
    public Sb_Builder withOverride(SObjectField field, Object value) { which += 'SObjectField;'; return this; }
    public Sb_Builder of(SObjectType type) { which += 'of SObjectType;'; return this; }
    public Sb_Builder of(SObjectField field) { which += 'of SObjectField;'; return this; }
}
System.debug('SobjectType: ' + new Sb_Builder().withOverride(ObjectPermissions.SobjectType, 'Account').which);
System.debug('SObjectType: ' + new Sb_Builder().withOverride(ObjectPermissions.SObjectType, 'Account').which);
System.debug('Schema: ' + new Sb_Builder().withOverride(Schema.ObjectPermissions.SobjectType, 'Account').which);
System.debug('of SobjectType: ' + new Sb_Builder().of(ObjectPermissions.SobjectType).which);
System.debug('of SObjectType: ' + new Sb_Builder().of(ObjectPermissions.SObjectType).which);
System.debug('of Schema: ' + new Sb_Builder().of(Schema.ObjectPermissions.SObjectType).which);
System.debug('of getSObjectType: ' + new Sb_Builder().of(new ObjectPermissions().getSObjectType()).which);
System.debug('of control: ' + new Sb_Builder().of(Account.SObjectType).which);
