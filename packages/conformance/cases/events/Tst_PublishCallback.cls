// EventBus.publishWithAccessLevel with a callback: what it answers, when the callback runs, what it is handed and who runs it.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_PublishCallback {
    static List<String> log = new List<String>();
    static List<String> uuids = new List<String>();

    class Both implements EventBus.EventPublishFailureCallback, EventBus.EventPublishSuccessCallback {
        String tag;
        Integer calls = 0;
        Both(String tag) {
            this.tag = tag;
        }
        public void onSuccess(EventBus.SuccessResult result) {
            calls++;
            log.add('success ' + tag + ' call=' + calls + ' events=' + places(result.getEventUuids()) + ' seen=' + Evt_Log.seen.size());
        }
        public void onFailure(EventBus.FailureResult result) {
            calls++;
            log.add('failure ' + tag + ' call=' + calls + ' events=' + places(result.getEventUuids()));
        }
    }

    class FailureOnly implements EventBus.EventPublishFailureCallback {
        public void onFailure(EventBus.FailureResult result) {
            log.add('failure only ' + result.getEventUuids().size());
        }
    }

    class Context implements EventBus.EventPublishSuccessCallback {
        public void onSuccess(EventBus.SuccessResult result) {
            log.add('user=' + UserInfo.getName() + ' type=' + UserInfo.getUserType() + ' trigger=' + Trigger.isExecuting + ' statements=' + Limits.getDmlStatements() + ' queries=' + Limits.getQueries() + ' queueable=' + System.isQueueable() + ' future=' + System.isFuture() + ' batch=' + System.isBatch());
            insert new Sb_Trig__c(Code__c = 'cb');
        }
    }

    class Throwing implements EventBus.EventPublishSuccessCallback {
        public void onSuccess(EventBus.SuccessResult result) {
            log.add('throwing');
            throw new NullPointerException();
        }
    }

    /** Each uuid as the position of the published event that holds it, so the recording has no random value. */
    static List<String> places(List<String> got) {
        List<String> out = new List<String>();
        for (String g : got) out.add(uuids.contains(g) ? String.valueOf(uuids.indexOf(g)) : 'unknown');
        return out;
    }

    static Sb_Event__e event(String note) {
        String uuid = '0000000' + uuids.size() + '-0000-4000-8000-000000000000';
        uuids.add(uuid);
        return (Sb_Event__e) JSON.deserialize('{"Note__c":"' + note + '","EventUuid":"' + uuid + '"}', Sb_Event__e.class);
    }

    static String flush() {
        String out = String.valueOf(log);
        log.clear();
        return out;
    }

    static String attempt(Object events, Object callback, AccessLevel level, Boolean isList) {
        try {
            if (isList) {
                List<Database.SaveResult> rs = EventBus.publishWithAccessLevel((List<SObject>) events, callback, level);
                List<String> out = new List<String>();
                for (Database.SaveResult r : rs) out.add(r.isSuccess() + ' ' + r.getId() + ' ' + r.getErrors()[0].getStatusCode());
                return rs.size() + ' ' + out;
            }
            Database.SaveResult r = EventBus.publishWithAccessLevel((SObject) events, callback, level);
            return r.isSuccess() + ' ' + r.getId() + ' ' + r.getErrors()[0].getStatusCode();
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    @IsTest
    static void whenItRuns() {
        List<String> out = new List<String>();
        out.add('1 one ' + attempt(event('a'), new Both('one'), AccessLevel.SYSTEM_MODE, false));
        out.add('2 list ' + attempt(new List<SObject>{ event('b'), event('c') }, new Both('list'), AccessLevel.USER_MODE, true));
        out.add('3 before ' + flush() + ' dml=' + Limits.getDmlStatements() + ' rows=' + Limits.getDmlRows());
        Test.getEventBus().deliver();
        out.add('4 after ' + flush() + ' triggers=' + Evt_Log.seen.size() + ' dml=' + Limits.getDmlStatements());
        Test.getEventBus().deliver();
        out.add('5 again ' + flush());
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void oneCallbackForSeveralCalls() {
        List<String> out = new List<String>();
        Both shared = new Both('shared');
        attempt(event('a'), shared, AccessLevel.SYSTEM_MODE, false);
        attempt(event('b'), new Both('other'), AccessLevel.SYSTEM_MODE, false);
        attempt(event('c'), shared, AccessLevel.SYSTEM_MODE, false);
        shared.tag = 'renamed';
        Test.getEventBus().deliver();
        out.add('1 ' + flush() + ' held calls=' + shared.calls);
        attempt(event('d'), shared, AccessLevel.SYSTEM_MODE, false);
        Test.getEventBus().deliver();
        out.add('2 ' + flush() + ' held calls=' + shared.calls);
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void atStopTest() {
        List<String> out = new List<String>();
        Test.startTest();
        attempt(event('a'), new Both('stop'), AccessLevel.SYSTEM_MODE, false);
        out.add('1 ' + flush());
        Test.stopTest();
        out.add('2 ' + flush() + ' triggers=' + Evt_Log.seen.size());
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void context() {
        List<String> out = new List<String>();
        insert new Sb_Trig__c(Code__c = 'before');
        attempt(event('a'), new Context(), AccessLevel.SYSTEM_MODE, false);
        Test.getEventBus().deliver();
        out.add('1 ' + flush());
        out.add('2 rows=' + [SELECT COUNT() FROM Sb_Trig__c WHERE Code__c = 'cb'] + ' statements=' + Limits.getDmlStatements() + ' me=' + [SELECT COUNT() FROM Sb_Trig__c WHERE Code__c = 'cb' AND CreatedById = :UserInfo.getUserId()]);
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void publishImmediately() {
        List<String> out = new List<String>();
        out.add('1 ' + attempt(new Sb_Imm__e(Note__c = 'i'), new Both('imm'), AccessLevel.SYSTEM_MODE, false));
        out.add('2 before ' + flush() + ' dml=' + Limits.getDmlStatements() + ' immediate=' + Limits.getPublishImmediateDML());
        Test.getEventBus().deliver();
        out.add('3 after ' + flush());
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void failureOnly() {
        List<String> out = new List<String>();
        out.add(attempt(event('a'), new FailureOnly(), AccessLevel.SYSTEM_MODE, false));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullCallback() {
        List<String> out = new List<String>();
        out.add(attempt(event('a'), null, AccessLevel.SYSTEM_MODE, false));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullCallbackList() {
        List<String> out = new List<String>();
        out.add(attempt(new List<SObject>{ event('a') }, null, AccessLevel.SYSTEM_MODE, true));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullCallbackEmptyList() {
        List<String> out = new List<String>();
        out.add(attempt(new List<SObject>(), null, AccessLevel.SYSTEM_MODE, true));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void notACallback() {
        List<String> out = new List<String>();
        out.add(attempt(event('a'), 'text', AccessLevel.SYSTEM_MODE, false));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void emptyListWithCallback() {
        List<String> out = new List<String>();
        out.add(attempt(new List<Sb_Event__e>(), new Both('empty'), AccessLevel.USER_MODE, true));
        out.add('dml=' + Limits.getDmlStatements());
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullListWithCallback() {
        List<String> out = new List<String>();
        out.add(attempt(null, new Both('n'), AccessLevel.SYSTEM_MODE, true));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullEventWithCallback() {
        List<String> out = new List<String>();
        out.add(attempt(null, new Both('n'), AccessLevel.SYSTEM_MODE, false));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullLevelWithCallback() {
        List<String> out = new List<String>();
        out.add(attempt(event('a'), new Both('n'), null, false));
        Test.getEventBus().deliver();
        Assert.fail(String.join(out, ' | ') + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void emptyListNotACallback() {
        String answer = attempt(new List<SObject>(), 'text', AccessLevel.SYSTEM_MODE, true);
        Test.getEventBus().deliver();
        Assert.fail(answer + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullLevelNullCallback() {
        String answer = attempt(event('a'), null, null, false);
        Test.getEventBus().deliver();
        Assert.fail(answer + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void nullEventNotACallback() {
        String answer = attempt(null, null, null, false);
        Test.getEventBus().deliver();
        Assert.fail(answer + ' | then ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    @IsTest
    static void refusedInUserMode() {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Limited', Alias = 'sbpc1', Email = 'sbpc1@example.com', Username = 'sbpc1.pc@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
        }
        List<String> out = new List<String>();
        System.runAs(u) {
            try {
                Database.SaveResult r = EventBus.publishWithAccessLevel(event('a'), new Both('refused'), AccessLevel.USER_MODE);
                out.add('1 ' + r.isSuccess());
            } catch (Exception e) {
                out.add('1 ' + e.getTypeName() + ': ' + e.getMessage());
            }
            Test.getEventBus().deliver();
            out.add('2 ' + flush());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void aThrowingCallback() {
        attempt(event('a'), new Throwing(), AccessLevel.SYSTEM_MODE, false);
        attempt(event('b'), new Both('after'), AccessLevel.SYSTEM_MODE, false);
        Test.getEventBus().deliver();
        Assert.fail('1 ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }

    class Writing implements EventBus.EventPublishSuccessCallback {
        Boolean thenThrow;
        Writing(Boolean thenThrow) {
            this.thenThrow = thenThrow;
        }
        public void onSuccess(EventBus.SuccessResult result) {
            try {
                insert new Sb_Trig__c(Code__c = 'cb');
                log.add('inserted ' + [SELECT COUNT() FROM Sb_Trig__c WHERE Code__c = 'cb'] + ' statements=' + Limits.getDmlStatements() + ' queries=' + Limits.getQueries());
            } catch (Exception e) {
                log.add(e.getTypeName() + ': ' + e.getMessage());
            }
            if (thenThrow) throw new NullPointerException();
        }
    }

    class Republishing implements EventBus.EventPublishSuccessCallback {
        Integer runs = 0;
        public void onSuccess(EventBus.SuccessResult result) {
            runs++;
            log.add('run ' + runs + ' events=' + places(result.getEventUuids()));
            if (runs < 3) EventBus.publishWithAccessLevel(event('again'), this, AccessLevel.SYSTEM_MODE);
        }
    }

    class Keeping implements EventBus.EventPublishSuccessCallback {
        List<String> got;
        public void onSuccess(EventBus.SuccessResult result) {
            got = result.getEventUuids();
        }
    }

    @IsTest
    static void callbackDml() {
        List<String> out = new List<String>();
        attempt(event('a'), new Writing(false), AccessLevel.SYSTEM_MODE, false);
        Test.getEventBus().deliver();
        out.add('1 ' + flush() + ' rows=' + [SELECT COUNT() FROM Sb_Trig__c WHERE Code__c = 'cb']);
        attempt(event('b'), new Writing(true), AccessLevel.SYSTEM_MODE, false);
        Test.getEventBus().deliver();
        out.add('2 ' + flush() + ' rows=' + [SELECT COUNT() FROM Sb_Trig__c WHERE Code__c = 'cb'] + ' statements=' + Limits.getDmlStatements() + ' queries=' + Limits.getQueries());
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void publishingFromTheCallback() {
        List<String> out = new List<String>();
        attempt(event('a'), new Republishing(), AccessLevel.SYSTEM_MODE, false);
        for (Integer i = 1; i < 5; i++) {
            Test.getEventBus().deliver();
            out.add(i + ' ' + flush() + ' triggers=' + Evt_Log.seen);
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void uuidsTheOrgMade() {
        Sb_Event__e first = new Sb_Event__e(Note__c = 'a');
        Sb_Event__e second = new Sb_Event__e(Note__c = 'b');
        Keeping keeping = new Keeping();
        Database.SaveResult r = EventBus.publishWithAccessLevel(first, new Keeping(), AccessLevel.SYSTEM_MODE);
        List<Database.SaveResult> rs = EventBus.publishWithAccessLevel(new List<SObject>{ second }, keeping, AccessLevel.SYSTEM_MODE);
        List<String> out = new List<String>();
        out.add('1 held ' + (first.EventUuid != null) + ' ' + (second.EventUuid != null));
        Test.getEventBus().deliver();
        out.add('2 handed ' + keeping.got.size() + ' is message ' + (keeping.got[0] == rs[0].getErrors()[0].getMessage()) + ' is held ' + (keeping.got[0] == second.EventUuid) + ' one message is uuid ' + (r.getErrors()[0].getMessage().length()));
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void twoTypesInOneCall() {
        attempt(new List<SObject>{ event('a'), new Sb_Imm__e(Note__c = 'i'), event('b') }, new Both('mixed'), AccessLevel.SYSTEM_MODE, true);
        Test.getEventBus().deliver();
        Assert.fail('1 ' + flush() + ' dml=' + Limits.getDmlStatements() + ' immediate=' + Limits.getPublishImmediateDML());
    }

    @IsTest
    static void rolledBackWithCallback() {
        Savepoint sp = Database.setSavepoint();
        attempt(event('a'), new Both('rolled'), AccessLevel.SYSTEM_MODE, false);
        Database.rollback(sp);
        Test.getEventBus().deliver();
        Assert.fail('1 ' + flush() + ' triggers=' + Evt_Log.seen.size());
    }
}
