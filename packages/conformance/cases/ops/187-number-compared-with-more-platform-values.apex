// == and != between a number and more platform values held as Object, in both orders
void compare(String label, Object a, Object b) {
    try {
        System.debug(label + ' == ' + (a == b) + ' != ' + (a != b));
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}

void compareAll(String name, Object value) {
    for (Object n : new List<Object>{ 1, 0L, Double.valueOf('1'), 1.0 }) {
        compare('number ' + n + ', ' + name + ':', n, value);
        compare(name + ', number ' + n + ':', value, n);
    }
}

Database.SaveResult saved = Database.insert(new Account(), false);
Schema.DescribeSObjectResult described = Account.SObjectType.getDescribe();

compareAll('Contact', new Contact(LastName = 'a'));
compareAll('platform enum', LoggingLevel.ERROR);
compareAll('DmlException', new DmlException('1'));
compareAll('NullPointerException', new NullPointerException());
compareAll('HttpResponse', new HttpResponse());
compareAll('PageReference', new PageReference('/1'));
compareAll('Url', new Url('https://example.com/1'));
compareAll('Pattern', Pattern.compile('1'));
compareAll('Matcher', Pattern.compile('1').matcher('1'));
compareAll('UUID', UUID.randomUUID());
compareAll('TimeZone', UserInfo.getTimeZone());
compareAll('Location', Location.newInstance(1, 1));
compareAll('SObjectType', Account.SObjectType);
compareAll('SObjectField', Account.Name);
compareAll('DescribeSObjectResult', described);
compareAll('DescribeFieldResult', Account.Name.getDescribe());
compareAll('PicklistEntry', Account.Industry.getDescribe().getPicklistValues()[0]);
compareAll('RecordTypeInfo', described.getRecordTypeInfos()[0]);
compareAll('ChildRelationship', described.getChildRelationships()[0]);
compareAll('SaveResult', saved);
compareAll('DatabaseError', saved.getErrors()[0]);
compareAll('Savepoint', Database.setSavepoint());
compareAll('QueryLocator', Database.getQueryLocator('SELECT Id FROM Account'));
compareAll('JSONGenerator', JSON.createGenerator(false));
compareAll('JSONParser', JSON.createParser('1'));
compareAll('XmlStreamWriter', new XmlStreamWriter());
compareAll('Document', new Dom.Document());
compareAll('RestRequest', new RestRequest());
compareAll('RestResponse', new RestResponse());
compareAll('SingleEmailMessage', new Messaging.SingleEmailMessage());
