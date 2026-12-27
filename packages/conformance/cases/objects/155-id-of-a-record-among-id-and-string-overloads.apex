// The Id of a record typed as SObject, or as its own type, among overloads of Id, String and Object.
String pick(Id value) { return 'Id ' + (value == null); }
String pick(String value) { return 'String ' + (value == null); }
String wide(Object value) { return 'Object'; }
String wide(Id value) { return 'Id'; }
String text(Object value) { return 'Object'; }
String text(String value) { return 'String'; }
SObject record = new Account();
System.debug(pick(record.Id));
System.debug(pick(record?.Id));
System.debug(wide(record.Id));
System.debug(text(record.Id));
Account account = new Account(Name = 'Acme');
insert account;
record = account;
System.debug(pick(record.Id));
System.debug(pick(record?.Id));
System.debug(pick(record.ID));
System.debug(wide(record.Id));
System.debug(text(record.Id));
System.debug(pick(account.Id));
System.debug(pick(account?.Id));
List<SObject> records = new List<SObject>{ account };
System.debug(pick(records[0].Id));
System.debug(pick(records.get(0).Id));
record = null;
System.debug(pick(record?.Id));
account = null;
System.debug(pick(account?.Id));
try {
    System.debug(pick(record.Id));
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
