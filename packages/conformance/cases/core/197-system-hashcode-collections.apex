// System.hashCode of lists, sets and maps, empty and with nulls inside.
System.debug(System.hashCode(new List<Integer>()));
System.debug(System.hashCode(new List<Integer>{ 1, 2 }));
System.debug(System.hashCode(new List<Integer>{ 2, 1 }));
System.debug(System.hashCode(new List<String>{ 'a', null }));
System.debug(System.hashCode(new List<List<Integer>>{ new List<Integer>{ 1 } }));
System.debug(System.hashCode(new Integer[]{ 1, 2 }));
System.debug(System.hashCode(new Set<Integer>()));
System.debug(System.hashCode(new Set<Integer>{ 1, 2 }));
System.debug(System.hashCode(new Set<Integer>{ 2, 1 }));
System.debug(System.hashCode(new Set<String>{ null }));
System.debug(System.hashCode(new Map<String, Integer>()));
System.debug(System.hashCode(new Map<String, Integer>{ 'a' => 1 }));
System.debug(System.hashCode(new Map<String, Integer>{ 'a' => 1, 'b' => 2 }));
System.debug(System.hashCode(new Map<String, Integer>{ 'a' => null }));
System.debug(System.hashCode(new Map<String, Integer>{ null => 1 }));
System.debug(new List<Integer>{ 1, 2 }.hashCode());
System.debug(new Set<Integer>{ 1, 2 }.hashCode());
System.debug(new Map<String, Integer>{ 'a' => 1 }.hashCode());
