// MIN and MAX of a picklist: Sb_Nest__c.Shade__c lists wet, Damp, Plain, and Rank__c lists Zulu, Mike (inactive), Alpha.
List<Sb_Nest__c> rows = new List<Sb_Nest__c>();
Map<String, List<String>> groups = new Map<String, List<String>>{
    'listed' => new List<String>{ 'Damp', 'wet', 'Plain', null },
    'two' => new List<String>{ 'Plain', 'Damp' },
    'nulls' => new List<String>{ null, null },
    'unlisted' => new List<String>{ 'beta', 'Zed', 'Aqua' },
    'mixed' => new List<String>{ 'Zed', 'Plain', 'Aqua', 'wet' }
};
for (String code : groups.keySet()) {
    for (String shade : groups.get(code)) rows.add(new Sb_Nest__c(Name = 'mxp', Code__c = code, Shade__c = shade));
}
List<String> ranks = new List<String>{ 'Alpha', 'Mike', 'Zulu' };
for (String rank : ranks) rows.add(new Sb_Nest__c(Name = 'mxr', Code__c = 'all', Rank__c = rank));
rows.add(new Sb_Nest__c(Name = 'mxr', Code__c = 'off', Rank__c = 'Mike'));
rows.add(new Sb_Nest__c(Name = 'mxr', Code__c = 'off', Rank__c = 'Aaa'));
rows.add(new Sb_Nest__c(Name = 'mxr', Code__c = 'edge', Rank__c = 'Alpha'));
rows.add(new Sb_Nest__c(Name = 'mxr', Code__c = 'edge', Rank__c = 'Mike'));
insert rows;
List<Sb_Nest__c> kids = new List<Sb_Nest__c>();
for (Sb_Nest__c r : rows) {
    if (r.Name == 'mxp') kids.add(new Sb_Nest__c(Name = 'mxk', Code__c = r.Code__c, Peer__c = r.Id));
}
insert kids;
for (AggregateResult r : [SELECT Code__c c, MIN(Shade__c) lo, MAX(Shade__c) hi, COUNT(Shade__c) n FROM Sb_Nest__c WHERE Name = 'mxp' GROUP BY Code__c ORDER BY Code__c]) {
    System.debug(r.get('c') + ' ' + r.get('lo') + ' ' + r.get('hi') + ' ' + r.get('n'));
}
AggregateResult all = [SELECT MIN(Shade__c), MAX(Shade__c) FROM Sb_Nest__c WHERE Name = 'mxp'];
System.debug(all.get('expr0'));
System.debug(all.get('expr1'));
System.debug(all.get('expr0') instanceof String);
AggregateResult none = [SELECT MIN(Shade__c) lo, MAX(Shade__c) hi FROM Sb_Nest__c WHERE Name = 'mxp-none'];
System.debug(none.get('lo'));
System.debug(none.get('hi'));
System.debug([SELECT MIN(Shade__c) FROM Sb_Nest__c WHERE Name = 'mxp-none' GROUP BY Code__c].size());
for (AggregateResult r : [SELECT Code__c c, MIN(Rank__c) lo, MAX(Rank__c) hi FROM Sb_Nest__c WHERE Name = 'mxr' GROUP BY Code__c ORDER BY Code__c]) {
    System.debug(r.get('c') + ' ' + r.get('lo') + ' ' + r.get('hi'));
}
for (Sb_Nest__c r : [SELECT Rank__c FROM Sb_Nest__c WHERE Name = 'mxr' ORDER BY Rank__c]) System.debug(r.Rank__c);
for (AggregateResult r : [SELECT Code__c c, MIN(Peer__r.Shade__c) lo, MAX(Peer__r.Shade__c) hi FROM Sb_Nest__c WHERE Name = 'mxk' GROUP BY Code__c ORDER BY Code__c]) {
    System.debug('parent ' + r.get('c') + ' ' + r.get('lo') + ' ' + r.get('hi'));
}
List<String> orders = new List<String>{
    'MAX(Shade__c)', 'MAX(Shade__c) DESC', 'MAX(Shade__c) NULLS LAST', 'MIN(Shade__c)', 'MIN(Shade__c) DESC NULLS LAST'
};
for (String order : orders) {
    List<String> seen = new List<String>();
    for (AggregateResult r : Database.query('SELECT Code__c c FROM Sb_Nest__c WHERE Name = \'mxp\' GROUP BY Code__c ORDER BY ' + order + ', Code__c')) seen.add((String) r.get('c'));
    System.debug(order + ' : ' + String.join(seen, ','));
}
for (String condition : new List<String>{ 'MAX(Shade__c) = null', 'MAX(Shade__c) != null' }) {
    List<String> seen = new List<String>();
    for (AggregateResult r : Database.query('SELECT Code__c c FROM Sb_Nest__c WHERE Name = \'mxp\' GROUP BY Code__c HAVING ' + condition + ' ORDER BY Code__c')) seen.add((String) r.get('c'));
    System.debug(condition + ' : ' + String.join(seen, ','));
}
List<String> parents = new List<String>();
for (Sb_Nest__c r : [SELECT Peer__r.Shade__c FROM Sb_Nest__c WHERE Name = 'mxk' AND Code__c = 'mixed' ORDER BY Peer__r.Shade__c]) parents.add(r.Peer__r.Shade__c);
System.debug(String.join(parents, ','));
List<String> byParent = new List<String>();
for (AggregateResult r : [SELECT Code__c c FROM Sb_Nest__c WHERE Name = 'mxk' GROUP BY Code__c ORDER BY MAX(Peer__r.Shade__c), Code__c]) byParent.add((String) r.get('c'));
System.debug(String.join(byParent, ','));
