// A path of two lookups, Formula__r.Parent__r, read off a record a flow got and off $Record: what do a string, a number and a checkbox give with the whole path filled, the second lookup empty, the first one empty and no record found?
Sb_Parent__c full = new Sb_Parent__c(Name = 'hop-parent', Score__c = 7, Active__c = true);
insert full;
Sb_Formula__c through = new Sb_Formula__c(Name = 'hop-through', Parent__c = full.Id);
Sb_Formula__c half = new Sb_Formula__c(Name = 'hop-half');
insert new List<Sb_Formula__c>{ through, half };
insert new List<Sb_Hop__c>{
    new Sb_Hop__c(Name = 'hop-full', Formula__c = through.Id),
    new Sb_Hop__c(Name = 'hop-second', Formula__c = half.Id),
    new Sb_Hop__c(Name = 'hop-first')
};
for (String key : new String[]{ 'hop-full', 'hop-second', 'hop-first', 'hop-missing' }) {
    for (String mode : new String[]{ 'string', 'number', 'flag', 'formula', 'isnull', 'text' }) {
        try {
            Flow.Interview i = Flow.Interview.createInterview('Sb_Get_Hops', new Map<String, Object>{ 'vMode' => mode, 'vKey' => key });
            i.start();
            System.debug(key + ' ' + mode + ' out ' + i.getVariableValue('vOut') + ' number ' + i.getVariableValue('vNumber') + ' flag ' + i.getVariableValue('vFlag'));
        } catch (Exception e) {
            System.debug(key + ' ' + mode + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }
}
Map<String, Id> targets = new Map<String, Id>{ 'full' => through.Id, 'second' => half.Id, 'first' => null };
for (String key : targets.keySet()) {
    try {
        Sb_Hop__c hop = new Sb_Hop__c(Name = 'hop-rec-' + key, Formula__c = targets.get(key));
        insert hop;
        Sb_Hop__c row = [SELECT Text__c, Number__c, Flag__c FROM Sb_Hop__c WHERE Id = :hop.Id];
        System.debug(key + ' record ' + row.Text__c + ' ' + row.Number__c + ' ' + row.Flag__c);
    } catch (Exception e) {
        System.debug(key + ' record ' + e.getTypeName() + ' ' + e.getMessage());
    }
}
