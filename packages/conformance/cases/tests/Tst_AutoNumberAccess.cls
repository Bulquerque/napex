// An auto-number field needs a field grant of its own: object read alone, then with the field granted.
@IsTest
private class Tst_AutoNumberAccess {
    private static User reader(Boolean fieldGranted) {
        User u = new User(ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id, Username = 'sb-auto-access@example.com.napex' + fieldGranted, LastName = 'Reader', Alias = 'sbauto', Email = 'sb@example.com', TimeZoneSidKey = 'GMT', LocaleSidKey = 'en_US', LanguageLocaleKey = 'en_US', EmailEncodingKey = 'UTF-8');
        PermissionSet p = new PermissionSet(Name = 'Sb_AutoReader', Label = 'Sb AutoReader');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            insert p;
            insert new ObjectPermissions(ParentId = p.Id, SobjectType = 'Sb_Auto__c', PermissionsRead = true);
            if (fieldGranted) insert new FieldPermissions(ParentId = p.Id, SobjectType = 'Sb_Auto__c', Field = 'Sb_Auto__c.Plain__c', PermissionsRead = true);
            insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = p.Id);
        }
        return u;
    }
    @IsTest
    static void withoutTheFieldGrant() {
        System.runAs(reader(false)) {
            Assert.isTrue(Schema.SObjectType.Sb_Auto__c.isAccessible());
            Assert.isFalse(Schema.SObjectType.Sb_Auto__c.fields.Plain__c.isAccessible());
        }
    }
    @IsTest
    static void withTheFieldGrant() {
        System.runAs(reader(true)) {
            Assert.isTrue(Schema.SObjectType.Sb_Auto__c.fields.Plain__c.isAccessible());
            Assert.isFalse(Schema.SObjectType.Sb_Auto__c.fields.Ref__c.isAccessible());
        }
    }
}
