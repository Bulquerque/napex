// A query cursor fetched by another user, from a class of another sharing, and after its maker lost access to rows, fields or the object, as Minimum Access users with Sb_Sharing (Sb_Private__c private) and Sb_ObjOnly (Account readable with Type only; no Contact).
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_CursorAccess {
    static User mk(String alias, String permissionSet) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Cu' + alias, Alias = alias, Email = alias + '@example.com', Username = alias + '.cu@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(admin()) {
            insert u;
            insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = :permissionSet].Id);
        }
        return u;
    }

    static User admin() {
        return new User(Id = UserInfo.getUserId());
    }

    static final String EVERY = 'SELECT Name FROM Sb_Private__c ORDER BY Name';

    static List<AccessLevel> levels() {
        return new List<AccessLevel>{ AccessLevel.USER_MODE, AccessLevel.SYSTEM_MODE, null };
    }

    static Database.Cursor cursor(String q, AccessLevel level) {
        return level == null ? Database.getCursor(q) : Database.getCursorWithBinds(q, new Map<String, Object>(), level);
    }

    static Database.PaginationCursor paged(String q, AccessLevel level) {
        return level == null ? Database.getPaginationCursor(q) : Database.getPaginationCursorWithBinds(q, new Map<String, Object>(), level);
    }

    static String shown(List<SObject> rows) {
        List<String> out = new List<String>();
        for (SObject row : rows) {
            Map<String, Object> fields = row.getPopulatedFieldsAsMap().clone();
            fields.remove('Id');
            List<String> values = new List<String>();
            for (String name : fields.keySet()) values.add(name + '=' + fields.get(name));
            values.sort();
            out.add(String.join(values, '/'));
        }
        return '[' + String.join(out, ',') + ']';
    }

    static String fetched(Database.Cursor cur) {
        try {
            return 'records ' + cur.getNumRecords() + ' ' + shown(cur.fetch(0, cur.getNumRecords()));
        } catch (Exception e) {
            return e.getTypeName() + ' ' + e.getMessage();
        }
    }

    static String pageOf(Database.PaginationCursor pc, Integer size) {
        try {
            Database.CursorFetchResult result = pc.fetchPage(0, size);
            return 'records ' + pc.getNumRecords() + ' ' + shown(result.getRecords()) + ' next ' + result.getNextIndex() + ' deleted ' + result.getNumDeletedRecords();
        } catch (Exception e) {
            return e.getTypeName() + ' ' + e.getMessage();
        }
    }

    public with sharing class With {
        public Database.Cursor make(AccessLevel level) {
            return level == null ? Database.getCursor(EVERY) : Database.getCursorWithBinds(EVERY, new Map<String, Object>(), level);
        }
        public String fetch(Database.Cursor cur) {
            try {
                return shown(cur.fetch(0, cur.getNumRecords()));
            } catch (Exception e) {
                return e.getTypeName() + ' ' + e.getMessage();
            }
        }
        public Integer seen(AccessLevel level) {
            return level == null ? Database.query(EVERY).size() : Database.query(EVERY, level).size();
        }
    }

    public without sharing class Without {
        public Database.Cursor make(AccessLevel level) {
            return level == null ? Database.getCursor(EVERY) : Database.getCursorWithBinds(EVERY, new Map<String, Object>(), level);
        }
        public String fetch(Database.Cursor cur) {
            try {
                return shown(cur.fetch(0, cur.getNumRecords()));
            } catch (Exception e) {
                return e.getTypeName() + ' ' + e.getMessage();
            }
        }
        public Integer seen(AccessLevel level) {
            return level == null ? Database.query(EVERY).size() : Database.query(EVERY, level).size();
        }
    }

    static List<Sb_Private__c> ownedBy(User u, String prefix) {
        List<Sb_Private__c> rows = new List<Sb_Private__c>();
        for (Integer i = 0; i < 3; i++) rows.add(new Sb_Private__c(Name = prefix + i));
        System.runAs(u) {
            insert rows;
        }
        return rows;
    }

    @IsTest
    static void madeByAnotherUser() {
        User u = mk('cushr', 'Sb_Sharing');
        insert new Sb_Private__c(Name = 'admin row');
        ownedBy(u, 'own');
        List<String> out = new List<String>();
        for (AccessLevel level : levels()) {
            Database.Cursor cur = cursor(EVERY, level);
            Database.PaginationCursor pc = paged(EVERY, level);
            System.runAs(u) {
                out.add('admin to user ' + level + ' ' + fetched(cur) + ' | page ' + pageOf(pc, 4));
            }
        }
        for (AccessLevel level : levels()) {
            Database.Cursor cur;
            System.runAs(u) {
                cur = cursor(EVERY, level);
            }
            out.add('user to admin ' + level + ' ' + fetched(cur));
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void madeByAnotherClass() {
        User u = mk('cushr', 'Sb_Sharing');
        insert new Sb_Private__c(Name = 'admin row');
        ownedBy(u, 'own');
        List<String> out = new List<String>();
        System.runAs(u) {
            for (AccessLevel level : levels()) {
                out.add('soql ' + level + ' with ' + new With().seen(level) + ' without ' + new Without().seen(level));
                out.add('without to with ' + level + ' ' + new With().fetch(new Without().make(level)));
                out.add('with to without ' + level + ' ' + new Without().fetch(new With().make(level)));
                out.add('with to with ' + level + ' ' + new With().fetch(new With().make(level)));
                out.add('without to without ' + level + ' ' + new Without().fetch(new Without().make(level)));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void rowsLost() {
        User u = mk('cushr', 'Sb_Sharing');
        List<Sb_Private__c> rows = ownedBy(u, 'own');
        List<String> out = new List<String>();
        List<Database.Cursor> plain = new List<Database.Cursor>();
        List<Database.PaginationCursor> pages = new List<Database.PaginationCursor>();
        System.runAs(u) {
            for (AccessLevel level : levels()) {
                plain.add(cursor(EVERY, level));
                pages.add(paged(EVERY, level));
                out.add('before ' + level + ' ' + pageOf(pages[pages.size() - 1], 3));
            }
        }
        System.runAs(admin()) {
            rows[1].OwnerId = UserInfo.getUserId();
            update rows[1];
        }
        System.runAs(u) {
            for (Integer i = 0; i < 3; i++) {
                out.add('lost ' + levels()[i] + ' ' + fetched(plain[i]) + ' | page ' + pageOf(pages[i], 2));
                out.add('lost with ' + levels()[i] + ' ' + new With().fetch(plain[i]));
                out.add('lost without ' + levels()[i] + ' ' + new Without().fetch(plain[i]));
                out.add('lost soql ' + levels()[i] + ' with ' + new With().seen(levels()[i]));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void fieldsAndObjectOfAnotherUser() {
        User u = mk('cuobj', 'Sb_ObjOnly');
        Account a = new Account(Name = 'Cu row', Type = 'Prospect', Industry = 'Banking');
        insert a;
        insert new Contact(LastName = 'Cu contact', AccountId = a.Id);
        List<String> queries = new List<String>{
            'SELECT Name, Industry FROM Account',
            'SELECT Name FROM Account WHERE Industry = \'Banking\'',
            'SELECT LastName FROM Contact'
        };
        List<String> out = new List<String>();
        for (String q : queries) {
            for (AccessLevel level : levels()) {
                Database.Cursor cur = cursor(q, level);
                Database.PaginationCursor pc = paged(q, level);
                System.runAs(u) {
                    out.add(q + ' ' + level + ' ' + fetched(cur) + ' | page ' + pageOf(pc, 1));
                }
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void fieldsAndObjectLost() {
        User u = mk('cuobj', 'Sb_ObjOnly');
        insert new Account(Name = 'Cu row', Type = 'Prospect');
        String q = 'SELECT Name, Type FROM Account';
        List<String> out = new List<String>();
        List<Database.Cursor> plain = new List<Database.Cursor>();
        System.runAs(u) {
            for (AccessLevel level : levels()) {
                plain.add(cursor(q, level));
                out.add('before ' + level + ' ' + fetched(plain[plain.size() - 1]));
            }
        }
        System.runAs(admin()) {
            delete [SELECT Id FROM PermissionSetAssignment WHERE AssigneeId = :u.Id AND PermissionSet.Name = 'Sb_ObjOnly'];
        }
        System.runAs(u) {
            for (Integer i = 0; i < 3; i++) out.add('lost ' + levels()[i] + ' ' + fetched(plain[i]));
            try {
                out.add('lost soql ' + Database.query(q, AccessLevel.USER_MODE).size());
            } catch (Exception e) {
                out.add('lost soql ' + e.getTypeName() + ' ' + e.getMessage().contains('sObject type \'Account\' is not supported'));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }

    static String tried(Database.Cursor cur, Integer start, Integer size) {
        Integer queries = Limits.getQueries();
        String outcome;
        try {
            outcome = shown(cur.fetch(start, size));
        } catch (Exception e) {
            outcome = e.getTypeName() + ' ' + e.getMessage();
        }
        return start + ',' + size + ' ' + outcome + ' queries ' + (Limits.getQueries() - queries) + ' fetches ' + Limits.getFetchCallsOnApexCursor();
    }

    @IsTest
    static void refusedFetches() {
        User u = mk('cushr', 'Sb_Sharing');
        insert new Sb_Private__c(Name = 'admin row');
        Database.Cursor cur = Database.getCursor(EVERY);
        Database.PaginationCursor pc = Database.getPaginationCursor(EVERY);
        List<String> out = new List<String>();
        System.runAs(u) {
            try {
                out.add('number ' + cur.getNumRecords() + ' ' + pc.getNumRecords());
            } catch (Exception e) {
                out.add('number ' + e.getTypeName() + ' ' + e.getMessage());
            }
            out.add(tried(cur, 0, 1));
            out.add(tried(cur, 0, 5));
            out.add(tried(cur, -1, 1));
            out.add(tried(cur, 0, -1));
            out.add(tried(cur, 0, 0));
        }
        out.add('again ' + tried(cur, 0, 1));
        System.runAs(admin()) {
            out.add('same user in runAs ' + tried(cur, 0, 1));
        }
        Assert.fail(String.join(out, ' | '));
    }
}
