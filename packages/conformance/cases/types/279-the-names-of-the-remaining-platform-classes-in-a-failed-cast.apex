// The name of each platform class no earlier case casts to, and of each value of one.
Object o = new List<Boolean>();
Object x;
try { x = (Database.DMLOptions.AssignmentRuleHeader) o; System.debug('Database.DMLOptions.AssignmentRuleHeader | ok'); } catch (TypeException e) { System.debug('Database.DMLOptions.AssignmentRuleHeader | ' + e.getMessage()); }
try { x = (Database.DMLOptions.DuplicateRuleHeader) o; System.debug('Database.DMLOptions.DuplicateRuleHeader | ok'); } catch (TypeException e) { System.debug('Database.DMLOptions.DuplicateRuleHeader | ' + e.getMessage()); }
try { x = (Database.DMLOptions.duplicateruleheader) o; System.debug('Database.DMLOptions.duplicateruleheader | ok'); } catch (TypeException e) { System.debug('Database.DMLOptions.duplicateruleheader | ' + e.getMessage()); }
try { x = (Database.DMLOptions.EmailHeader) o; System.debug('Database.DMLOptions.EmailHeader | ok'); } catch (TypeException e) { System.debug('Database.DMLOptions.EmailHeader | ' + e.getMessage()); }
try { x = (Comparator<String>) o; System.debug('Comparator<String> | ok'); } catch (TypeException e) { System.debug('Comparator<String> | ' + e.getMessage()); }
try { x = (System.Comparator<String>) o; System.debug('System.Comparator<String> | ok'); } catch (TypeException e) { System.debug('System.Comparator<String> | ' + e.getMessage()); }
try { x = (Iterable<String>) o; System.debug('Iterable<String> | ok'); } catch (TypeException e) { System.debug('Iterable<String> | ' + e.getMessage()); }
try { x = (Iterator<String>) o; System.debug('Iterator<String> | ok'); } catch (TypeException e) { System.debug('Iterator<String> | ' + e.getMessage()); }
try { x = (System.Iterator<String>) o; System.debug('System.Iterator<String> | ok'); } catch (TypeException e) { System.debug('System.Iterator<String> | ' + e.getMessage()); }
try { x = (Database.Batchable<SObject>) o; System.debug('Database.Batchable<SObject> | ok'); } catch (TypeException e) { System.debug('Database.Batchable<SObject> | ' + e.getMessage()); }
try { x = (Object) o; System.debug('Object | ok'); } catch (TypeException e) { System.debug('Object | ' + e.getMessage()); }
try { x = (Exception) o; System.debug('Exception | ok'); } catch (TypeException e) { System.debug('Exception | ' + e.getMessage()); }
try { x = (System.Exception) o; System.debug('System.Exception | ok'); } catch (TypeException e) { System.debug('System.Exception | ' + e.getMessage()); }
try { x = (SObject) o; System.debug('SObject | ok'); } catch (TypeException e) { System.debug('SObject | ' + e.getMessage()); }
try { x = (Blob) o; System.debug('Blob | ok'); } catch (TypeException e) { System.debug('Blob | ' + e.getMessage()); }
try { x = (Date) o; System.debug('Date | ok'); } catch (TypeException e) { System.debug('Date | ' + e.getMessage()); }
try { x = (Datetime) o; System.debug('Datetime | ok'); } catch (TypeException e) { System.debug('Datetime | ' + e.getMessage()); }
try { x = (Time) o; System.debug('Time | ok'); } catch (TypeException e) { System.debug('Time | ' + e.getMessage()); }
try { x = (Long) o; System.debug('Long | ok'); } catch (TypeException e) { System.debug('Long | ' + e.getMessage()); }
try { x = (Double) o; System.debug('Double | ok'); } catch (TypeException e) { System.debug('Double | ' + e.getMessage()); }
try { x = (Decimal) o; System.debug('Decimal | ok'); } catch (TypeException e) { System.debug('Decimal | ' + e.getMessage()); }
try { x = (Boolean) o; System.debug('Boolean | ok'); } catch (TypeException e) { System.debug('Boolean | ' + e.getMessage()); }
try { x = (Domain) o; System.debug('Domain | ok'); } catch (TypeException e) { System.debug('Domain | ' + e.getMessage()); }
try { x = (System.Domain) o; System.debug('System.Domain | ok'); } catch (TypeException e) { System.debug('System.Domain | ' + e.getMessage()); }
try { x = (Site) o; System.debug('Site | ok'); } catch (TypeException e) { System.debug('Site | ' + e.getMessage()); }
try { x = (System.Site) o; System.debug('System.Site | ok'); } catch (TypeException e) { System.debug('System.Site | ' + e.getMessage()); }
try { x = (ApexPages.Component) o; System.debug('ApexPages.Component | ok'); } catch (TypeException e) { System.debug('ApexPages.Component | ' + e.getMessage()); }
try { x = (Component.apex.outputText) o; System.debug('Component.apex.outputText | ok'); } catch (TypeException e) { System.debug('Component.apex.outputText | ' + e.getMessage()); }
try { x = (List<Id>) o; System.debug('List<Id> | ok'); } catch (TypeException e) { System.debug('List<Id> | ' + e.getMessage()); }
try { x = (List<Integer>) o; System.debug('List<Integer> | ok'); } catch (TypeException e) { System.debug('List<Integer> | ' + e.getMessage()); }
try { x = (List<Object>) o; System.debug('List<Object> | ok'); } catch (TypeException e) { System.debug('List<Object> | ' + e.getMessage()); }
try { x = (Map<Id, Object>) o; System.debug('Map<Id, Object> | ok'); } catch (TypeException e) { System.debug('Map<Id, Object> | ' + e.getMessage()); }
try { x = (List<Domain>) o; System.debug('List<Domain> | ok'); } catch (TypeException e) { System.debug('List<Domain> | ' + e.getMessage()); }
try { x = (List<System.Domain>) o; System.debug('List<System.Domain> | ok'); } catch (TypeException e) { System.debug('List<System.Domain> | ' + e.getMessage()); }
try { x = (Set<Site>) o; System.debug('Set<Site> | ok'); } catch (TypeException e) { System.debug('Set<Site> | ' + e.getMessage()); }
Database.DMLOptions d = new Database.DMLOptions();
d.duplicateRuleHeader.allowSave = true;
d.assignmentRuleHeader.useDefaultRule = true;
d.emailHeader.triggerUserEmail = true;
for (Object v : new List<Object>{
    d.duplicateRuleHeader, d.assignmentRuleHeader, d.emailHeader, new Database.DMLOptions.AssignmentRuleHeader(), Schema.SObjectType.Account.fields, Schema.SObjectType.Account.fieldSets,
    new List<Id>(), new Set<Id>(), new Set<Date>(), new List<Datetime>(), new List<Time>(), new List<Long>(), new List<Double>(), new List<Decimal>(), new List<Boolean>(), new List<Blob>(), new List<SObject>(), new List<Exception>(),
    new List<Object>{ 1 }.iterator(), new List<Iterable<String>>(), new List<Component.apex.outputText>(), 1L, 1.5, Date.today(), Datetime.now(), Time.newInstance(1, 1, 1, 1), true, 1.5d, UserInfo.getUserId() }) {
    try { x = (SelectOption) v; } catch (TypeException e) { System.debug(e.getMessage()); }
}
