// JSON.deserialize into a user enum: the same edges as case json/115.
class Holder { public Json_GetOnly.Kind level; public Integer after; }
String run(String src, Type t) {
    try {
        Object o = JSON.deserialize(src, t);
        if (o instanceof Holder) { Holder h = (Holder) o; return 'holder ' + h.level + ' ' + h.after; }
        return '' + o;
    } catch (Exception e) { return e.getTypeName() + ': ' + e.getMessage(); }
}
for (String s : new List<String>{ '"ALPHA"', '"alpha"', '"Alpha"', '"aLPHA"', '"nope"', '""', '" ALPHA "', '"ALPHA "', 'null', '0', '1', '4', '99', '-1', '1.5', 'true', 'false', '{}', '{"name":"ALPHA"}', '[]', '["ALPHA"]', 'ALPHA', '' }) {
    System.debug('direct ' + s + ' -> ' + run(s, Json_GetOnly.Kind.class));
    System.debug('member ' + s + ' -> ' + run('{"level":' + s + ',"after":1}', Holder.class));
    System.debug('list ' + s + ' -> ' + run('["BETA",' + s + ']', List<Json_GetOnly.Kind>.class));
    System.debug('map ' + s + ' -> ' + run('{"x":' + s + '}', Map<String, Json_GetOnly.Kind>.class));
}
System.debug(run('{"after":1,"level":"nope"}', Holder.class));
System.debug(run('{"level":"ALPHA","after":"x"}', Holder.class));
System.debug(run('{"after":1, "level": "nope"}', Holder.class));
System.debug(run('{"other":1,"level":"nope"}', Holder.class));
System.debug(run('{"level":1.50}', Holder.class));
System.debug(run('{"level":1e2}', Holder.class));
System.debug(run('{"level":"a b.c-d_1"}', Holder.class));
System.debug(run('["ALPHA","BETA","nope"]', List<Json_GetOnly.Kind>.class));
System.debug(run('["ALPHA", "nope"]', List<Json_GetOnly.Kind>.class));
System.debug(run('["nope"]', List<Json_GetOnly.Kind>.class));
System.debug(run('[null,"nope"]', List<Json_GetOnly.Kind>.class));
System.debug(run('[["nope"]]', List<Json_GetOnly.Kind>.class));
System.debug(run('{"x":"ALPHA","y":"nope"}', Map<String, Json_GetOnly.Kind>.class));
System.debug(run('{"level":"alpha"}', Holder.class));
Holder h = (Holder) JSON.deserialize('{"level":"alpha","after":2}', Holder.class);
System.debug(h.level == Json_GetOnly.Kind.ALPHA);
System.debug(h.level.name() + ' ' + h.level.ordinal());
System.debug(JSON.serialize(h));
System.debug('strict ' + ((Holder) JSON.deserializeStrict('{"level":"ALPHA"}', Holder.class)).level);
try {
    System.debug('strict ' + JSON.deserializeStrict('{"level":"nope"}', Holder.class));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try {
    System.debug('strict direct ' + JSON.deserializeStrict('{"a":1}', Json_GetOnly.Kind.class));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
JSONParser p = JSON.createParser('{"level":"beta"}');
p.nextToken();
System.debug('parser ' + ((Holder) p.readValueAs(Holder.class)).level);
JSONParser q = JSON.createParser('["BETA"]');
q.nextToken();
q.nextToken();
try {
    System.debug('parser direct ' + q.readValueAs(Json_GetOnly.Kind.class));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
