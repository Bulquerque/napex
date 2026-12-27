// Type.isAssignableFrom between generic types.
List<Type> types = new List<Type>{ List<Object>.class, List<SObject>.class, List<Account>.class, List<Integer>.class, List<Decimal>.class, List<Id>.class, List<String>.class, Set<Object>.class, Set<SObject>.class, Set<Account>.class, Set<Integer>.class, Set<Decimal>.class, Iterable<Object>.class, Iterable<SObject>.class, Iterable<Account>.class, Iterable<Integer>.class, Iterable<Decimal>.class, Iterator<Object>.class, Iterator<Account>.class, Iterator<Integer>.class, Iterator<Decimal>.class, Map<String, Object>.class, Map<String, Account>.class, Map<String, SObject>.class, Comparator<Object>.class, Comparator<Account>.class, Comparator<SObject>.class, Sb_TaTypes.ItAccount.class, Sb_TaTypes.ItInteger.class, Sb_TaTypes.TorAccount.class, Sb_TaTypes.CmpSObject.class };
for (Type to : types) {
  String b = '';
  for (Type given : types) b += to.isAssignableFrom(given) ? '1' : '0';
  System.debug(to.getName() + ' ' + b);
}
