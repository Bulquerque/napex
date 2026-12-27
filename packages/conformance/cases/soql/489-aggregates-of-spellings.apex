// What makes two text values one in GROUP BY and COUNT_DISTINCT (case, accents, spaces, non-ASCII pairs, null and blank), and which spelling MIN and MAX give.
Map<String, List<String>> sets = new Map<String, List<String>>{
    'case1' => new List<String>{ 'abc', 'ABC', 'Abc' },
    'case2' => new List<String>{ 'ABC', 'Abc', 'abc' },
    'case3' => new List<String>{ 'Abc', 'abc', 'ABC' },
    'around' => new List<String>{ 'b', 'A', 'a', 'B' },
    'accent' => new List<String>{ 'e', '\u00E9', 'E', '\u00C9' },
    'decomposed' => new List<String>{ '\u00E9', 'e\u0301' },
    'nordic' => new List<String>{ '\u00E6', '\u00C6', '\u00F8', '\u00D8', '\u00E5', '\u00C5', 'aa' },
    'oslash' => new List<String>{ 'o', '\u00F8', '\u00F6' },
    'sharp' => new List<String>{ '\u00DF', 'ss', 'SS', '\u1E9E' },
    'greek' => new List<String>{ '\u03C3', '\u03A3', '\u03C2' },
    'turkish' => new List<String>{ 'i', 'I', '\u0130', '\u0131' },
    'width' => new List<String>{ 'a', '\uFF21', '\uFF41' },
    'trailing' => new List<String>{ 'x', 'x ', 'X  ' },
    'leading' => new List<String>{ 'x', ' x' },
    'inner' => new List<String>{ 'a b', 'a  b', 'ab', 'a-b' },
    'blank' => new List<String>{ 'z', null, '', '   ' },
    'mixed' => new List<String>{ 'a', 'B' },
    'underscore' => new List<String>{ '_', 'a' },
    'underscore2' => new List<String>{ 'B', '_' },
    'beyond' => new List<String>{ 'z', '\u00E9', 'Z' }
};
List<Sb_Nest__c> rows = new List<Sb_Nest__c>();
for (String scope : sets.keySet()) {
    for (String v : sets.get(scope)) rows.add(new Sb_Nest__c(Name = 'gbd-' + scope, Note__c = v));
}
insert rows;
for (String scope : sets.keySet()) {
    String where_x = ' FROM Sb_Nest__c WHERE Name = \'gbd-' + scope + '\'';
    AggregateResult all = Database.query('SELECT COUNT(Note__c) n, COUNT_DISTINCT(Note__c) d, MIN(Note__c) lo, MAX(Note__c) hi' + where_x);
    System.debug(scope + ' : ' + all.get('n') + ' ' + all.get('d') + ' [' + all.get('lo') + '] [' + all.get('hi') + ']');
    List<String> seen = new List<String>();
    for (AggregateResult r : Database.query('SELECT Note__c v, COUNT(Id) n' + where_x + ' GROUP BY Note__c')) {
        String v = (String) r.get('v');
        seen.add(v == null ? 'null ' + r.get('n') : '[' + v + '] ' + v.length() + ' ' + r.get('n'));
    }
    seen.sort();
    System.debug(scope + ' groups : ' + String.join(seen, ','));
}
