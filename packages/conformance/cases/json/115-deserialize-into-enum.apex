// JSON.deserialize into the native enum LoggingLevel: letter cases, unknown and empty text, other JSON values, as a member, list element and map value.
class Holder { public LoggingLevel level; public Integer after; }
String run(String src, Type t) {
    try {
        Object o = JSON.deserialize(src, t);
        if (o instanceof Holder) { Holder h = (Holder) o; return 'holder ' + h.level + ' ' + h.after; }
        return '' + o;
    } catch (Exception e) { return e.getTypeName() + ': ' + e.getMessage(); }
}
for (String s : new List<String>{ '"ERROR"', '"error"', '"Error"', '"eRROR"', '"nope"', '""', '" ERROR "', '"ERROR "', 'null', '0', '1', '4', '99', '-1', '1.5', 'true', 'false', '{}', '{"name":"ERROR"}', '[]', '["ERROR"]', 'ERROR', '' }) {
    System.debug('direct ' + s + ' -> ' + run(s, LoggingLevel.class));
    System.debug('member ' + s + ' -> ' + run('{"level":' + s + ',"after":1}', Holder.class));
    System.debug('list ' + s + ' -> ' + run('["WARN",' + s + ']', List<LoggingLevel>.class));
    System.debug('map ' + s + ' -> ' + run('{"x":' + s + '}', Map<String, LoggingLevel>.class));
}
System.debug(run('{"after":1,"level":"nope"}', Holder.class));
System.debug(run('{"level":"ERROR","after":"x"}', Holder.class));
System.debug(run('{"after":1, "level": "nope"}', Holder.class));
System.debug(run('{"other":1,"level":"nope"}', Holder.class));
System.debug(run('{"level":1.50}', Holder.class));
System.debug(run('{"level":1e2}', Holder.class));
System.debug(run('{"level":"a b.c-d_1"}', Holder.class));
System.debug(run('["ERROR","WARN","nope"]', List<LoggingLevel>.class));
System.debug(run('["ERROR", "nope"]', List<LoggingLevel>.class));
System.debug(run('["nope"]', List<LoggingLevel>.class));
System.debug(run('[null,"nope"]', List<LoggingLevel>.class));
System.debug(run('[["nope"]]', List<LoggingLevel>.class));
System.debug(run('{"x":"ERROR","y":"nope"}', Map<String, LoggingLevel>.class));
System.debug(run('{"level":"error"}', Holder.class));
Holder h = (Holder) JSON.deserialize('{"level":"error","after":2}', Holder.class);
System.debug(h.level == LoggingLevel.ERROR);
System.debug(h.level.name() + ' ' + h.level.ordinal());
System.debug(JSON.serialize(h));
System.debug('strict ' + ((Holder) JSON.deserializeStrict('{"level":"ERROR"}', Holder.class)).level);
try {
    System.debug('strict ' + JSON.deserializeStrict('{"level":"nope"}', Holder.class));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try {
    System.debug('strict direct ' + JSON.deserializeStrict('{"a":1}', LoggingLevel.class));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
JSONParser p = JSON.createParser('{"level":"warn"}');
p.nextToken();
System.debug('parser ' + ((Holder) p.readValueAs(Holder.class)).level);
JSONParser q = JSON.createParser('["WARN"]');
q.nextToken();
q.nextToken();
try {
    System.debug('parser direct ' + q.readValueAs(LoggingLevel.class));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug(run('{"level":"a\\"b"}', Holder.class));
System.debug(run('{"level":"a\\\\b"}', Holder.class));
System.debug(run('{"level":"\\u0045RROR"}', Holder.class));
System.debug(run('{"after":1,"level":"a\\tb"}', Holder.class));
System.debug(run('["warn","ERROR","Warn"]', Set<LoggingLevel>.class));
try { System.debug('strict ' + JSON.deserializeStrict('{}', LoggingLevel.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug('strict ' + JSON.deserializeStrict('{"b":1,"a":2}', LoggingLevel.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug('strict ' + JSON.deserializeStrict('null', LoggingLevel.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug('strict ' + JSON.deserializeStrict('"ERROR"', LoggingLevel.class)); } catch (Exception e) { System.debug(e.getMessage()); }
try { System.debug('strict ' + JSON.deserializeStrict('[]', LoggingLevel.class)); } catch (Exception e) { System.debug(e.getMessage()); }
