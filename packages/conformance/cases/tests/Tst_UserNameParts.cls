// switch: middleNames, nameSuffixes
@isTest
private class Tst_UserNameParts {
    static void report(String first, String middle, String suffix) {
        User u = new User(
            Username = 'sb.name.parts.info.' + UserInfo.getOrganizationId() + '@example.sb',
            Alias = 'sbnpi',
            Email = 'sb@example.com',
            FirstName = first,
            LastName = 'Lovelace',
            TimeZoneSidKey = 'America/Los_Angeles',
            LocaleSidKey = 'en_US',
            LanguageLocaleKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard Platform User'].Id
        );
        u.put('MiddleName', middle);
        u.put('Suffix', suffix);
        insert u;
        System.runAs(u) {
            System.assert(false, UserInfo.getName() + '|' + UserInfo.getFirstName() + '|' + UserInfo.getLastName());
        }
    }
    @isTest static void middleName() { report('Ada', 'Byron', null); }
    @isTest static void suffix() { report('Ada', null, 'Jr.'); }
    @isTest static void both() { report('Ada', 'Byron', 'Jr.'); }
    @isTest static void bothWithoutFirstName() { report(null, 'Byron', 'Jr.'); }
}
