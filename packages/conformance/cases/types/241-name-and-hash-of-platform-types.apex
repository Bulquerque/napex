// Type.getName() of platform classes in a namespace, and the hash made from it.
System.debug('schema ' + Schema.SObjectType.class.getName() + ' ' + System.hashCode(Schema.SObjectType.class));
System.debug('field ' + Schema.SObjectField.class.getName() + ' ' + System.hashCode(Schema.SObjectField.class));
System.debug('system ' + Http.class.getName() + ' ' + System.hashCode(Http.class) + ' ' + System.Http.class.getName());
System.debug('enum ' + LoggingLevel.class.getName() + ' ' + System.hashCode(LoggingLevel.class));
Type listed = List<Schema.SObjectType>.class;
System.debug('list ' + listed.getName());
