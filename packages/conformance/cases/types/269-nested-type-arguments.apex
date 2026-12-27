// instanceof and casts through Object of nested generics.
List<String> out = new List<String>();
Map<String, Object> values = new Map<String, Object>();
values.put('List<List<Account>>', new List<List<Account>>());
values.put('List<List<SObject>>', new List<List<SObject>>());
values.put('List<List<Object>>', new List<List<Object>>());
values.put('List<List<Integer>>', new List<List<Integer>>());
values.put('List<List<Decimal>>', new List<List<Decimal>>());
values.put('List<Set<Integer>>', new List<Set<Integer>>());
values.put('List<Iterable<Account>>', new List<Iterable<Account>>());
values.put('List<Map<String, Account>>', new List<Map<String, Account>>());
values.put('Set<List<Account>>', new Set<List<Account>>());
values.put('Set<List<Integer>>', new Set<List<Integer>>());
values.put('Map<String, List<Account>>', new Map<String, List<Account>>());
values.put('Map<String, List<Integer>>', new Map<String, List<Integer>>());
values.put('Map<String, Set<Integer>>', new Map<String, Set<Integer>>());
values.put('Map<Id, List<Account>>', new Map<Id, List<Account>>());
values.put('Map<String, Iterable<Integer>>', new Map<String, Iterable<Integer>>());
values.put('List<List<Account>>.iterator', new List<List<Account>>().iterator());
values.put('List<List<Integer>>.iterator', new List<List<Integer>>().iterator());
for (String label : values.keySet()) {
  System.debug(label + ' ' + Sb_TaNestProbe.probe(values.get(label)));
  System.debug(label + ' ' + Sb_TaNestProbe.cast(values.get(label)));
}
for (String n : Sb_TaNestProbe.names) System.debug(n);
