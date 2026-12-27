// Writing LastViewedDate and LastReferencedDate, and reading them from a record that has none
Sb_Tabbed__c r = new Sb_Tabbed__c(Name = 'Sb one');
for (String field : new List<String>{ 'LastViewedDate', 'LastReferencedDate' }) {
    try {
        r.put(field, Datetime.newInstanceGmt(2020, 1, 1));
        System.debug('put ' + r.get(field));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
Sb_Tabbed__c parsed = (Sb_Tabbed__c) JSON.deserialize('{"Name":"Sb parsed","LastViewedDate":"2020-01-01T00:00:00.000+0000"}', Sb_Tabbed__c.class);
System.debug(parsed.LastViewedDate);
try {
    insert parsed;
    System.debug('inserted');
    System.debug([SELECT LastViewedDate FROM Sb_Tabbed__c WHERE Id = :parsed.Id].LastViewedDate);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
Sb_Tabbed__c stored = new Sb_Tabbed__c(Name = 'Sb stored');
insert stored;
Sb_Tabbed__c changed = (Sb_Tabbed__c) JSON.deserialize('{"Id":"' + stored.Id + '","LastReferencedDate":"2020-01-01T00:00:00.000+0000"}', Sb_Tabbed__c.class);
try {
    update changed;
    System.debug([SELECT LastReferencedDate FROM Sb_Tabbed__c WHERE Id = :stored.Id].LastReferencedDate);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
Account account = (Account) JSON.deserialize('{"Name":"Sb viewed","LastViewedDate":"2020-01-01T00:00:00.000+0000"}', Account.class);
try {
    insert account;
    System.debug([SELECT LastViewedDate FROM Account WHERE Id = :account.Id].LastViewedDate);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
Sb_Untabbed__c other = new Sb_Untabbed__c();
try {
    System.debug(other.get('LastViewedDate'));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
try {
    other.put('LastReferencedDate', null);
    System.debug('put');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
