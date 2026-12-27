// EventBus.publishWithAccessLevel in a test: what each access level answers for a user with and without create access on the event.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_PublishAccess {
    static User limited(String alias) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Limited', Alias = alias, Email = alias + '@example.com', Username = alias + '.pa@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
        }
        return u;
    }

    static User granted(String alias, String profile, String permissionSet) {
        Profile p = [SELECT Id FROM Profile WHERE Name = :profile];
        User u = new User(LastName = 'Granted', Alias = alias, Email = alias + '@example.com', Username = alias + '.pa@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            if (permissionSet != null) insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = :permissionSet].Id);
        }
        return u;
    }

    static void userModeAs(User u) {
        List<String> out = new List<String>();
        System.runAs(u) {
            Integer statements = Limits.getDmlStatements();
            Integer rows = Limits.getDmlRows();
            out.add('1 one ' + attempt(new Sb_Event__e(Note__c = 'a'), AccessLevel.USER_MODE, false));
            out.add('2 other event ' + attempt(new Sb_Event2__e(Note__c = 'b'), AccessLevel.USER_MODE, false));
            out.add('3 ' + counts(statements, rows));
            out.add('4 ' + delivered());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void userModeWithCreate() {
        userModeAs(granted('sbpa3', 'Minimum Access - Salesforce', 'Sb_EventPublish'));
    }

    @IsTest
    static void userModeWithReadOnly() {
        userModeAs(granted('sbpa4', 'Minimum Access - Salesforce', 'Sb_EventRead'));
    }

    @IsTest
    static void userModeAsStandardUser() {
        userModeAs(granted('sbpa5', 'Standard User', null));
    }

    static String say(Database.SaveResult r) {
        List<String> errors = new List<String>();
        for (Database.Error e : r.getErrors()) {
            String message = e.getStatusCode() == StatusCode.OPERATION_ENQUEUED ? 'uuid' : e.getMessage();
            errors.add(e.getStatusCode() + ' [' + message + '] ' + e.getFields());
        }
        return r.isSuccess() + ' id=' + r.getId() + ' ' + errors;
    }

    static String say(List<Database.SaveResult> rs) {
        List<String> out = new List<String>();
        for (Database.SaveResult r : rs) out.add(say(r));
        return rs.size() + ' ' + out;
    }

    static String counts(Integer statements, Integer rows) {
        return 'statements=' + (Limits.getDmlStatements() - statements) + ' rows=' + (Limits.getDmlRows() - rows) + ' immediate=' + Limits.getPublishImmediateDML();
    }

    static String delivered() {
        Test.getEventBus().deliver();
        return 'delivered ' + Evt_Log.seen;
    }

    static String attempt(Object event, AccessLevel level, Boolean isList) {
        try {
            if (isList) return say(EventBus.publishWithAccessLevel((List<SObject>) event, level));
            return say(EventBus.publishWithAccessLevel((SObject) event, level));
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    @IsTest
    static void arguments() {
        List<String> out = new List<String>();
        AccessLevel none = null;
        out.add('1 one user ' + attempt(new Sb_Event__e(Note__c = 'a'), AccessLevel.USER_MODE, false));
        out.add('2 list system ' + attempt(new List<Sb_Event__e>{ new Sb_Event__e(Note__c = 'b'), new Sb_Event__e(Note__c = 'c') }, AccessLevel.SYSTEM_MODE, true));
        out.add('3 empty ' + attempt(new List<Sb_Event__e>(), AccessLevel.USER_MODE, true));
        out.add('4 null level one ' + attempt(new Sb_Event__e(Note__c = 'n'), none, false));
        out.add('5 null level empty ' + attempt(new List<Sb_Event__e>(), none, true));
        out.add('6 null event ' + attempt(null, AccessLevel.USER_MODE, false));
        out.add('7 null list ' + attempt(null, AccessLevel.USER_MODE, true));
        out.add('8 both null ' + attempt(null, none, false));
        out.add('9 ' + counts(0, 0));
        out.add('10 ' + delivered());
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void userModeWithoutCreate() {
        User u = limited('sbpa1');
        List<String> out = new List<String>();
        System.runAs(u) {
            Integer statements = Limits.getDmlStatements();
            Integer rows = Limits.getDmlRows();
            out.add('1 one ' + attempt(new Sb_Event__e(Note__c = 'a'), AccessLevel.USER_MODE, false));
            out.add('2 list ' + attempt(new List<Sb_Event__e>{ new Sb_Event__e(Note__c = 'b'), new Sb_Event__e(Note__c = 'c') }, AccessLevel.USER_MODE, true));
            out.add('3 empty ' + attempt(new List<Sb_Event__e>(), AccessLevel.USER_MODE, true));
            out.add('4 immediate ' + attempt(new Sb_Imm__e(Note__c = 'i'), AccessLevel.USER_MODE, false));
            out.add('5 ' + counts(statements, rows));
            out.add('6 ' + delivered());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void systemModeWithoutCreate() {
        User u = limited('sbpa2');
        List<String> out = new List<String>();
        System.runAs(u) {
            Integer statements = Limits.getDmlStatements();
            Integer rows = Limits.getDmlRows();
            out.add('1 one ' + attempt(new Sb_Event__e(Note__c = 'a'), AccessLevel.SYSTEM_MODE, false));
            out.add('2 list ' + attempt(new List<Sb_Event__e>{ new Sb_Event__e(Note__c = 'b'), new Sb_Event__e(Note__c = 'c') }, AccessLevel.SYSTEM_MODE, true));
            out.add('3 ' + counts(statements, rows));
            out.add('4 ' + delivered());
        }
        Assert.fail(String.join(out, ' | '));
    }
}
