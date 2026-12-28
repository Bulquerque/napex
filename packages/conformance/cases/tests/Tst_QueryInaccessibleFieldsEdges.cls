// More of QueryException.getInaccessibleFields(): which fields count for an object that may not be read, the order of names, relationships, and that the map and its sets are read only.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_QueryInaccessibleFieldsEdges {
    static User mk(String alias, List<String> sets) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Qif', Alias = alias, Email = alias + '@example.com', Username = alias + '.qie@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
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

    @IsTest static void unreadableFields() {
        asUser(mk('qie1', new List<String>()), new List<String>{
            'audit', 'SELECT Id, OwnerId, CreatedDate, CreatedById, LastModifiedDate, SystemModstamp, IsDeleted, Name FROM Account',
            'contact', 'SELECT LastName, FirstName, Email, AccountId, Id FROM Contact',
            'custom audit', 'SELECT OwnerId, CreatedDate, Name FROM Sb_Parent__c',
            'master detail', 'SELECT Parent__c, Amount__c FROM Sb_Child__c',
            'typo', 'SELECT Nope__c, Name FROM Opportunity',
            'only relationship', 'SELECT Account.Name FROM Opportunity',
            'where relationship', 'SELECT Id FROM Opportunity WHERE Account.AnnualRevenue > 1',
            'group', 'SELECT COUNT(Id) FROM Opportunity GROUP BY StageName',
            'children ids', 'SELECT Id, (SELECT Id FROM Opportunities) FROM Account',
            'semi join', 'SELECT Name FROM Opportunity WHERE AccountId IN (SELECT AccountId FROM Contact)'
        });
    }

    @IsTest static void readableOuter() {
        asUser(partial('qie2'), new List<String>{
            'order of names', 'SELECT Total__c, TotalPlus__c, Opened__c, OpenTotal__c, OpenCount__c, MaxAmount__c FROM Sb_Parent__c',
            'child ids', 'SELECT Name, (SELECT Id FROM Contacts) FROM Account',
            'child named', 'SELECT Name, (SELECT Name, Amount FROM Opportunities) FROM Account',
            'child then field', 'SELECT Name, (SELECT LastName FROM Contacts), AnnualRevenue FROM Account',
            'field in where', 'SELECT Id, (SELECT Name FROM Contacts) FROM Account WHERE AnnualRevenue > 1',
            'two children', 'SELECT Id, (SELECT Name FROM Opportunities), (SELECT Email FROM Contacts) FROM Account',
            'semi join object', 'SELECT Id FROM Account WHERE Id IN (SELECT AccountId FROM Contact)',
            'owner', 'SELECT AnnualRevenue, Owner.Name, Owner.Username FROM Account',
            'two parent fields', 'SELECT Id, Kind__c, Parent__r.Active__c, Parent__r.Level__c FROM Sb_Child__c',
            'unreadable object', 'SELECT Name, Amount FROM Opportunity'
        });
    }

    @IsTest static void theMap() {
        User u = partial('qie3');
        List<String> out = new List<String>();
        System.runAs(u) {
            try { Database.query('SELECT AnnualRevenue, AccountNumber FROM Account', AccessLevel.USER_MODE); }
            catch (QueryException e) {
                Map<String, Set<String>> m = e.getInaccessibleFields();
                out.add('keys ' + m.keySet());
                out.add('get lower ' + m.get('account'));
                out.add('get missing ' + m.get('Contact'));
                Set<String> s = m.get('Account');
                out.add('contains ' + s.contains('AnnualRevenue') + ' ' + s.contains('annualrevenue') + ' ' + s.contains('Name'));
                List<String> each = new List<String>();
                for (String f : s) each.add(f);
                out.add('each ' + each);
                Exception base = e;
                out.add('cast ' + ((QueryException) base).getInaccessibleFields().size());
                Set<String> copy = new Set<String>(s);
                copy.add('Added');
                out.add('copy ' + copy.size() + ' ' + e.getInaccessibleFields().get('Account').size());
            }
        }
        report(out);
    }

    static QueryException refused() {
        try { Database.query('SELECT AnnualRevenue FROM Account', AccessLevel.USER_MODE); }
        catch (QueryException e) { return e; }
        return null;
    }

    @IsTest static void addToSet() {
        System.runAs(partial('qie4')) { refused().getInaccessibleFields().get('Account').add('x'); }
    }

    @IsTest static void putToMap() {
        System.runAs(partial('qie5')) { refused().getInaccessibleFields().put('x', new Set<String>()); }
    }

    @IsTest static void putToEmptyMap() {
        new QueryException().getInaccessibleFields().put('x', new Set<String>());
    }
}
