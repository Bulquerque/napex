// The Name record of a User owner who has a title, phone and role, through TYPEOF ... ELSE and a dotted path.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_NameOfUserOwner {
    @IsTest static void owner() {
        List<String> out = new List<String>();
        System.runAs(new User(Id = UserInfo.getUserId())) {
            UserRole role = new UserRole(Name = 'Sb Qnu', DeveloperName = 'Sb_Qnu');
            insert role;
            Profile p = [SELECT Id FROM Profile WHERE Name = 'System Administrator'];
            User u = new User(FirstName = 'Nina', LastName = 'Qnu', Alias = 'qnuown', Title = 'Chief', Phone = '555', Email = 'qnu@example.com', Username = 'qnu.owner@example.com.sbx', ProfileId = p.Id, UserRoleId = role.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
            insert u;
            insert new Case(Subject = 'qnu', OwnerId = u.Id);
        }
        for (String f : new List<String>{ 'Title', 'Phone', 'Email', 'Alias', 'NameOrAlias', 'IsActive', 'UserRoleId', 'ProfileId', 'RecordTypeId' }) {
            for (Case c : Database.query('SELECT TYPEOF Owner WHEN Group THEN Name ELSE ' + f + ' END FROM Case WHERE Subject = \'qnu\'')) {
                Object v = c.getSObject('Owner').get(f);
                out.add(f + '=' + (v == null ? 'null' : f.endsWith('Id') ? 'set' : String.valueOf(v)));
            }
        }
        for (Case c : [SELECT Owner.Title, Owner.Phone, Owner.Email, Owner.Alias FROM Case WHERE Subject = 'qnu']) {
            out.add('dotted ' + c.Owner.Title + ' ' + c.Owner.Phone + ' ' + c.Owner.Email + ' ' + c.Owner.Alias);
        }
        Assert.fail(String.join(out, ' | '));
    }
}
