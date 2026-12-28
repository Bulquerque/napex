// What QueryException.getInaccessibleFields() holds: for Minimum Access users with no permission set and with Sb_ObjOnly and Sb_ChildAccess, per way a query is refused, and for a QueryException that no access refused.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_QueryInaccessibleFields {
    static User mk(String alias, List<String> sets) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Qif', Alias = alias, Email = alias + '@example.com', Username = alias + '.qif@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            List<PermissionSetAssignment> assigns = new List<PermissionSetAssignment>();
            for (PermissionSet s : [SELECT Id FROM PermissionSet WHERE Name IN :sets]) assigns.add(new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = s.Id));
            insert assigns;
        }
        return u;
    }

    static User partial(String alias) {
        return mk(alias, new List<String>{ 'Sb_ObjOnly', 'Sb_ChildAccess' });
    }

    static String told(String label, QueryException e) {
        return label + ': ' + e.getMessage() + ' => ' + e.getInaccessibleFields();
    }

    static String q(String label, String soql) {
        try { return label + ': ran ' + Database.query(soql, AccessLevel.USER_MODE).size(); }
        catch (QueryException e) { return told(label, e); }
        catch (Exception e) { return label + ': ' + e.getTypeName() + ' ' + e.getMessage(); }
    }

    static void report(List<String> out) {
        Assert.fail(String.join(out, ' | '));
    }

    static void asUser(User u, List<String> labelled) {
        List<String> out = new List<String>();
        System.runAs(u) {
            for (Integer i = 0; i < labelled.size(); i += 2) out.add(q(labelled[i], labelled[i + 1]));
        }
        report(out);
    }

    @IsTest static void unreadableObject() {
        asUser(mk('qif1', new List<String>()), new List<String>{
            'custom name', 'SELECT Name FROM Sb_Parent__c',
            'custom id only', 'SELECT Id FROM Sb_Parent__c',
            'custom several', 'SELECT Tier__c, Id, Name, Active__c FROM Sb_Parent__c',
            'opportunity', 'SELECT Name, Id, Amount, CloseDate FROM Opportunity',
            'lower case', 'select name, amount from opportunity',
            'where and order', 'SELECT Id FROM Opportunity WHERE Amount > 1 ORDER BY CloseDate',
            'count', 'SELECT COUNT() FROM Opportunity',
            'relationship', 'SELECT Name, Account.Name FROM Opportunity',
            'account', 'SELECT Name, Id, AnnualRevenue, AccountNumber FROM Account',
            'subquery', 'SELECT Name, (SELECT Name, Amount FROM Opportunities) FROM Account'
        });
    }

    @IsTest static void countThroughQuery() {
        asUser(partial('qif7'), new List<String>{
            'readable count', 'SELECT COUNT() FROM Account'
        });
    }

    @IsTest static void hiddenFields() {
        asUser(partial('qif2'), new List<String>{
            'one', 'SELECT Name, Active__c FROM Sb_Parent__c',
            'account', 'SELECT Name, Id, AnnualRevenue, Type, AccountNumber FROM Account',
            'lower case', 'select name, accountnumber, ANNUALREVENUE from account',
            'where only', 'SELECT Id FROM Account WHERE AnnualRevenue > 1',
            'order only', 'SELECT Id FROM Account ORDER BY AccountNumber',
            'group only', 'SELECT COUNT(Id) FROM Account GROUP BY Industry',
            'aggregate', 'SELECT SUM(AnnualRevenue) total FROM Account',
            'select where order', 'SELECT AnnualRevenue FROM Account WHERE AccountNumber = null AND AnnualRevenue = null ORDER BY Website'
        });
    }

    @IsTest static void relationships() {
        asUser(partial('qif3'), new List<String>{
            'parent field', 'SELECT Id, Parent__r.Active__c FROM Sb_Child__c',
            'child and parent', 'SELECT Id, Kind__c, Parent__r.Active__c, Parent__r.Tier__c FROM Sb_Child__c',
            'subquery field', 'SELECT Id, (SELECT Kind__c FROM Children__r) FROM Sb_Parent__c',
            'outer and subquery', 'SELECT Active__c, (SELECT Kind__c FROM Children__r) FROM Sb_Parent__c',
            'semi join', 'SELECT Id FROM Sb_Parent__c WHERE Id IN (SELECT Parent__c FROM Sb_Child__c WHERE Kind__c = \'k\')',
            'unreadable child', 'SELECT AnnualRevenue, (SELECT LastName FROM Contacts) FROM Account',
            'unreadable parent', 'SELECT Id, CreatedBy.Profile.Name FROM Account',
            'two parents', 'SELECT Parent__r.Active__c, Parent__r.Level__c, Active__c FROM Sb_Parent__c'
        });
    }

    @IsTest static void modes() {
        User u = partial('qif4');
        List<String> out = new List<String>();
        System.runAs(u) {
            try { List<Account> a = [SELECT AnnualRevenue, AccountNumber FROM Account WITH USER_MODE]; } catch (QueryException e) { out.add(told('inline', e)); }
            try { Sb_QifEnforced.accounts(); } catch (QueryException e) { out.add(told('security enforced', e)); }
            try { Sb_QifEnforced.run('SELECT Name, Active__c, Kind__c FROM Sb_Parent__c WITH SECURITY_ENFORCED'); } catch (QueryException e) { out.add(told('security enforced dynamic', e)); }
            try { Sb_QifEnforced.run('SELECT Name FROM Opportunity WITH SECURITY_ENFORCED'); } catch (QueryException e) { out.add(told('security enforced object', e)); }
            try { Database.countQuery('SELECT COUNT() FROM Account WHERE AnnualRevenue > 1', AccessLevel.USER_MODE); } catch (QueryException e) { out.add(told('count query', e)); }
            try { Database.getQueryLocator('SELECT AnnualRevenue FROM Account', AccessLevel.USER_MODE); } catch (QueryException e) { out.add(told('locator', e)); }
            try { Database.queryWithBinds('SELECT AnnualRevenue FROM Account', new Map<String, Object>(), AccessLevel.USER_MODE); } catch (QueryException e) { out.add(told('binds', e)); }
        }
        report(out);
    }

    @IsTest static void theMap() {
        User u = partial('qif5');
        List<String> out = new List<String>();
        System.runAs(u) {
            try { Database.query('SELECT AnnualRevenue, AccountNumber FROM Account', AccessLevel.USER_MODE); }
            catch (QueryException e) {
                Map<String, Set<String>> m = e.getInaccessibleFields();
                out.add('keys ' + m.keySet());
                out.add('get lower ' + m.get('account'));
                Set<String> s = m.get('Account');
                out.add('contains ' + s.contains('AnnualRevenue') + ' ' + s.contains('annualrevenue') + ' ' + s.contains('Name'));
                s.add('Added');
                m.put('Extra', new Set<String>());
                out.add('again ' + e.getInaccessibleFields());
                Exception base = e;
                out.add('cast ' + ((QueryException) base).getInaccessibleFields().size());
            }
        }
        report(out);
    }

    @IsTest static void notAccess() {
        User u = partial('qif6');
        List<String> out = new List<String>();
        out.add('constructed: ' + new QueryException().getInaccessibleFields());
        out.add('constructed with message: ' + new QueryException('m').getInaccessibleFields());
        try { Account a = [SELECT Id FROM Account WHERE Name = 'none such']; } catch (QueryException e) { out.add(told('no rows', e)); }
        try { Database.query('SELECT Nope__c FROM Account'); } catch (QueryException e) { out.add(told('no column', e)); }
        try { Database.query('SELECT Id FROM Nope__c'); } catch (QueryException e) { out.add(told('no object', e)); }
        System.runAs(u) {
            out.add(q('user no column', 'SELECT Nope__c FROM Account'));
            out.add(q('user no object', 'SELECT Id FROM Nope__c'));
            out.add(q('user hidden then typo', 'SELECT AnnualRevenue, Nope__c FROM Account'));
            out.add(q('user typo then hidden', 'SELECT Nope__c, AnnualRevenue FROM Account'));
            out.add(q('user no rows', 'SELECT Id FROM Account WHERE Name = \'none such\' LIMIT 1'));
            try { Account a = Database.query('SELECT Id FROM Account WHERE Name = \'none such\'', AccessLevel.USER_MODE); } catch (QueryException e) { out.add(told('user single row', e)); }
        }
        report(out);
    }
}
