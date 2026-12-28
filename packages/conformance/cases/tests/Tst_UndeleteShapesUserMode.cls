// Undelete in user mode by a user who may not read Case, for each way the records reach the call: what the list is typed as, a queried record, a single record and Ids. Observations are reported through Assert.fail.
@IsTest
private class Tst_UndeleteShapesUserMode {
    static List<Case> deleted() {
        List<Case> rows = new List<Case>{ new Case(Subject = 'Sbsh one', Status = 'New', Origin = 'Web'), new Case(Subject = 'Sbsh two', Status = 'New', Origin = 'Web') };
        insert rows;
        delete rows;
        return rows;
    }

    static List<Case> queried(List<Case> rows) {
        return [SELECT Id FROM Case WHERE Id IN :rows ORDER BY Subject ALL ROWS];
    }

    static String brief(Exception e, Id first) {
        String out = e.getTypeName() + ' ' + e.getMessage().replaceAll('(500|001)[a-zA-Z0-9]{12,15}', '<id>');
        if (e instanceof DmlException) {
            DmlException d = (DmlException) e;
            out += ' {' + d.getNumDml() + ' ' + d.getDmlIndex(0) + ' ' + d.getDmlType(0) + ' ' + d.getDmlStatusCode(0) + ' id ' + (d.getDmlId(0) == null ? 'null' : String.valueOf(d.getDmlId(0) == first)) + ' ' + d.getDmlFieldNames(0) + (d.getNumDml() > 1 ? ' then ' + d.getDmlIndex(1) + ' ' + d.getDmlStatusCode(1) + (d.getDmlId(1) == null ? ' null' : ' id') : '') + '}';
        }
        return out;
    }

    static String say(Database.UndeleteResult r, Id wanted) {
        String out = (r.getId() == null ? 'null' : String.valueOf(r.getId() == wanted)) + ' ';
        return out + (r.isSuccess() ? 'ok' : r.getErrors()[0].getStatusCode() + ' ' + r.getErrors()[0].getMessage() + ' ' + r.getErrors()[0].getFields());
    }

    static String many(Object input, Boolean allOrNone, Id first) {
        try {
            List<Database.UndeleteResult> results = input instanceof List<Id>
                ? Database.undelete((List<Id>) input, allOrNone, AccessLevel.USER_MODE)
                : Database.undelete((List<SObject>) input, allOrNone, AccessLevel.USER_MODE);
            List<String> out = new List<String>();
            for (Database.UndeleteResult r : results) out.add(say(r, first));
            return String.join(out, ', ');
        } catch (Exception e) { return brief(e, first); }
    }

    static void report(List<String> out) {
        Assert.fail(String.join(out, ' | ') + ' | live ' + [SELECT COUNT() FROM Case]);
    }

    static void lists(Boolean allOrNone) {
        User u = Tst_SvUndeleteReader.reader();
        List<Case> rows = deleted();
        List<Case> found = queried(rows);
        Id first = rows[0].Id;
        List<SObject> generic = new List<SObject>{ rows[0], rows[1] };
        List<SObject> typedHeld = new List<Case>{ rows[0], rows[1] };
        List<SObject> foundHeld = queried(rows);
        List<SObject> copied = new List<SObject>();
        copied.addAll((List<SObject>) found);
        List<SObject> idOnly = new List<SObject>{ new Case(Id = first) };
        List<String> out = new List<String>();
        System.runAs(u) {
            out.add('1 generic ' + many(generic, allOrNone, first));
            out.add('2 typed ' + many(new List<Case>{ rows[0], rows[1] }, allOrNone, first));
            out.add('3 typed held as generic ' + many(typedHeld, allOrNone, first));
            out.add('4 query ' + many(found, allOrNone, first));
            out.add('5 query held as generic ' + many(foundHeld, allOrNone, first));
            out.add('6 generic copy of query ' + many(copied, allOrNone, first));
            out.add('7 generic id only ' + many(idOnly, allOrNone, first));
            out.add('8 ids ' + many(new List<Id>{ first, rows[1].Id }, allOrNone, first));
        }
        report(out);
    }

