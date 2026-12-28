// An upsert in user mode, above all of a List<SObject>: what is refused first (object, field or permission), the DmlException's rows, and the results of a partial one.
// The users: Minimum Access (never inserted), and one with Sb_ObjOnly (Account read only, Sb_Parent__c without some fields). Each call is its own test method.
@IsTest
private class Tst_UpsertMixedUserMode {
    static User minimum() {
        return new User(Alias = 'newUser', Email = 'newuser@testorg.com', EmailEncodingKey = 'UTF-8', LastName = 'Testing', LanguageLocaleKey = 'en_US', LocaleSidKey = 'en_US', Profile = new Profile(Name = 'Minimum Access - Salesforce'), TimeZoneSidKey = 'America/Los_Angeles', Username = 'btcmixeduser@testorg.com');
    }

    static User objOnly() {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Mixed', Alias = 'mixd', Email = 'mixd@example.com', Username = 'mixd.upsert@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_ObjOnly'].Id);
        }
        return u;
    }

    static Case oldCase(String subject) {
        Case c = new Case(Subject = subject, Status = 'New', Origin = 'Web');
        insert c;
        return c;
    }

    static Case newCase() { return new Case(Subject = 'two', Status = 'New', Origin = 'Web'); }

    static String clean(String s) { return s == null ? 'null' : s.replaceAll('(001|500|a[0-9A-Za-z]{2})[A-Za-z0-9]{12,15}', '<id>'); }

    static String idMark(Id id, List<SObject> rows) {
        if (id == null) return 'null';
        for (Integer i = 0; i < rows.size(); i++) if (rows[i].Id == id) return 'row' + i;
        return 'other';
    }

    static String thrown(Exception e, List<SObject> rows) {
        String out = e.getTypeName() + ' "' + clean(e.getMessage()) + '"';
        if (e instanceof DmlException) {
            out += ' numDml ' + e.getNumDml();
            for (Integer i = 0; i < e.getNumDml(); i++) {
                out += ' [index ' + e.getDmlIndex(i) + ' ' + e.getDmlStatusCode(i) + ' "' + clean(e.getDmlMessage(i)) + '" fields ' + e.getDmlFieldNames(i) + ' id ' + idMark(e.getDmlId(i), rows) + ']';
            }
        }
        for (Integer i = 0; i < rows.size(); i++) if (rows[i].hasErrors()) out += ' row' + i + ' has ' + rows[i].getErrors().size() + ' errors';
        return out;
    }

    static String results(List<Database.UpsertResult> all, List<SObject> rows) {
        String out = 'results ' + all.size();
        for (Database.UpsertResult r : all) {
            out += ' [' + r.isSuccess() + ' created ' + r.isCreated() + ' id ' + idMark(r.getId(), rows);
            for (Database.Error e : r.getErrors()) out += ' ' + e.getStatusCode() + ' "' + clean(e.getMessage()) + '" ' + e.getFields();
            out += ']';
        }
        return out;
    }

    static void run(User u, List<SObject> rows, SObjectField field, Boolean allOrNone) {
        String out;
        System.runAs(u) {
            try {
                out = results(field == null ? Database.upsert(rows, allOrNone, AccessLevel.USER_MODE) : Database.upsert(rows, field, allOrNone, AccessLevel.USER_MODE), rows);
            } catch (Exception e) { out = thrown(e, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void caseOldNewAll() {
        Case e = oldCase('one');
        run(minimum(), new List<SObject>{ e, newCase() }, null, true);
    }

    @IsTest
    static void caseNewOldAll() {
        Case e = oldCase('one');
        run(minimum(), new List<SObject>{ newCase(), e }, null, true);
    }

    @IsTest
    static void caseOldNewPartial() {
        Case e = oldCase('one');
        run(minimum(), new List<SObject>{ e, newCase() }, null, false);
    }

    @IsTest
    static void caseNewOldPartial() {
        Case e = oldCase('one');
        run(minimum(), new List<SObject>{ newCase(), e }, null, false);
    }

    @IsTest
    static void caseInterleavedAll() {
        Case e = oldCase('one');
        Case f = oldCase('three');
        run(minimum(), new List<SObject>{ newCase(), e, newCase(), f }, null, true);
    }

    @IsTest
    static void caseOldOnlyAll() {
        Case e = oldCase('one');
        Case f = oldCase('three');
        run(minimum(), new List<SObject>{ e, f }, null, true);
    }

    @IsTest
    static void caseNewOnlyAll() {
        run(minimum(), new List<SObject>{ newCase(), newCase() }, null, true);
    }

    @IsTest
    static void caseOldOnlyPartial() {
        Case e = oldCase('one');
        Case f = oldCase('three');
        run(minimum(), new List<SObject>{ e, f }, null, false);
    }

    @IsTest
    static void caseNewOnlyPartial() {
        run(minimum(), new List<SObject>{ newCase(), newCase() }, null, false);
    }

    @IsTest
    static void caseTypedOldNewAll() {
        Case e = oldCase('one');
        run(minimum(), new List<Case>{ e, newCase() }, null, true);
    }

    @IsTest
    static void caseIdFieldAll() {
        Case e = oldCase('one');
        run(minimum(), new List<SObject>{ e, newCase() }, Case.Id, true);
    }

    @IsTest
    static void caseAndAccount() {
        Account a = new Account(Name = 'one');
        insert a;
        run(minimum(), new List<SObject>{ newCase(), a }, null, true);
    }

    @IsTest
    static void caseNoFlagOldNew() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e, newCase() };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void extMatchNewAll() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(minimum(), new List<SObject>{ new Sb_Parent__c(Name = 'm', Ext__c = 'k1'), new Sb_Parent__c(Name = 'n', Ext__c = 'k2') }, Sb_Parent__c.Ext__c, true);
    }

    @IsTest
    static void extNewMatchAll() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(minimum(), new List<SObject>{ new Sb_Parent__c(Name = 'n', Ext__c = 'k2'), new Sb_Parent__c(Name = 'm', Ext__c = 'k1') }, Sb_Parent__c.Ext__c, true);
    }

    @IsTest
    static void extMatchNewPartial() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(minimum(), new List<SObject>{ new Sb_Parent__c(Name = 'm', Ext__c = 'k1'), new Sb_Parent__c(Name = 'n', Ext__c = 'k2') }, Sb_Parent__c.Ext__c, false);
    }

    @IsTest
    static void extNewMatchPartial() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(minimum(), new List<SObject>{ new Sb_Parent__c(Name = 'n', Ext__c = 'k2'), new Sb_Parent__c(Name = 'm', Ext__c = 'k1') }, Sb_Parent__c.Ext__c, false);
    }

    @IsTest
    static void extMatchOnlyAll() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(minimum(), new List<SObject>{ new Sb_Parent__c(Name = 'm', Ext__c = 'k1') }, Sb_Parent__c.Ext__c, true);
    }

    @IsTest
    static void extNewOnlyAll() {
        run(minimum(), new List<SObject>{ new Sb_Parent__c(Name = 'n', Ext__c = 'k2') }, Sb_Parent__c.Ext__c, true);
    }

    @IsTest
    static void readOnlyOldNewAll() {
        Account a = new Account(Name = 'one');
        insert a;
        run(objOnly(), new List<SObject>{ a, new Account(Name = 'two') }, null, true);
    }

    @IsTest
    static void readOnlyNewOldAll() {
        Account a = new Account(Name = 'one');
        insert a;
        run(objOnly(), new List<SObject>{ new Account(Name = 'two'), a }, null, true);
    }

    @IsTest
    static void readOnlyOldNewPartial() {
        Account a = new Account(Name = 'one');
        insert a;
        run(objOnly(), new List<SObject>{ a, new Account(Name = 'two') }, null, false);
    }

    @IsTest
    static void readOnlyOldOnlyAll() {
        Account a = new Account(Name = 'one');
        insert a;
        run(objOnly(), new List<SObject>{ a }, null, true);
    }

    @IsTest
    static void readOnlyNewOnlyAll() {
        run(objOnly(), new List<SObject>{ new Account(Name = 'two') }, null, true);
    }

    @IsTest
    static void fieldOldNewAll() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        insert held;
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Score__c = 1) }, null, true);
    }

    @IsTest
    static void fieldOldNewPartial() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        insert held;
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Score__c = 1) }, null, false);
    }

    @IsTest
    static void fieldOldRefusedAll() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        insert held;
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Tier__c = 'n'), new Sb_Parent__c(Id = held.Id, Score__c = 1) }, null, true);
    }

    @IsTest
    static void fieldBothRefusedAll() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        insert held;
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Id = held.Id, Score__c = 1), new Sb_Parent__c(Score__c = 2) }, null, true);
    }

    @IsTest
    static void fieldNoneRefusedAll() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        insert held;
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Tier__c = 'n') }, null, true);
    }

    @IsTest
    static void mixedDeniedAndAllowedAll() {
        Account a = new Account(Name = 'one');
        insert a;
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Tier__c = 'n'), a }, null, true);
    }

    @IsTest
    static void heldAsSObjectList() {
        Case e = oldCase('one');
        List<SObject> rows = new List<Case>{ e, newCase() };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void caseListCastFromSObjectList() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e, newCase() };
        List<Case> cases = (List<Case>) rows;
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(cases, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void statementSObjectList() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e, newCase() };
        String out;
        System.runAs(minimum()) {
            try { upsert as user rows; out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void singleSObjectOld() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out;
        System.runAs(minimum()) {
            try { SObject one = rows[0]; out = String.valueOf(Database.upsert(one, true, AccessLevel.USER_MODE).isSuccess()); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void singleSObjectNew() {
        List<SObject> rows = new List<SObject>{ newCase() };
        String out;
        System.runAs(minimum()) {
            try { SObject one = rows[0]; out = String.valueOf(Database.upsert(one, true, AccessLevel.USER_MODE).isSuccess()); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void insertSObjectList() {
        List<SObject> rows = new List<SObject>{ newCase() };
        String out;
        System.runAs(minimum()) {
            try { Database.insert(rows, true, AccessLevel.USER_MODE); out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void updateSObjectList() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out;
        System.runAs(minimum()) {
            try { Database.update(rows, true, AccessLevel.USER_MODE); out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void deleteSObjectList() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out;
        System.runAs(minimum()) {
            try { Database.delete(rows, true, AccessLevel.USER_MODE); out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void emptySObjectList() {
        List<SObject> rows = new List<SObject>();
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void bareNewRecord() {
        List<SObject> rows = new List<SObject>{ new Case() };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void idOnlyRecord() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ new Case(Id = e.Id) };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void bareNewThenFields() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ new Case(), new Case(Id = e.Id, Subject = 's') };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void bareRecordsPartial() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ new Case(Id = e.Id), new Case() };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void nullFields() {
        List<SObject> rows = new List<SObject>{ new Case(Subject = null) };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void manyFieldsOneOrder() {
        List<SObject> rows = new List<SObject>{ new Case(Subject = 's', Description = 'd', Priority = 'High', Status = 'New', Reason = null, Origin = 'Web', Type = 'Mechanical') };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void manyFieldsOtherOrder() {
        List<SObject> rows = new List<SObject>{ new Case(Type = 'Mechanical', Origin = 'Web', Status = 'New', Priority = 'High', Description = 'd', Subject = 's') };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void manyCustomFields() {
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(State__c = 's', Score__c = 1, Name = 'n', Level__c = 1, Active__c = true, Opened__c = Date.today()) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void manyCustomFieldsTyped() {
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(State__c = 's', Score__c = 1, Name = 'n', Level__c = 1, Active__c = true, Opened__c = Date.today()) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyOldOnlyPartial() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ a };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyNewOnlyPartial() {
        List<SObject> rows = new List<SObject>{ new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyTypedAll() {
        Account a = new Account(Name = 'one');
        insert a;
        List<Account> rows = new List<Account>{ a, new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyIdOnlyAll() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ new Account(Id = a.Id) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void typedOldNewPartial() {
        Case e = oldCase('one');
        List<Case> rows = new List<Case>{ e, newCase() };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void typedOldOnlyUpdatePartial() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out;
        System.runAs(minimum()) {
            try { List<Database.SaveResult> r = Database.update(rows, false, AccessLevel.USER_MODE); out = 'id ' + idMark(r[0].getId(), rows) + ' ' + r[0].getErrors()[0].getStatusCode(); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void typedFieldRefusedSecond() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        insert held;
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Tier__c = 'n'), new Sb_Parent__c(Id = held.Id, Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void insertFieldRefusedSecond() {
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Tier__c = 'n'), new Sb_Parent__c(Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { String text = ''; for (Database.SaveResult r : Database.insert(rows, true, AccessLevel.USER_MODE)) text += ' [' + r.isSuccess() + ' id ' + idMark(r.getId(), rows) + (r.isSuccess() ? '' : ' ' + r.getErrors()[0].getStatusCode() + ' ' + r.getErrors()[0].getFields()) + ']'; out = text; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void insertSObjectFieldRefusedSecond() {
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(Tier__c = 'n'), new Sb_Parent__c(Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { String text = ''; for (Database.SaveResult r : Database.insert(rows, true, AccessLevel.USER_MODE)) text += ' [' + r.isSuccess() + ' id ' + idMark(r.getId(), rows) + (r.isSuccess() ? '' : ' ' + r.getErrors()[0].getStatusCode() + ' ' + r.getErrors()[0].getFields()) + ']'; out = text; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void insertStatementFieldRefusedSecond() {
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Tier__c = 'n'), new Sb_Parent__c(Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { insert as user rows; out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void updateFieldRefusedSecond() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        Sb_Parent__c other = new Sb_Parent__c(Name = 'other');
        insert new List<Sb_Parent__c>{ held, other };
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Id = other.Id, Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { String text = ''; for (Database.SaveResult r : Database.update(rows, true, AccessLevel.USER_MODE)) text += ' [' + r.isSuccess() + ' id ' + idMark(r.getId(), rows) + (r.isSuccess() ? '' : ' ' + r.getErrors()[0].getStatusCode() + ' ' + r.getErrors()[0].getFields()) + ']'; out = text; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void updateFieldRefusedPartial() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        Sb_Parent__c other = new Sb_Parent__c(Name = 'other');
        insert new List<Sb_Parent__c>{ held, other };
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Id = other.Id, Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { String text = ''; for (Database.SaveResult r : Database.update(rows, false, AccessLevel.USER_MODE)) text += ' [' + r.isSuccess() + ' id ' + idMark(r.getId(), rows) + (r.isSuccess() ? '' : ' ' + r.getErrors()[0].getStatusCode() + ' ' + r.getErrors()[0].getFields()) + ']'; out = text; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void upsertTypedFieldRefusedPartial() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        Sb_Parent__c other = new Sb_Parent__c(Name = 'other');
        insert new List<Sb_Parent__c>{ held, other };
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Id = other.Id, Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void upsertFieldRefusedPartial() {
        Sb_Parent__c held = new Sb_Parent__c(Name = 'held');
        Sb_Parent__c other = new Sb_Parent__c(Name = 'other');
        insert new List<Sb_Parent__c>{ held, other };
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(Id = held.Id, Tier__c = 'n'), new Sb_Parent__c(Id = other.Id, Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void deletePartialId() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out;
        System.runAs(minimum()) {
            try { String text = ''; for (Database.DeleteResult r : Database.delete(rows, false, AccessLevel.USER_MODE)) text += ' [' + r.isSuccess() + ' id ' + idMark(r.getId(), rows) + ' ' + r.getErrors()[0].getStatusCode() + ']'; out = text; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyNewOldPartial() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ new Account(Name = 'two'), a };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyTypedOldNewPartial() {
        Account a = new Account(Name = 'one');
        insert a;
        List<Account> rows = new List<Account>{ a, new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyDeletePartial() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ a };
        String out;
        System.runAs(objOnly()) {
            try { String text = ''; for (Database.DeleteResult r : Database.delete(rows, false, AccessLevel.USER_MODE)) text += ' [' + r.isSuccess() + ' id ' + idMark(r.getId(), rows) + ' ' + r.getErrors()[0].getStatusCode() + ']'; out = text; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void nullFieldWithAccess() {
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(Name = 'n', Score__c = null) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void nullFieldWithAccessTyped() {
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Name = 'n', Score__c = null) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void defaultFieldValue() {
        List<SObject> rows = new List<SObject>{ new Case(IsEscalated = false) };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void fromDynamicQuery() {
        Case e = oldCase('one');
        List<SObject> rows = Database.query('SELECT Id, Subject FROM Case');
        rows[0].put('Subject', 'changed');
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void fromStaticQuery() {
        Case e = oldCase('one');
        List<SObject> rows = [SELECT Id, Subject FROM Case];
        rows[0].put('Subject', 'changed');
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void fromMapValues() {
        Case e = oldCase('one');
        Map<Id, SObject> byId = new Map<Id, SObject>();
        byId.put(e.Id, e);
        List<SObject> rows = byId.values();
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void fromTypedMapValues() {
        Case e = oldCase('one');
        List<SObject> rows = new Map<Id, Case>(new List<Case>{ e }).values();
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void fromClone() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e }.clone();
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void fromAddAll() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>();
        rows.addAll(new List<Case>{ e });
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlySingleNew() {
        List<SObject> rows = new List<SObject>{ new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { Account one = (Account) rows[0]; out = String.valueOf(Database.upsert(one, true, AccessLevel.USER_MODE).isSuccess()); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlySingleOld() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ a };
        String out;
        System.runAs(objOnly()) {
            try { Account one = (Account) rows[0]; out = String.valueOf(Database.upsert(one, true, AccessLevel.USER_MODE).isSuccess()); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyStatementSingleNew() {
        List<SObject> rows = new List<SObject>{ new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { Account one = (Account) rows[0]; upsert as user one; out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyStatementSingleOld() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ a };
        String out;
        System.runAs(objOnly()) {
            try { Account one = (Account) rows[0]; upsert as user one; out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyTypedStatement() {
        Account a = new Account(Name = 'one');
        insert a;
        List<Account> rows = new List<Account>{ a, new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { upsert as user rows; out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyTypedBareThenFields() {
        Account a = new Account(Name = 'one');
        insert a;
        List<Account> rows = new List<Account>{ new Account(Id = a.Id), new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void typedDefaultValue() {
        List<Sb_Parent__c> rows = new List<Sb_Parent__c>{ new Sb_Parent__c(Name = 'n', Active__c = false) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyIdFieldToken() {
        Account a = new Account(Name = 'one');
        insert a;
        List<Account> rows = new List<Account>{ a, new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, Account.Id, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyIdFieldTokenSObjectList() {
        Account a = new Account(Name = 'one');
        insert a;
        List<SObject> rows = new List<SObject>{ a, new Account(Name = 'two') };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, Account.Id, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void readOnlyStatementKeyed() {
        Account a = new Account(Name = 'one');
        insert a;
        List<Account> rows = new List<Account>{ a };
        String out;
        System.runAs(objOnly()) {
            try { upsert as user rows Id; out = 'ok'; } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void extFieldRefusedSecond() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(Ext__c = 'k2', Tier__c = 'n'), new Sb_Parent__c(Ext__c = 'k1', Score__c = 1) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, Sb_Parent__c.Ext__c, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void threeOfFourFields() {
        List<SObject> rows = new List<SObject>{ new Case(IsEscalated = true, Subject = 's', ContactId = null, Type = 'Mechanical') };
        String out;
        System.runAs(minimum()) {
            try { out = results(Database.upsert(rows, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void manyFieldsPartial() {
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(State__c = 's', Score__c = 1, Name = 'n', Level__c = 1, Active__c = true, Opened__c = Date.today()) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, false, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void idFieldTokenManyFields() {
        List<SObject> rows = new List<SObject>{ new Sb_Parent__c(State__c = 's', Score__c = 1, Name = 'n', Level__c = 1, Active__c = true, Opened__c = Date.today()) };
        String out;
        System.runAs(objOnly()) {
            try { out = results(Database.upsert(rows, Sb_Parent__c.Id, true, AccessLevel.USER_MODE), rows); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void singleFieldToken() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out = 'none';
        System.runAs(minimum()) {
            try { Case one = (Case) rows[0]; Database.upsert(one, Case.Id, true, AccessLevel.USER_MODE); } catch (Exception x) { out = 'caught ' + thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void twoArgFieldToken() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out = 'none';
        System.runAs(minimum()) {
            try { Database.upsert(rows, Case.Id, AccessLevel.USER_MODE); } catch (Exception x) { out = 'caught ' + thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void statementFieldToken() {
        Case e = oldCase('one');
        List<SObject> rows = new List<SObject>{ e };
        String out = 'none';
        System.runAs(minimum()) {
            try { Case one = (Case) rows[0]; upsert as user one Id; } catch (Exception x) { out = 'caught ' + thrown(x, rows); }
        }
        Assert.fail(out);
    }

    static List<Case> queriedCases() {
        oldCase('one');
        oldCase('three');
        return [SELECT Id, Subject FROM Case ORDER BY Subject];
    }

    static Case changed(Case c) {
        c.Subject = 'changed';
        return c;
    }

    @IsTest
    static void queriedChangedFirst() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ changed(q[0]), newCase() }, null, true);
    }

    @IsTest
    static void queriedChangedSecond() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ newCase(), changed(q[0]) }, null, true);
    }

    @IsTest
    static void queriedKeptFirst() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ q[0], newCase() }, null, true);
    }

    @IsTest
    static void queriedKeptSecond() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ newCase(), q[0] }, null, true);
    }

    @IsTest
    static void queriedChangedAlone() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ changed(q[0]) }, null, true);
    }

    @IsTest
    static void queriedKeptAlone() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ q[0] }, null, true);
    }

    @IsTest
    static void queriedKeptThenChanged() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ q[0], changed(q[1]) }, null, true);
    }

    @IsTest
    static void queriedChangedThenKept() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ changed(q[0]), q[1] }, null, true);
    }

    @IsTest
    static void queriedKeptBoth() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ q[0], q[1] }, null, true);
    }

    @IsTest
    static void extHiddenMatchNewPartial() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Name = 'm', Ext__c = 'k1'), new Sb_Parent__c(Name = 'n', Ext__c = 'k2') }, Sb_Parent__c.Ext__c, false);
    }

    @IsTest
    static void extHiddenNewMatchPartial() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Name = 'n', Ext__c = 'k2'), new Sb_Parent__c(Name = 'm', Ext__c = 'k1') }, Sb_Parent__c.Ext__c, false);
    }

    @IsTest
    static void extHiddenTypedMatchNewPartial() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(objOnly(), new List<Sb_Parent__c>{ new Sb_Parent__c(Name = 'm', Ext__c = 'k1'), new Sb_Parent__c(Name = 'n', Ext__c = 'k2') }, Sb_Parent__c.Ext__c, false);
    }

    @IsTest
    static void extHiddenNewOnlyPartial() {
        insert new Sb_Parent__c(Name = 'held', Ext__c = 'k1');
        run(objOnly(), new List<SObject>{ new Sb_Parent__c(Name = 'n', Ext__c = 'k2') }, Sb_Parent__c.Ext__c, false);
    }

    @IsTest
    static void queriedAfterBareNew() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ new Case(), q[0] }, null, true);
    }

    @IsTest
    static void queriedAfterIdOnly() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ new Case(Id = q[1].Id), q[0] }, null, true);
    }

    @IsTest
    static void queriedChangedFirstPartial() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ changed(q[0]), newCase() }, null, false);
    }

    @IsTest
    static void queriedChangedSecondPartial() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ newCase(), changed(q[0]) }, null, false);
    }

    @IsTest
    static void queriedKeptAlonePartial() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ q[0] }, null, false);
    }

    @IsTest
    static void queriedSingleSObject() {
        List<Case> q = queriedCases();
        SObject one = q[0];
        List<SObject> rows = new List<SObject>{ one };
        String out;
        System.runAs(minimum()) {
            try { out = String.valueOf(Database.upsert(one, true, AccessLevel.USER_MODE).isSuccess()); } catch (Exception x) { out = thrown(x, rows); }
        }
        Assert.fail(out);
    }

    @IsTest
    static void queriedIdOnlyAlone() {
        oldCase('one');
        List<Case> q = [SELECT Id FROM Case];
        run(minimum(), new List<SObject>{ q[0] }, null, true);
    }

    @IsTest
    static void queriedIdOnlyAfterBareNew() {
        oldCase('one');
        List<Case> q = [SELECT Id FROM Case];
        run(minimum(), new List<SObject>{ new Case(), q[0] }, null, true);
    }

    @IsTest
    static void queriedIdOnlyAfterNew() {
        oldCase('one');
        List<Case> q = [SELECT Id FROM Case];
        run(minimum(), new List<SObject>{ newCase(), q[0] }, null, true);
    }

    @IsTest
    static void queriedManyAfterBareNew() {
        oldCase('one');
        List<Case> q = [SELECT Id, Status, AccountId, IsEscalated, Subject, Origin, CaseNumber FROM Case];
        run(minimum(), new List<SObject>{ new Case(), q[0] }, null, true);
    }

    @IsTest
    static void queriedAfterTwoBareNew() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ new Case(), new Case(), q[0] }, null, true);
    }

    @IsTest
    static void queriedAfterBareNewPartial() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ new Case(), q[0] }, null, false);
    }

    @IsTest
    static void queriedFirstOfAnotherObjectPartial() {
        List<Case> q = queriedCases();
        run(minimum(), new List<SObject>{ q[0], new Account(Name = 'two') }, null, false);
    }

    @IsTest
    static void queriedNullsAfterBareNew() {
        oldCase('one');
        List<Case> q = [SELECT Id, Type, Reason, Description FROM Case];
        run(minimum(), new List<SObject>{ new Case(), q[0] }, null, true);
    }

    @IsTest
    static void queriedClearedAfterBareNew() {
        List<Case> q = queriedCases();
        q[0].Subject = null;
        run(minimum(), new List<SObject>{ new Case(), q[0] }, null, true);
    }
}
