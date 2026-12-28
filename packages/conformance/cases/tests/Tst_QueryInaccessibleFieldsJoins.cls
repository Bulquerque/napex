// Which lookup fields and compound fields QueryException.getInaccessibleFields() names, the order its names come in, and what may still be changed in it.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_QueryInaccessibleFieldsJoins {
    static User mk(String alias, List<String> sets) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Qif', Alias = alias, Email = alias + '@example.com', Username = alias + '.qij@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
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

    @IsTest static void lookups() {
        asUser(partial('qij1'), new List<String>{
            'direct lookup', 'SELECT AccountId, Email FROM Contact',
            'direct lookup where', 'SELECT Id FROM Opportunity WHERE AccountId = null',
            'parents from unreadable', 'SELECT Owner.Name, Account.Name, Account.AnnualRevenue, Name FROM Opportunity',
            'address', 'SELECT BillingCity, BillingAddress, ShippingStreet FROM Account',
            'having', 'SELECT Type FROM Account GROUP BY Type HAVING SUM(AnnualRevenue) > 1',
            'date function', 'SELECT COUNT(Id) FROM Account WHERE CALENDAR_YEAR(SLAExpirationDate__c) = 2020'
        });
    }

    @IsTest static void childAccessUnread() {
        asUser(mk('qij2', new List<String>{ 'Sb_ObjOnly' }), new List<String>{
            'master detail', 'SELECT Parent__c, Amount__c FROM Sb_Child__c',
            'subquery', 'SELECT Id, (SELECT Amount__c FROM Children__r) FROM Sb_Parent__c'
        });
    }

    @IsTest static void names() {
        asUser(mk('qij3', new List<String>()), new List<String>{
            'name parts', 'SELECT FirstName, Salutation, Title, MailingCity FROM Contact',
            'lead', 'SELECT LastName, Company FROM Lead'
        });
    }

    @IsTest static void order() {
        User u = partial('qij4');
        List<String> out = new List<String>();
        System.runAs(u) {
            try { Database.query('SELECT Website, AnnualRevenue, AccountNumber, (SELECT Email FROM Contacts) FROM Account WHERE Industry = null ORDER BY Rating', AccessLevel.USER_MODE); }
            catch (QueryException e) {
                Map<String, Set<String>> m = e.getInaccessibleFields();
                List<String> keys = new List<String>();
                for (String k : m.keySet()) {
                    List<String> each = new List<String>();
                    for (String f : m.get(k)) each.add(f);
                    keys.add(k + ' ' + each);
                }
                out.add(String.join(keys, '; '));
                m.get('Account').add('Added');
                m.get('Account').remove('Website');
                out.add('again ' + e.getInaccessibleFields());
                out.add('same ' + (m === e.getInaccessibleFields()));
            }
            try { Database.query('SELECT Name, Account.AnnualRevenue FROM Opportunity', AccessLevel.USER_MODE); }
            catch (QueryException e) {
                List<String> keys = new List<String>();
                for (String k : e.getInaccessibleFields().keySet()) keys.add(k);
                out.add('outer later ' + keys);
                e.getInaccessibleFields().clear();
                out.add('cleared ' + e.getInaccessibleFields());
            }
            try { Database.query('SELECT Id, Parent__r.Active__c, Kind__c FROM Sb_Child__c', AccessLevel.USER_MODE); }
            catch (QueryException e) { out.add('keys ' + e.getInaccessibleFields().keySet()); }
        }
        report(out);
    }

    static QueryException refused() {
        try { Database.query('SELECT AnnualRevenue FROM Account', AccessLevel.USER_MODE); }
        catch (QueryException e) { return e; }
        return null;
    }

    @IsTest static void removeFromMap() {
        System.runAs(partial('qij5')) { refused().getInaccessibleFields().remove('Account'); }
    }

    @IsTest static void clearMap() {
        System.runAs(partial('qij6')) { refused().getInaccessibleFields().clear(); }
    }
}
