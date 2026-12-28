// JSON.deserialize into a class with a field of an interface or an abstract class
Integer counter = 0;
List<Type> types = new List<Type>{
    Json_Abstracts.OfShape.class, Json_Abstracts.OfBase.class, Json_Abstracts.OfComparable.class
};
for (Type t : types) {
    Integer i = counter++;
    for (String body : new List<String>{ '{}', '{"f":null}', '{"f":{}}', '{"f":{"x":1}}', '{"f":"s"}', '{"f":1}', '{"f":true}', '{"f":[]}', '{"f":[{}]}' }) {
        try {
            JSON.deserialize(body, t);
            System.debug(i + ' ' + body + ' read');
        } catch (Exception e) {
            System.debug(i + ' ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
List<Type> lists = new List<Type>{
    Json_Abstracts.OfShapes.class, Json_Abstracts.OfBases.class, Json_Abstracts.OfComparables.class
};
for (Type t : lists) {
    Integer i = counter++;
    for (String body : new List<String>{ '{}', '{"f":null}', '{"f":[]}', '{"f":[null]}', '{"f":[{}]}', '{"f":[null,{}]}', '{"f":{}}', '{"f":["s"]}' }) {
        try {
            JSON.deserialize(body, t);
            System.debug(i + ' ' + body + ' read');
        } catch (Exception e) {
            System.debug(i + ' ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
Map<Type, List<String>> others = new Map<Type, List<String>>{
    Json_Abstracts.OfInner.class => new List<String>{ '{"f":{}}', '{"g":{}}', '{"f":null,"g":null}' },
    Json_Abstracts.OfMore.class => new List<String>{ '{"s":[{}]}', '{"s":[null]}', '{"m":{}}', '{"m":{"k":null}}', '{"m":{"k":{}}}', '{"t":{}}', '{"nested":[[]]}', '{"nested":[[{}]]}' },
    Json_Abstracts.OfPlatform.class => new List<String>{ '{"q":{}}', '{"s":{}}', '{"c":{}}', '{"b":{}}', '{"i":{}}', '{"it":{}}', '{"h":{}}', '{"z":{}}' },
    Json_Abstracts.OfShape.class => new List<String>{ '{"zz":1,"f":{}}', '{"f":{},"n":"abc"}', '{"n":"abc","f":{}}', '{"f":{', '{"f":{"a":', '{"f":{}', '{"f": {"deep":[1,{"y":2}]}}' }
};
for (Type t : others.keySet()) {
    Integer i = counter++;
    for (String body : others.get(t)) {
        try {
            JSON.deserialize(body, t);
            System.debug(i + ' ' + body + ' read');
        } catch (Exception e) {
            System.debug(i + ' ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
for (String body : new List<String>{ '{"zz":1,"f":{}}', '{"f":{},"zz":1}', '{"f":null}', '{"f":{"zz":1}}' }) {
    try {
        JSON.deserializeStrict(body, Json_Abstracts.OfShape.class);
        System.debug('strict ' + body + ' read');
    } catch (Exception e) {
        System.debug('strict ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
for (String body : new List<String>{ '{}', 'null' }) {
    try {
        System.debug('strict ' + body + ' = ' + JSON.deserializeStrict(body, Json_Shape.class));
    } catch (Exception e) {
        System.debug('strict ' + body + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
