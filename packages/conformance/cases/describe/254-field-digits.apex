// The digits of a field, as a getter and a property: only a whole number has them.
for (Schema.SObjectField token : new List<Schema.SObjectField>{ Account.NumberOfEmployees, Opportunity.FiscalYear, Account.AnnualRevenue, Opportunity.Probability, Account.BillingLatitude, Account.Name, Account.IsDeleted, Account.CreatedDate, Contact.AccountId, Sb_Rec__c.Name, Sb_Auto__c.Plain__c }) {
    Schema.DescribeFieldResult f = token.getDescribe();
    System.debug(f.name + ' ' + f.type + ' ' + f.digits + ' ' + f.getDigits() + ' ' + f.precision + ' ' + f.scale);
}
for (Schema.SObjectField token : Sb_Rule__c.SObjectType.getDescribe().fields.getMap().values()) {
    Schema.DescribeFieldResult f = token.getDescribe();
    if (f.custom) System.debug(f.name + ' ' + f.type + ' ' + f.digits);
}
