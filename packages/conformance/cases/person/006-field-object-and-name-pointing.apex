// variant: person-accounts
// getSObjectType() and isNamePointing() of the fields a person account takes from its contact
for (String name : new List<String>{ 'FirstName', 'PersonEmail', 'PersonContactId', 'Name', 'OwnerId' }) {
    Schema.DescribeFieldResult d = Account.SObjectType.getDescribe().fields.getMap().get(name).getDescribe();
    System.debug(d.getName() + ' ' + d.getSObjectType() + ' ' + d.isNamePointing());
}
