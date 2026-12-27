// The credential getters and SOQL on NamedCredential in a test, with and without SeeAllData and for a user with and without access to a principal (card 170 Q26, Q30).
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_ConnectApiReads {
    static String reads() {
        List<String> out = new List<String>();
        for (String name : new List<String>{ 'Sb_CredCustom', 'Sb_Missing' }) {
            try { out.add(ConnectApi.NamedCredentials.getExternalCredential(name).developerName); } catch (Exception e) { out.add(e.getTypeName() + ' ' + e.getMessage()); }
        }
        for (String name : new List<String>{ 'Sb_NamedFull', 'Sb_Missing' }) {
            try { out.add(ConnectApi.NamedCredentials.getNamedCredential(name).developerName); } catch (Exception e) { out.add(e.getTypeName() + ' ' + e.getMessage()); }
        }
        try { out.add('listed ' + fixtures()); } catch (Exception e) { out.add(e.getTypeName() + ' ' + e.getMessage()); }
        try { out.add('soql ' + [SELECT COUNT() FROM NamedCredential WHERE DeveloperName LIKE 'Sb_Named%']); } catch (Exception e) { out.add(e.getTypeName() + ' ' + e.getMessage()); }
        try { out.add('access rows ' + [SELECT COUNT() FROM SetupEntityAccess WHERE Parent.Name LIKE 'Sb_Cred%']); } catch (Exception e) { out.add(e.getTypeName() + ' ' + e.getMessage()); }
        return String.join(out, ', ');
    }

    static String fixtures() {
        List<String> names = new List<String>();
        for (ConnectApi.ExternalCredential e : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
            if (e.developerName.startsWith('Sb_Cred')) names.add(e.developerName);
        }
        return String.join(names, ' ');
    }

    static String asUser(Boolean withAccess) {
        return asUser('Minimum Access - Salesforce', withAccess);
    }

    static String asUser(String profileName, Boolean withAccess) {
        Profile p = [SELECT Id FROM Profile WHERE Name = :profileName];
        User u = new User(LastName = 'Cred', Alias = 'cred', Email = 'cred@example.com', Username = 'cred.' + p.Id + (withAccess ? '.with' : '') + '@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'en_US', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            if (withAccess) insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_CredAccess'].Id);
        }
        String seen;
        System.runAs(u) {
            seen = reads();
        }
        return seen;
    }

    @IsTest static void plain() {
        Assert.fail(reads());
    }

    @IsTest(SeeAllData=true) static void seeingAllData() {
        Assert.fail(reads());
    }

    @IsTest static void userWithoutAccess() {
        Assert.fail(asUser(false));
    }

    @IsTest static void userWithAccess() {
        Assert.fail(asUser(true));
    }

    @IsTest(SeeAllData=true) static void userWithoutAccessSeeingAllData() {
        Assert.fail(asUser(false));
    }

    @IsTest(SeeAllData=true) static void userWithAccessSeeingAllData() {
        Assert.fail(asUser(true));
    }

    @IsTest(SeeAllData=true) static void standardUserWithoutAccess() {
        Assert.fail(asUser('Standard User', false));
    }

    @IsTest(SeeAllData=true) static void standardUserWithAccess() {
        Assert.fail(asUser('Standard User', true));
    }
}
