// System.hashCode of records, and of object and field tokens, whose numbers differ by run.
System.debug(System.hashCode(new Account()));
System.debug(System.hashCode(new Account(Name = 'x')));
System.debug(System.hashCode(new Contact(LastName = 'x')));
System.debug(System.hashCode(new Account(Name = null)));
System.debug(System.hashCode(new Account(Name = 'x', NumberOfEmployees = 3)));
System.debug(System.hashCode(new Account(NumberOfEmployees = 3, Name = 'x')));
System.debug(System.hashCode(new Account(AnnualRevenue = 1.50)));
System.debug(new Account(Name = 'x').hashCode());
System.debug(System.hashCode(new List<Account>{ new Account(Name = 'x') }));
System.debug(System.hashCode(Account.SObjectType) == System.hashCode(Account.SObjectType));
System.debug(System.hashCode(Account.SObjectType) == System.hashCode(new Account().getSObjectType()));
System.debug(System.hashCode(Account.SObjectType) == System.hashCode(Schema.getGlobalDescribe().get('account')));
System.debug(System.hashCode(Account.SObjectType) == System.hashCode(Contact.SObjectType));
System.debug(System.hashCode(Account.SObjectType) == Account.SObjectType.hashCode());
System.debug(System.hashCode(Account.Name) == System.hashCode(Account.Name));
System.debug(System.hashCode(Account.Name) == System.hashCode(Schema.SObjectType.Account.fields.getMap().get('name')));
System.debug(System.hashCode(Account.Name) == System.hashCode(Contact.Name));
System.debug(System.hashCode(Account.Name) == Account.Name.hashCode());
