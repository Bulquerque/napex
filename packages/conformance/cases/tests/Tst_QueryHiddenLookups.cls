// Lookups on a standard object that a Minimum Access user with Sb_ObjOnly may not read: a query through or of them is refused.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_QueryHiddenLookups {
    static User mk(String alias, List<String> sets) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Qif', Alias = alias, Email = alias + '@example.com', Username = alias + '.qhl@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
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
        asUser(partial('qhl1'), new List<String>{
            'unreadable lookup', 'SELECT Id, OperatingHours.Name FROM Account',
            'unreadable lookup and field', 'SELECT AnnualRevenue, OperatingHours.Name FROM Account',
            'hidden lookup field', 'SELECT ParentId, OperatingHoursId FROM Account'
        });
    }
}
