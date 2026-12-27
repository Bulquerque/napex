// The runtime type an Object shows for an Id or a text, by where the value came from: variables, parameters, returns, casts and conversions.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ');
    }
}
class Holder {
    public Id id;
    public String text;
    public Object anything;
}
String viaId(Id p) { return k(p); }
String viaString(String p) { return k(p); }
Id toId(String p) { return p; }
String toText(Id p) { return p; }
String s15 = '001000000000001';
String s18 = '001000000000001AAA';
Id i = s15;
Id lit = '00300000003T2PGAA0';
System.debug('declared ' + k(i) + ' ' + k(lit));
System.debug('literal ' + k('00300000003T2PGAA0') + ' ' + k(s15));
System.debug('boxed literal id ' + k((Id) s15));
System.debug('param ' + viaId(s15) + ' ' + viaId(i) + ' ' + viaString(i) + ' ' + viaString(s15));
System.debug('return ' + k(toId(s15)) + ' ' + k(toText(i)));
System.debug('valueOf ' + k(Id.valueOf(s15)) + ' ' + k(Id.valueOf(s18)));
System.debug('cast ' + k((Id) s18) + ' ' + k((String) i));
Object textObject = s15;
Object idObject = i;
System.debug('boxed ' + k(textObject) + ' ' + k(idObject));
System.debug('cast of boxed text ' + k((Id) textObject) + ' ' + k((String) textObject));
System.debug('cast of boxed id ' + k((Id) idObject) + ' ' + k((String) idObject) + ' ' + k((Object) idObject));
String fromId = i;
System.debug('string from id ' + k(fromId));
String fromBoxed = (String) idObject;
System.debug('string from boxed id ' + k(fromBoxed));
Id fromText = fromId;
System.debug('id from that string ' + k(fromText));
System.debug('text made ' + k(String.valueOf(i)) + ' ' + k(i + '') + ' ' + k('' + i) + ' ' + k(String.valueOf(idObject)));
System.debug('ternary ' + k(true ? i : null) + ' ' + k(true ? i : lit) + ' ' + k(false ? i : s15) + ' ' + k(true ? i : s15));
Id again = i;
Id reassigned;
reassigned = s18;
System.debug('assigned ' + k(again) + ' ' + k(reassigned));
Holder h = new Holder();
h.id = s15;
h.text = i;
h.anything = i;
System.debug('field ' + k(h.id) + ' ' + k(h.text) + ' ' + k(h.anything));
h.anything = s15;
System.debug('field any text ' + k(h.anything));
Id nothing;
Object oNothing = nothing;
System.debug('null ' + k(nothing) + ' ' + (oNothing == null) + ' ' + (oNothing instanceof Id));
System.debug('instanceof id ' + (idObject instanceof Id) + ' ' + (textObject instanceof Id) + ' ' + (idObject instanceof String) + ' ' + (textObject instanceof String));
System.debug('same ' + (idObject === textObject) + ' ' + (idObject == textObject) + ' ' + idObject.equals(textObject));
System.debug('hash ' + (System.hashCode(idObject) == System.hashCode(textObject)) + ' ' + (System.hashCode(i) == System.hashCode(i + '')));
System.debug('shown ' + idObject + ' ' + String.valueOf(idObject));
try { Integer n = (Integer) idObject; } catch (Exception e) { System.debug(e.getMessage()); }