    static void singles(Boolean allOrNone) {
        User u = Tst_SvUndeleteReader.reader();
        List<Case> rows = deleted();
        Case found = queried(rows)[0];
        Id first = rows[0].Id;
        SObject generic = rows[0];
        List<String> out = new List<String>();
        System.runAs(u) {
            try { out.add('1 typed ' + say(Database.undelete(rows[0], allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('1 typed ' + brief(e, first)); }
            try { out.add('2 generic ' + say(Database.undelete(generic, allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('2 generic ' + brief(e, first)); }
            try { out.add('3 query ' + say(Database.undelete(found, allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('3 query ' + brief(e, first)); }
            try { out.add('4 id only ' + say(Database.undelete(new Case(Id = first), allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('4 id only ' + brief(e, first)); }
            try { out.add('5 id ' + say(Database.undelete(first, allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('5 id ' + brief(e, first)); }
        }
        report(out);
    }

    @IsTest static void listsAllOrNone() { lists(true); }
    @IsTest static void listsPartial() { lists(false); }
    @IsTest static void singlesAllOrNone() { singles(true); }
    @IsTest static void singlesPartial() { singles(false); }

    @IsTest
    static void statements() {
        User u = Tst_SvUndeleteReader.reader();
        List<Case> rows = deleted();
        List<Case> found = queried(rows);
        Id first = rows[0].Id;
        List<SObject> generic = new List<SObject>{ rows[0], rows[1] };
        SObject one = rows[0];
        List<String> out = new List<String>();
        System.runAs(u) {
            try { undelete as user generic; out.add('1 generic list ok'); } catch (Exception e) { out.add('1 generic list ' + brief(e, first)); }
            try { undelete as user rows; out.add('2 typed list ok'); } catch (Exception e) { out.add('2 typed list ' + brief(e, first)); }
            try { undelete as user found; out.add('3 query list ok'); } catch (Exception e) { out.add('3 query list ' + brief(e, first)); }
            try { undelete as user rows[0]; out.add('4 typed ok'); } catch (Exception e) { out.add('4 typed ' + brief(e, first)); }
            try { undelete as user one; out.add('5 generic ok'); } catch (Exception e) { out.add('5 generic ' + brief(e, first)); }
            try { undelete as user found[0]; out.add('6 query ok'); } catch (Exception e) { out.add('6 query ' + brief(e, first)); }
            try { undelete as user new List<SObject>{ new Case(Id = first) }; out.add('7 generic id only ok'); } catch (Exception e) { out.add('7 generic id only ' + brief(e, first)); }
        }
        report(out);
    }

    @IsTest
    static void readableNotUndeletable() {
        User u = Tst_SvUndeleteReader.reader();
        List<Account> rows = new List<Account>{ new Account(Name = 'Sbsh acc one'), new Account(Name = 'Sbsh acc two') };
        insert rows;
        delete rows;
        Id first = rows[0].Id;
        List<SObject> generic = new List<SObject>{ rows[0], rows[1] };
        List<Id> ids = new List<Id>{ first, rows[1].Id };
        List<String> out = new List<String>();
        System.runAs(u) {
            for (Boolean allOrNone : new List<Boolean>{ true, false }) {
                out.add('1 generic ' + many(generic, allOrNone, first));
                out.add('2 typed ' + many(rows, allOrNone, first));
                out.add('3 ids ' + many(ids, allOrNone, first));
                try { out.add('4 record ' + say(Database.undelete(rows[0], allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('4 record ' + brief(e, first)); }
                try { out.add('5 id ' + say(Database.undelete(first, allOrNone, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('5 id ' + brief(e, first)); }
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void listsFromElsewhere() {
        User u = Tst_SvUndeleteReader.reader();
        List<Case> rows = deleted();
        Id first = rows[0].Id;
        String soql = 'SELECT Id FROM Case WHERE Id IN :rows ORDER BY Subject ALL ROWS';
        List<SObject> dynamicRows = Database.query(soql);
        List<SObject> inlineRows = [SELECT Id FROM Case WHERE Id IN :rows ORDER BY Subject ALL ROWS];
        List<Case> dynamicTyped = Database.query(soql);
        List<SObject> mapped = new Map<Id, SObject>(dynamicRows).values();
        List<SObject> mappedTyped = new Map<Id, Case>(rows).values();
        List<SObject> cloned = new List<SObject>{ rows[0], rows[1] }.clone();
        List<List<SObject>> found = new List<List<SObject>>{ new List<Case>{ rows[0], rows[1] } };
        List<String> out = new List<String>();
        System.runAs(u) {
            out.add('1 dynamic ' + many(dynamicRows, true, first));
            out.add('2 inline ' + many(inlineRows, true, first));
            out.add('3 dynamic typed ' + many(dynamicTyped, true, first));
            out.add('4 map values ' + many(mapped, true, first));
            out.add('5 typed map values ' + many(mappedTyped, true, first));
            out.add('6 clone ' + many(cloned, true, first));
            out.add('7 nested typed ' + many(found[0], true, first));
            try { out.add('8 dynamic record ' + say(Database.undelete(dynamicRows[0], true, AccessLevel.USER_MODE), first)); } catch (Exception e) { out.add('8 dynamic record ' + brief(e, first)); }
        }
        report(out);
    }
}
