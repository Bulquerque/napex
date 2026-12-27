// Plain EventBus.publish in a test for a user with and without create access on the event, from a class at the newest API version and one at 66.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_PlainPublishAccess {
    static User made(String alias, String permissionSet) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Plain', Alias = alias, Email = alias + '@example.com', Username = alias + '.pp@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            if (permissionSet != null) insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = :permissionSet].Id);
        }
        return u;
    }

    static String say(List<Database.SaveResult> rs) {
        List<String> out = new List<String>();
        for (Database.SaveResult r : rs) {
            List<String> errors = new List<String>();
            for (Database.Error e : r.getErrors()) {
                errors.add(e.getStatusCode() + ' [' + (e.getStatusCode() == StatusCode.OPERATION_ENQUEUED ? 'uuid' : e.getMessage()) + '] ' + e.getFields());
            }
            out.add(r.isSuccess() + ' id=' + r.getId() + ' ' + errors);
        }
        return String.valueOf(out);
    }

    static String attempt(Boolean old, Boolean isList) {
        try {
            if (old) return say(isList ? Sb_PlainPublishV66.many() : Sb_PlainPublishV66.one());
            return say(isList ? Sb_PlainPublish.many() : Sb_PlainPublish.one());
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    static void publishAs(User u, Boolean old) {
        List<String> out = new List<String>();
        System.runAs(u) {
            Integer statements = Limits.getDmlStatements();
            Integer rows = Limits.getDmlRows();
            out.add('1 ' + attempt(old, false));
            out.add('2 ' + attempt(old, true));
            out.add('3 statements=' + (Limits.getDmlStatements() - statements) + ' rows=' + (Limits.getDmlRows() - rows));
            Test.getEventBus().deliver();
            out.add('4 delivered ' + Evt_Log.seen.size());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void newestWithoutAccess() {
        publishAs(made('sbpp1', null), false);
    }

    @IsTest
    static void newestWithReadOnly() {
        publishAs(made('sbpp2', 'Sb_EventRead'), false);
    }

    @IsTest
    static void newestWithCreate() {
        publishAs(made('sbpp3', 'Sb_EventPublish'), false);
    }

    @IsTest
    static void oldWithoutAccess() {
        publishAs(made('sbpp4', null), true);
    }

    @IsTest
    static void oldWithReadOnly() {
        publishAs(made('sbpp5', 'Sb_EventRead'), true);
    }
}
