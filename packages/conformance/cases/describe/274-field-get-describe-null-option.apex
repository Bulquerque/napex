// SObjectField.getDescribe with a null option, written as null and held in a variable, and on a null token.
try {
    System.debug(Account.Name.getDescribe(null).getName());
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
FieldDescribeOptions none;
try {
    System.debug(Account.Name.getDescribe(none).getName());
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
Schema.SObjectField token;
try {
    System.debug(token.getDescribe(FieldDescribeOptions.DEFAULT));
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
