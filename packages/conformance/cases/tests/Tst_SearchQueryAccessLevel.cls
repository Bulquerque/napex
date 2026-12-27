// Search.query with an AccessLevel, as a Minimum Access user: with Sb_ObjOnly (Account readable with Type only; no Contact) and with Sb_Sharing (Sb_Private__c, private; no View All).
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_SearchQueryAccessLevel {
    static User mk(String alias, String permissionSet) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Sq' + alias, Alias = alias, Email = alias + '@example.com', Username = alias + '.sq@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = :permissionSet].Id);
        }
        return u;
    }

    static String shown(List<List<SObject>> r) {
        List<String> out = new List<String>();
        for (List<SObject> l : r) {
            List<String> rows = new List<String>();
            for (SObject s : l) rows.add(JSON.serialize(s).replaceAll('"attributes":\\{[^}]*\\},?', '').replaceAll('"Id":"[^"]*",?', ''));
            out.add(l.size() + ':' + String.join(rows, ','));
        }
        return String.join(out, ' ; ');
    }

    static void tried(List<String> out, String label, String q, AccessLevel level) {
        try {
            out.add(label + ' ' + shown(Search.query(q, level)));
        } catch (Exception e) {
            out.add(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    static void plain(List<String> out, String label, String q) {
        try {
            out.add(label + ' ' + shown(Search.query(q)));
        } catch (Exception e) {
            out.add(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    static String find(String returning) {
        return 'FIND \'xx\' IN ALL FIELDS RETURNING ' + returning;
    }

    static List<Id> seed() {
        Account a = new Account(Name = 'Sq row', Type = 'Prospect', Industry = 'Banking');
        insert a;
        Contact c = new Contact(LastName = 'Sq contact', AccountId = a.Id);
        insert c;
        List<Id> ids = new List<Id>{ a.Id, c.Id };
        Test.setFixedSearchResults(ids);
        return ids;
    }

    @IsTest
    static void userMode() {
        seed();
        User u = mk('sqobj', 'Sb_ObjOnly');
        List<String> out = new List<String>();
        System.runAs(u) {
            AccessLevel l = AccessLevel.USER_MODE;
            tried(out, '1 readable', find('Account(Name, Type)'), l);
            tried(out, '2 no object', find('Account(Name), Contact(LastName)'), l);
            tried(out, '3 no field', find('Account(Name, Industry)'), l);
            tried(out, '4 no field in where', find('Account(Name WHERE Industry = \'Banking\')'), l);
            tried(out, '5 no field in order', find('Account(Name ORDER BY Industry)'), l);
            tried(out, '6 with user', find('Account(Name) WITH USER_MODE'), l);
            tried(out, '7 with system', find('Account(Name, Industry), Contact(LastName) WITH SYSTEM_MODE'), l);
            tried(out, '8 enforced', find('Account(Name, Type) WITH SECURITY_ENFORCED'), l);
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void systemMode() {
        seed();
        User u = mk('sqobj', 'Sb_ObjOnly');
        List<String> out = new List<String>();
        System.runAs(u) {
            AccessLevel l = AccessLevel.SYSTEM_MODE;
            tried(out, '1 everything', find('Account(Name, Industry), Contact(LastName)'), l);
            tried(out, '2 where and order', find('Account(Name WHERE Industry = \'Banking\' ORDER BY Industry LIMIT 5)'), l);
            tried(out, '3 with user', find('Account(Name, Industry) WITH USER_MODE'), l);
            tried(out, '4 with user no object', find('Contact(LastName) WITH USER_MODE'), l);
            tried(out, '5 with system', find('Account(Name, Industry) WITH SYSTEM_MODE'), l);
            tried(out, '6 enforced', find('Account(Name, Industry) WITH SECURITY_ENFORCED'), l);
            plain(out, '7 none enforced', find('Account(Name, Type) WITH SECURITY_ENFORCED'));
            plain(out, '8 none with system', find('Account(Name, Industry) WITH SYSTEM_MODE'));
            plain(out, '9 none', find('Account(Name, Industry)'));
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void nullsAndTexts() {
        seed();
        List<String> out = new List<String>();
        String q = find('Account(Name)');
        String nothing = null;
        tried(out, '1 null level', q, null);
        tried(out, '2 null text', nothing, AccessLevel.USER_MODE);
        tried(out, '3 null both', nothing, null);
        plain(out, '4 null text', nothing);
        plain(out, '5 empty text', '');
        tried(out, '6 empty text', '', AccessLevel.SYSTEM_MODE);
        plain(out, '7 blank text', '   ');
        plain(out, '8 empty term', 'FIND \'\' RETURNING Account(Name)');
        plain(out, '9 short term', 'FIND \'a\' RETURNING Account(Name)');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void boundValues() {
        seed();
        List<String> out = new List<String>();
        String term = 'xx';
        try { out.add('1 term ' + shown(Search.query('FIND :term IN ALL FIELDS RETURNING Account(Name)', AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add('1 term ' + e.getTypeName() + ' ' + e.getMessage()); }
        term = '';
        try { out.add('2 empty ' + shown(Search.query('FIND :term RETURNING Account(Name)', AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add('2 empty ' + e.getTypeName() + ' ' + e.getMessage()); }
        term = 'a';
        try { out.add('3 short ' + shown(Search.query('FIND :term RETURNING Account(Name)', AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add('3 short ' + e.getTypeName() + ' ' + e.getMessage()); }
        term = null;
        try { out.add('4 null ' + shown(Search.query('FIND :term RETURNING Account(Name)', AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add('4 null ' + e.getTypeName() + ' ' + e.getMessage()); }
        List<String> names = new List<String>{ 'Sq row' };
        Integer most = 1;
        try { out.add('5 where ' + shown(Search.query(find('Account(Name WHERE Name IN :names AND CreatedDate >= 2000-01-01T00:00:00Z ORDER BY CreatedDate DESC LIMIT :most)'), AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add('5 where ' + e.getTypeName() + ' ' + e.getMessage()); }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void integerTerm() {
        List<String> out = new List<String>();
        Integer twelve = 12;
        try { out.add('1 integer ' + shown(Search.query('FIND :twelve RETURNING Account(Name)', AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add('1 integer ' + e.getTypeName() + ' ' + e.getMessage()); }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void orderOfRefusals() {
        seed();
        User u = mk('sqobj', 'Sb_ObjOnly');
        List<String> out = new List<String>();
        System.runAs(u) {
            AccessLevel l = AccessLevel.USER_MODE;
            tried(out, '1 upper case object', find('Account(Name), CONTACT(LastName)'), l);
            tried(out, '2 hidden field enforced', find('Account(Industry) WITH SECURITY_ENFORCED'), l);
            tried(out, '3 hidden field with user', find('Account(Industry) WITH USER_MODE'), l);
            tried(out, '4 no object with user', find('Contact(LastName) WITH USER_MODE'), l);
            tried(out, '5 hidden field then object', find('Account(Industry), Contact(LastName)'), l);
            tried(out, '6 object then hidden field', find('Contact(LastName), Account(Industry)'), l);
            tried(out, '7 lower case field', find('Account(industry)'), l);
            Test.setFixedSearchResults(new List<Id>());
            tried(out, '8 nothing found hidden field', find('Account(Industry)'), l);
            plain(out, '9 nothing found hidden field no level', find('Account(Industry)'));
            tried(out, '10 nothing found no object', find('Contact(LastName)'), l);
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void limitsUsed() {
        seed();
        List<String> out = new List<String>();
        for (AccessLevel level : new List<AccessLevel>{ AccessLevel.USER_MODE, AccessLevel.SYSTEM_MODE }) {
            Integer q = Limits.getQueries();
            Integer r = Limits.getQueryRows();
            Integer s = Limits.getSoslQueries();
            Search.query(find('Account(Name), Contact(LastName)'), level);
            out.add('queries ' + (Limits.getQueries() - q) + ' rows ' + (Limits.getQueryRows() - r) + ' sosl ' + (Limits.getSoslQueries() - s));
        }
        Assert.fail(String.join(out, ' | '));
    }

    public with sharing class With {
        public List<String> run(Id first, Id second) {
            List<String> out = new List<String>();
            String q = find('Sb_Private__c(Name ORDER BY Name)');
            out.add('with user ' + shown(Search.query(q, AccessLevel.USER_MODE)));
            out.add('with system ' + shown(Search.query(q, AccessLevel.SYSTEM_MODE)));
            out.add('with none ' + shown(Search.query(q)));
            out.add('with inline ' + shown([FIND 'xx' RETURNING Sb_Private__c(Name ORDER BY Name)]));
            out.add('with soql system ' + Database.query('SELECT Name FROM Sb_Private__c WHERE Id IN (:first, :second)', AccessLevel.SYSTEM_MODE).size());
            return out;
        }
    }

    public without sharing class Without {
        public List<String> run(Id first, Id second) {
            List<String> out = new List<String>();
            String q = find('Sb_Private__c(Name ORDER BY Name)');
            out.add('without user ' + shown(Search.query(q, AccessLevel.USER_MODE)));
            out.add('without system ' + shown(Search.query(q, AccessLevel.SYSTEM_MODE)));
            out.add('without none ' + shown(Search.query(q)));
            out.add('without inline ' + shown([FIND 'xx' RETURNING Sb_Private__c(Name ORDER BY Name)]));
            out.add('without soql system ' + Database.query('SELECT Name FROM Sb_Private__c WHERE Id IN (:first, :second)', AccessLevel.SYSTEM_MODE).size());
            return out;
        }
    }

    public class NoKeyword {
        public List<String> run(Id first, Id second) {
            List<String> out = new List<String>();
            String q = find('Sb_Private__c(Name ORDER BY Name)');
            out.add('none user ' + shown(Search.query(q, AccessLevel.USER_MODE)));
            out.add('none system ' + shown(Search.query(q, AccessLevel.SYSTEM_MODE)));
            out.add('none none ' + shown(Search.query(q)));
            out.add('none inline ' + shown([FIND 'xx' RETURNING Sb_Private__c(Name ORDER BY Name)]));
            out.add('none soql system ' + Database.query('SELECT Name FROM Sb_Private__c WHERE Id IN (:first, :second)', AccessLevel.SYSTEM_MODE).size());
            return out;
        }
    }

    @IsTest
    static void recordSharing() {
        Sb_Private__c admin = new Sb_Private__c(Name = 'admin row');
        insert admin;
        User u = mk('sqshr', 'Sb_Sharing');
        List<String> out = new List<String>();
        System.runAs(u) {
            Sb_Private__c own = new Sb_Private__c(Name = 'own row');
            insert own;
            Test.setFixedSearchResults(new List<Id>{ admin.Id, own.Id });
            out.addAll(new With().run(admin.Id, own.Id));
            out.addAll(new Without().run(admin.Id, own.Id));
            out.addAll(new NoKeyword().run(admin.Id, own.Id));
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void notSearchable() {
        List<String> out = new List<String>();
        out.add('searchable ' + Sb_Private__c.SObjectType.getDescribe().isSearchable() + ' ' + Sb_Parent__c.SObjectType.getDescribe().isSearchable());
        plain(out, '1 plain', find('Sb_Parent__c(Name)'));
        tried(out, '2 system', find('Sb_Parent__c(Name)'), AccessLevel.SYSTEM_MODE);
        tried(out, '3 second clause', find('Account(Name), Sb_Parent__c(Name)'), AccessLevel.USER_MODE);
        out.add('sosl ' + Limits.getSoslQueries());
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void refusedCustomObject() {
        seed();
        User u = mk('sqobj', 'Sb_ObjOnly');
        List<String> out = new List<String>();
        System.runAs(u) {
            AccessLevel l = AccessLevel.USER_MODE;
            tried(out, '1 as declared', find('Sb_Private__c(Name)'), l);
            tried(out, '2 lower case', find('sb_private__c(Name)'), l);
            tried(out, '3 upper case', find('SB_PRIVATE__C(Name)'), l);
            tried(out, '4 with user', find('Sb_Private__c(Name) WITH USER_MODE'), l);
            plain(out, '5 none', find('sb_private__c(Name)'));
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void boundOverallLimit() {
        seed();
        List<String> out = new List<String>();
        String q = 'FIND \'xx\' RETURNING Account(Name), Contact(LastName) LIMIT :most';
        Integer most = 1;
        for (Integer value : new List<Integer>{ 1, 2, 500, 0, -1, -2, null }) {
            most = value;
            Integer used = Limits.getSoslQueries();
            try { out.add(value + ' ' + shown(Search.query(q, AccessLevel.SYSTEM_MODE))); } catch (Exception e) { out.add(value + ' ' + e.getTypeName() + ' ' + e.getMessage()); }
            out.add('sosl ' + (Limits.getSoslQueries() - used));
        }
        most = 1;
        try { out.add('no level ' + shown(Search.query(q))); } catch (Exception e) { out.add('no level ' + e.getTypeName() + ' ' + e.getMessage()); }
        Assert.fail(String.join(out, ' | '));
    }

    static String limited(Integer least) {
        return shown(Search.query('FIND \'xx\' RETURNING Account(Name) LIMIT :least'));
    }

    @IsTest
    static void boundOverallLimitOfAParameter() {
        seed();
        Assert.fail(limited(1));
    }
}
