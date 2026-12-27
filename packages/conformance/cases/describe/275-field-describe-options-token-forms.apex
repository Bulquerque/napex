// getDescribe with an option on a field token reached through a field map and through Schema.SObjectType, and the result cached in a map.
Map<String, Schema.SObjectField> fields = Account.SObjectType.getDescribe().fields.getMap();
System.debug(fields.get('name').getDescribe(FieldDescribeOptions.FULL_DESCRIBE).getName());
System.debug(Schema.SObjectType.Account.fields.Name.getSObjectField().getDescribe(FieldDescribeOptions.DEFAULT).getName());
Map<String, Schema.DescribeFieldResult> cache = new Map<String, Schema.DescribeFieldResult>();
cache.put(String.valueOf(Account.Name), Account.Name.getDescribe(FieldDescribeOptions.DEFAULT));
System.debug(cache.get('Name').getName());
