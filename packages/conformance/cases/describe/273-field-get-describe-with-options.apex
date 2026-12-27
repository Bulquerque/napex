// SObjectField.getDescribe with each FieldDescribeOptions value: whether the result equals the plain describe and answers the same, on text, picklist, reference and formula fields.
List<Schema.SObjectField> tokens = new List<Schema.SObjectField>{ Account.Name, Account.Industry, Contact.AccountId, Sb_Formula__c.Name };
for (Schema.SObjectField token : tokens) {
    Schema.DescribeFieldResult plain = token.getDescribe();
    for (FieldDescribeOptions o : FieldDescribeOptions.values()) {
        Schema.DescribeFieldResult d = token.getDescribe(o);
        System.debug(o + ' ' + d.getName() + ' ' + (d == plain) + ' ' + d.equals(plain) + ' ' + (d.hashCode() == plain.hashCode()));
        System.debug(d.getType() == plain.getType());
        System.debug(d.getLabel() == plain.getLabel());
        System.debug(d.getLength() == plain.getLength());
        System.debug(d.getPicklistValues().size() == plain.getPicklistValues().size());
        System.debug(d.getReferenceTo() == plain.getReferenceTo());
        System.debug(d.isAccessible() == plain.isAccessible());
        System.debug(d.getSObjectField() == token);
    }
}
System.debug(Account.Industry.getDescribe(FieldDescribeOptions.FULL_DESCRIBE).getPicklistValues().size() > 0);
System.debug(Contact.AccountId.getDescribe(FieldDescribeOptions.DEFAULT).getReferenceTo());
