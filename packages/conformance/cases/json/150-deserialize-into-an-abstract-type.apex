// JSON.deserialize into an interface or an abstract class as the type itself, a List element and a Map value
List<Type> types = new List<Type>{
    Comparable.class, Queueable.class, System.Callable.class, Json_Shape.class, Json_Base.class,
    Json_Abstracts.Named.class, Json_Abstracts.Base.class
};
List<String> bodies = new List<String>{ '{}', '{"x":1}', 'null', '"s"', '1', 'true', '[]', '[{}]' };
for (Integer i = 0; i < types.size(); i++) {
    for (String body : bodies) {
        try {
            System.debug('type ' + i + ' ' + body + ' = ' + JSON.deserialize(body, types[i]));
        } catch (Exception e) {
            System.debug('type ' + i + ' ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
List<Type> lists = new List<Type>{
    List<Comparable>.class, List<Json_Shape>.class, List<Json_Base>.class, Set<Json_Shape>.class,
    Map<String, Comparable>.class, Map<String, Json_Base>.class, List<Json_Abstracts.Named>.class
};
for (Integer i = 0; i < lists.size(); i++) {
    for (String body : new List<String>{ '[]', '[null]', '[{}]', '["s"]', '[1]', '{}', '{"k":null}', '{"k":{}}', 'null' }) {
        try {
            System.debug('list ' + i + ' ' + body + ' = ' + JSON.deserialize(body, lists[i]));
        } catch (Exception e) {
            System.debug('list ' + i + ' ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
