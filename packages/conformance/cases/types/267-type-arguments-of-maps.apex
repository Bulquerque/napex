// instanceof and casts through Object of maps, against each pair of type arguments.
List<String> out = new List<String>();
Map<String, Object> values = new Map<String, Object>();
values.put('Map<Id, Account>', new Map<Id, Account>());
values.put('Map<Id, SObject>', new Map<Id, SObject>());
values.put('Map<String, Account>', new Map<String, Account>());
values.put('Map<String, Integer>', new Map<String, Integer>());
values.put('Map<Integer, String>', new Map<Integer, String>());
values.put('Map<Id, String>', new Map<Id, String>());
values.put('Map<String, Id>', new Map<String, Id>());
values.put('Map<Object, Object>', new Map<Object, Object>());
values.put('Map<Account, Account>', new Map<Account, Account>());
values.put('Map<SObject, SObject>', new Map<SObject, SObject>());
values.put('Map<Long, Decimal>', new Map<Long, Decimal>());
values.put('Map<String, Object>', new Map<String, Object>());
values.put('Map<Decimal, Integer>', new Map<Decimal, Integer>());
values.put('null', null);
values.put('List<Account>', new List<Account>());
values.put('Map<String, Object> of texts', new Map<String, Object>{ 'a' => 'b' });
for (String label : values.keySet()) {
  System.debug(label + ' ' + Sb_TaMapProbe.probe(values.get(label)));
  System.debug(label + ' ' + Sb_TaMapProbe.cast(values.get(label)));
}
for (String n : Sb_TaMapProbe.names) System.debug(n);
for (String label : values.keySet()) System.debug(label + ' ' + Sb_TaProbe.probe(values.get(label)));
