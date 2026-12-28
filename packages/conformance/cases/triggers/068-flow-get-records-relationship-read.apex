// The flow Sb_Get_Related gets one record with its output stored automatically, an Sb_Parent__c or an Sb_Formula__c by Name, and then reads
// fields across its lookups: RecordType of the parent, and from the Sb_Formula__c Parent__r and Parent__r.RecordType. What does each read give for a filled record,
// for an empty lookup and when no record is found, how many queries does it cost, and is it read when the record is got or when the path is first used?
Id alpha = Schema.SObjectType.Sb_Parent__c.getRecordTypeInfosByDeveloperName().get('Sb_Alpha').getRecordTypeId();
Sb_Parent__c full = new Sb_Parent__c(Name = 'gr-full', Tier__c = 'gold', Score__c = 7, Active__c = true, RecordTypeId = alpha);
Sb_Parent__c bare = new Sb_Parent__c(Name = 'gr-bare', Tier__c = null);
insert new List<Sb_Parent__c>{ full, bare };
insert new List<Sb_Formula__c>{
    new Sb_Formula__c(Name = 'gr-f-full', Parent__c = full.Id),
    new Sb_Formula__c(Name = 'gr-f-bare', Parent__c = bare.Id),
    new Sb_Formula__c(Name = 'gr-f-none')
};
for (Sb_Parent__c p : [SELECT Name, RecordType.DeveloperName FROM Sb_Parent__c WHERE Id IN (:full.Id, :bare.Id) ORDER BY Name]) {
    System.debug('row ' + p.Name + ' type ' + p.RecordType?.DeveloperName);
}
List<String> out = new List<String>();
List<List<String>> runs = new List<List<String>>();
for (String key : new String[]{ 'gr-full', 'gr-bare', 'gr-missing' }) {
    for (String mode : new String[]{ 'none', 'type', 'twice', 'two', 'isnull', 'eq', 'text', 'formula', 'rtid', 'queried', 'queried_id' }) {
        runs.add(new String[]{ mode, key });
    }
}
for (String key : new String[]{ 'gr-f-full', 'gr-f-bare', 'gr-f-none', 'gr-f-missing' }) {
    for (String mode : new String[]{ 'c_get', 'c_tier', 'c_hops', 'c_both', 'c_score', 'c_active', 'c_null', 'c_formula' }) {
        runs.add(new String[]{ mode, key });
    }
}
runs.add(new String[]{ 'c_stale', 'gr-f-full' });
runs.add(new String[]{ 'c_cached', 'gr-f-bare' });
runs.add(new String[]{ 'c_assigned', 'gr-f-full' });
runs.add(new String[]{ 'c_moved', 'gr-f-full' });
for (List<String> run : runs) {
    String label = run[0] + ' ' + run[1];
    Integer queries = Limits.getQueries();
    Integer rows = Limits.getQueryRows();
    try {
        Flow.Interview i = Flow.Interview.createInterview('Sb_Get_Related', new Map<String, Object>{ 'vMode' => run[0], 'vKey' => run[1] });
        i.start();
        out.add(label + ' out ' + i.getVariableValue('vOut') + ' two ' + i.getVariableValue('vTwo') + ' number ' + i.getVariableValue('vNumber') + ' flag ' + i.getVariableValue('vFlag'));
    } catch (Exception e) {
        out.add(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
    }
    out.add(label + ' queries ' + (Limits.getQueries() - queries) + ' rows ' + (Limits.getQueryRows() - rows));
}
for (String s : out) System.debug(s);
