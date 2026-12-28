// The before-save flow Sb_Get_Related_Save gets the parent of each new Sb_Child__c and writes to Kind__c the parent's Name (Kind__c 'gr-base')
// or its RecordType.DeveloperName ('gr-read'). How many queries does the read across the lookup cost for three records saved together?
Id alpha = Schema.SObjectType.Sb_Parent__c.getRecordTypeInfosByDeveloperName().get('Sb_Alpha').getRecordTypeId();
List<Sb_Parent__c> parents = new List<Sb_Parent__c>{
    new Sb_Parent__c(Name = 'gr-one', RecordTypeId = alpha),
    new Sb_Parent__c(Name = 'gr-two', RecordTypeId = alpha),
    new Sb_Parent__c(Name = 'gr-three')
};
insert parents;
for (String kind : new String[]{ 'gr-base', 'gr-read' }) {
    for (Integer size : new Integer[]{ 1, 3 }) {
        List<Sb_Child__c> children = new List<Sb_Child__c>();
        for (Integer i = 0; i < size; i++) children.add(new Sb_Child__c(Kind__c = kind, Parent__c = parents[size == 1 ? 0 : i].Id));
        Integer queries = Limits.getQueries();
        Integer rows = Limits.getQueryRows();
        insert children;
        Integer used = Limits.getQueries() - queries;
        Integer read = Limits.getQueryRows() - rows;
        String got = '';
        for (Sb_Child__c c : [SELECT Kind__c FROM Sb_Child__c WHERE Id IN :children ORDER BY Name]) got += ' ' + c.Kind__c;
        System.debug(kind + ' ' + size + ' queries ' + used + ' rows ' + read + ' got' + got);
    }
}
