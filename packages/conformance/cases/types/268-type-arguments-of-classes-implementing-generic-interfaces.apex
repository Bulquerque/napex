// instanceof and casts through Object of classes that implement Iterable, Iterator and Comparator, against each type argument.
List<String> out = new List<String>();
Map<String, Object> values = new Map<String, Object>();
values.put('ItAccount', new Sb_TaTypes.ItAccount());
values.put('SubItAccount', new Sb_TaTypes.SubItAccount());
values.put('ItInteger', new Sb_TaTypes.ItInteger());
values.put('ItChild', new Sb_TaTypes.ItChild());
values.put('ItObject', new Sb_TaTypes.ItObject());
values.put('TorAccount', new Sb_TaTypes.TorAccount());
values.put('TorInteger', new Sb_TaTypes.TorInteger());
values.put('TorChild', new Sb_TaTypes.TorChild());
values.put('CmpAccount', new Sb_TaTypes.CmpAccount());
values.put('CmpSObject', new Sb_TaTypes.CmpSObject());
values.put('CmpInteger', new Sb_TaTypes.CmpInteger());
values.put('CmpObject', new Sb_TaTypes.CmpObject());
values.put('Child', new Sb_TaTypes.Child());
values.put('Base', new Sb_TaTypes.Base());
for (String label : values.keySet()) {
  System.debug(label + ' ' + Sb_TaProbe.probe(values.get(label)));
  System.debug(label + ' ' + Sb_TaProbe.cast(values.get(label)));
}
for (String n : Sb_TaProbe.names) System.debug(n);
