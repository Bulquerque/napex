// getCompoundFieldName and compoundFieldName: the parts of names, addresses and geolocations, the compound fields, Name fields and plain fields
void show(Schema.SObjectField field) {
    Schema.DescribeFieldResult d = field.getDescribe();
    String compound = d.getCompoundFieldName();
    System.debug(d.getName() + '=' + (compound == null ? 'null' : '"' + compound + '"'));
}
show(Account.Name);
show(Contact.Name);
show(Lead.Name);
show(User.Name);
show(Sb_Place__c.Name);
show(Account.BillingAddress);
show(Contact.MailingAddress);
show(Account.BillingStreet);
show(Account.ShippingLatitude);
show(Contact.MailingGeocodeAccuracy);
show(Lead.Street);
show(User.City);
show(Contact.Salutation);
show(Contact.FirstName);
show(Contact.LastName);
show(Sb_Place__c.Geo__c);
show(Sb_Place__c.Geo__Latitude__s);
show(Sb_Place__c.Geo__Longitude__s);
show(Opportunity.FiscalYear);
show(Account.Industry);
show(Account.Id);

System.debug(Schema.SObjectType.Contact.fields.OtherCity.compoundFieldName);
System.debug(Account.Website.getDescribe().compoundFieldName);

for (Schema.SObjectType type : new List<Schema.SObjectType>{
    Account.SObjectType, Contact.SObjectType, Lead.SObjectType, User.SObjectType, Order.SObjectType,
    Contract.SObjectType, Opportunity.SObjectType, Individual.SObjectType, Asset.SObjectType,
    WorkOrder.SObjectType, Organization.SObjectType, Schema.Location.SObjectType, Case.SObjectType, Sb_Place__c.SObjectType
}) {
    List<String> parts = new List<String>();
    for (Schema.SObjectField field : type.getDescribe().fields.getMap().values()) {
        String compound = field.getDescribe().getCompoundFieldName();
        if (compound != null) {
            parts.add(field.getDescribe().getName() + '=' + compound);
        }
    }
    parts.sort();
    System.debug(type + ' ' + String.join(parts, ' '));
}
