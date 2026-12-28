// Database.getCursor and getPaginationCursor with USER_MODE, SYSTEM_MODE and a null AccessLevel, as a Minimum Access user with Sb_ObjOnly (Account readable with Type only; no Contact) or Sb_Sharing (Sb_Private__c private).
// A refusal after other queries carries an earlier query's text above its reason, so objectAndFields keeps the last line.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_CursorLevel {
    static User mk(String permissionSet) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Cursorlevel', Alias = 'culvl', Email = 'culvl@example.com', Username = 'culvl.cl@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = :permissionSet].Id);
        }
        return u;
    }

    static List<AccessLevel> levels() {
        return new List<AccessLevel>{ AccessLevel.USER_MODE, AccessLevel.SYSTEM_MODE, null };
    }

    static String named(AccessLevel level) {
        return level == null ? 'none' : level == AccessLevel.USER_MODE ? 'user' : 'system';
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
        out.sort();
        return '[' + String.join(out, ',') + ']';
    }

    static String lastLine(Exception e) {
        List<String> lines = e.getMessage().split('\n');
        return lines[lines.size() - 1];
    }

    static String cursorOf(String q, AccessLevel level) {
        Database.Cursor cur;
        try {
            cur = Database.getCursor(q, level);
        } catch (Exception e) {
            return 'made ' + e.getTypeName() + ' ' + lastLine(e);
        }
        try {
            return 'records ' + cur.getNumRecords() + ' ' + shown(cur.fetch(0, cur.getNumRecords()));
        } catch (Exception e) {
            return 'fetched ' + e.getTypeName() + ' ' + e.getMessage();
        }
    }

    static String pageOf(String q, AccessLevel level) {
        Database.PaginationCursor pc;
        try {
            pc = Database.getPaginationCursor(q, level);
        } catch (Exception e) {
            return 'made ' + e.getTypeName() + ' ' + lastLine(e);
        }
        try {
            return 'records ' + pc.getNumRecords() + ' ' + shown(pc.fetchPage(0, pc.getNumRecords()).getRecords());
        } catch (Exception e) {
            return 'fetched ' + e.getTypeName() + ' ' + e.getMessage();
        }
    }

    public with sharing class With {
        public String run(String q, AccessLevel level) {
            try {
                Database.Cursor cur = Database.getCursor(q, level);
                Database.PaginationCursor pc = Database.getPaginationCursor(q, level);
                return 'soql ' + Database.query(q, level).size() + ' cursor ' + shown(cur.fetch(0, cur.getNumRecords())) + ' page ' + shown(pc.fetchPage(0, pc.getNumRecords()).getRecords());
            } catch (Exception e) {
                return e.getTypeName() + ' ' + e.getMessage();
            }
        }
    }

    public without sharing class Without {
        public String run(String q, AccessLevel level) {
            try {
                Database.Cursor cur = Database.getCursor(q, level);
                Database.PaginationCursor pc = Database.getPaginationCursor(q, level);
                return 'soql ' + Database.query(q, level).size() + ' cursor ' + shown(cur.fetch(0, cur.getNumRecords())) + ' page ' + shown(pc.fetchPage(0, pc.getNumRecords()).getRecords());
            } catch (Exception e) {
                return e.getTypeName() + ' ' + e.getMessage();
            }
        }
    }

    @IsTest
    static void objectAndFields() {
        User u = mk('Sb_ObjOnly');
        Account a = new Account(Name = 'Cl row', Type = 'Prospect', Industry = 'Banking');
        insert a;
        insert new Contact(LastName = 'Cl contact', AccountId = a.Id);
        List<String> out = new List<String>();
        System.runAs(u) {
            for (String q : new List<String>{ 'SELECT Name, Type FROM Account', 'SELECT Name, Industry FROM Account', 'SELECT LastName FROM Contact' }) {
                for (AccessLevel level : levels()) {
                    out.add(q + ' ' + named(level) + ' ' + cursorOf(q, level) + ' page ' + pageOf(q, level));
                }
            }
        }
        out.add('queries ' + Limits.getQueries());
        Assert.fail(String.join(out, ' | '));
    }

    static String refusal(Integer way, String q) {
        try {
            if (way == 0) Database.getCursor(q, AccessLevel.USER_MODE);
            if (way == 1) Database.getCursorWithBinds(q, new Map<String, Object>(), AccessLevel.USER_MODE);
            if (way == 2) Database.query(q, AccessLevel.USER_MODE);
            return 'made';
        } catch (Exception e) {
            return e.getMessage();
        }
    }

    @IsTest
    static void refused() {
        User u = mk('Sb_ObjOnly');
        List<String> out = new List<String>();
        System.runAs(u) {
            for (Integer way = 0; way < 3; way++) out.add(way + ' first ' + refusal(way, 'SELECT LastName FROM Contact'));
            List<Account> rows = [SELECT Id FROM Account LIMIT 1];
            for (Integer way = 0; way < 3; way++) out.add(way + ' after ' + refusal(way, 'SELECT Name, Rating FROM Account'));
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void sharedRows() {
        User u = mk('Sb_Sharing');
        insert new Sb_Private__c(Name = 'admin row');
        List<String> out = new List<String>();
        System.runAs(u) {
            insert new Sb_Private__c(Name = 'own row');
            for (AccessLevel level : levels()) {
                out.add('with ' + named(level) + ' ' + new With().run('SELECT Name FROM Sb_Private__c', level));
                out.add('without ' + named(level) + ' ' + new Without().run('SELECT Name FROM Sb_Private__c', level));
            }
        }
        Assert.fail(String.join(out, ' | '));
    }
}
