// JSON.deserialize of null inside a List, a Set, a Map and a field, by element type
List<Type> types = new List<Type>{
    List<String>.class, List<Integer>.class, List<Object>.class, List<Account>.class, List<Json_Abstracts.Plain>.class,
    List<List<String>>.class, Set<String>.class, Map<String, String>.class, Map<String, Json_Abstracts.Plain>.class,
    List<LoggingLevel>.class, List<Date>.class,
    List<Map<String, String>>.class, List<Set<String>>.class, Map<String, List<String>>.class, List<SObject>.class,
    List<Id>.class, List<Blob>.class, List<Boolean>.class, List<Long>.class, List<Decimal>.class, List<Double>.class,
    List<Datetime>.class, List<Time>.class
};
for (Integer i = 0; i < types.size(); i++) {
    for (String body : new List<String>{ '[null]', '[null,null]', '{"k":null}' }) {
        try {
            System.debug(i + ' ' + body + ' = ' + JSON.deserialize(body, types[i]));
        } catch (Exception e) {
            System.debug(i + ' ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
for (String body : new List<String>{ '[{},null]', '[{"x":1},null]' }) {
    try {
        System.debug(JSON.deserialize(body, List<Json_Abstracts.Plain>.class));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
try {
    System.debug(JSON.deserialize('{"a":{},"b":null}', Map<String, Json_Abstracts.Plain>.class));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
interface Local {
}
abstract class LocalBase {
}
for (Type t : new List<Type>{ Local.class, LocalBase.class, List<Local>.class }) {
    try {
        System.debug(JSON.deserialize(t == List<Local>.class ? '[{}]' : '{}', t));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
