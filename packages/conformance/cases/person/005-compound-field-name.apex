// variant: person-accounts
// getCompoundFieldName of the person fields of Account
List<String> parts = new List<String>();
for (Schema.SObjectField field : Account.SObjectType.getDescribe().fields.getMap().values()) {
    String compound = field.getDescribe().getCompoundFieldName();
    if (compound != null) {
        parts.add(field.getDescribe().getName() + '=' + compound);
    }
}
parts.sort();
for (String part : parts) {
    System.debug(part);
}
System.debug(Account.Name.getDescribe().getCompoundFieldName());
System.debug(Contact.Name.getDescribe().getCompoundFieldName());
