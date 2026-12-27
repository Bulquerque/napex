// PermissionSet.Name and PermissionSet.Label as values and as overload arguments.
class Sb_Builder {
    public String which = '';
    public Sb_Builder withOverride(String name, Object value) { which += 'String;'; return this; }
    public Sb_Builder withOverride(SObjectField field, Object value) { which += 'SObjectField ' + field + ';'; return this; }
}
System.debug('both: ' + new Sb_Builder().withOverride(PermissionSet.Name, 'a').withOverride(PermissionSet.Label, 'b').which);
Object name = PermissionSet.Name;
Object label = PermissionSet.Label;
System.debug('Name: ' + name + ' ' + (name instanceof Schema.SObjectField));
System.debug('Label: ' + label + ' ' + (label instanceof Schema.SObjectField));
System.debug('lower: ' + new Sb_Builder().withOverride(permissionset.name, 'a').which);
