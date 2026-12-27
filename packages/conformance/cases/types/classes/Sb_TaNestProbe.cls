public class Sb_TaNestProbe {
    static Set<String> froms = new Set<String>();
    static Set<String> seen = new Set<String>();
    public static List<String> names = new List<String>();

    public static String probe(Object o) {
        froms = new Set<String>();
        String b = 'instanceof';
        b += ' List:';
        b += o instanceof List<Object> ? '1' : '0';
        b += o instanceof List<List<Object>> ? '1' : '0';
        b += o instanceof List<List<SObject>> ? '1' : '0';
        b += o instanceof List<List<Account>> ? '1' : '0';
        b += o instanceof List<List<Integer>> ? '1' : '0';
        b += o instanceof List<List<Decimal>> ? '1' : '0';
        b += o instanceof List<Set<Object>> ? '1' : '0';
        b += o instanceof List<Set<Integer>> ? '1' : '0';
        b += o instanceof List<Set<Decimal>> ? '1' : '0';
        b += o instanceof List<Iterable<Object>> ? '1' : '0';
        b += o instanceof List<Iterable<SObject>> ? '1' : '0';
        b += o instanceof List<Iterable<Decimal>> ? '1' : '0';
        b += o instanceof List<Map<String, SObject>> ? '1' : '0';
        b += o instanceof List<Map<String, Account>> ? '1' : '0';
        b += ' Set:';
        b += o instanceof Set<Object> ? '1' : '0';
        b += o instanceof Set<List<Object>> ? '1' : '0';
        b += o instanceof Set<List<SObject>> ? '1' : '0';
        b += o instanceof Set<List<Account>> ? '1' : '0';
        b += o instanceof Set<List<Integer>> ? '1' : '0';
        b += o instanceof Set<List<Decimal>> ? '1' : '0';
        b += ' Iterable:';
        b += o instanceof Iterable<Object> ? '1' : '0';
        b += o instanceof Iterable<List<Object>> ? '1' : '0';
        b += o instanceof Iterable<List<SObject>> ? '1' : '0';
        b += o instanceof Iterable<List<Account>> ? '1' : '0';
        b += o instanceof Iterable<List<Decimal>> ? '1' : '0';
        b += o instanceof Iterable<Set<Object>> ? '1' : '0';
        b += o instanceof Iterable<Set<Decimal>> ? '1' : '0';
        b += o instanceof Iterable<Iterable<SObject>> ? '1' : '0';
        b += o instanceof Iterable<Iterable<Account>> ? '1' : '0';
        b += o instanceof Iterable<Map<String, SObject>> ? '1' : '0';
        b += ' Iterator:';
        b += o instanceof Iterator<Object> ? '1' : '0';
        b += o instanceof Iterator<List<Object>> ? '1' : '0';
        b += o instanceof Iterator<List<SObject>> ? '1' : '0';
        b += o instanceof Iterator<List<Account>> ? '1' : '0';
        b += o instanceof Iterator<List<Decimal>> ? '1' : '0';
        b += o instanceof Iterator<Iterable<Account>> ? '1' : '0';
        b += ' Map:';
        b += o instanceof Map<String, List<Object>> ? '1' : '0';
        b += o instanceof Map<String, List<SObject>> ? '1' : '0';
        b += o instanceof Map<String, List<Decimal>> ? '1' : '0';
        b += o instanceof Map<String, Iterable<Integer>> ? '1' : '0';
        b += o instanceof Map<String, Iterable<Object>> ? '1' : '0';
        b += o instanceof Map<String, Set<Integer>> ? '1' : '0';
        b += o instanceof Map<String, Set<Decimal>> ? '1' : '0';
        b += o instanceof Map<String, Object> ? '1' : '0';
        b += o instanceof Map<Id, Iterable<SObject>> ? '1' : '0';
        b += o instanceof Map<Id, Object> ? '1' : '0';
        return b;
    }

    public static String cast(Object o) {
        froms = new Set<String>();
        String b = 'cast';
        b += ' List:';
        try { List<Object> r = (List<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Object>', e); }
        try { List<List<Object>> r = (List<List<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<List<Object>>', e); }
        try { List<List<SObject>> r = (List<List<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<List<SObject>>', e); }
        try { List<List<Account>> r = (List<List<Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<List<Account>>', e); }
        try { List<List<Integer>> r = (List<List<Integer>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<List<Integer>>', e); }
        try { List<List<Decimal>> r = (List<List<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<List<Decimal>>', e); }
        try { List<Set<Object>> r = (List<Set<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Set<Object>>', e); }
        try { List<Set<Integer>> r = (List<Set<Integer>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Set<Integer>>', e); }
        try { List<Set<Decimal>> r = (List<Set<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Set<Decimal>>', e); }
        try { List<Iterable<Object>> r = (List<Iterable<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Iterable<Object>>', e); }
        try { List<Iterable<SObject>> r = (List<Iterable<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Iterable<SObject>>', e); }
        try { List<Iterable<Decimal>> r = (List<Iterable<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Iterable<Decimal>>', e); }
        try { List<Map<String, SObject>> r = (List<Map<String, SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Map<String, SObject>>', e); }
        try { List<Map<String, Account>> r = (List<Map<String, Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Map<String, Account>>', e); }
        b += ' Set:';
        try { Set<Object> r = (Set<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Object>', e); }
        try { Set<List<Object>> r = (Set<List<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<List<Object>>', e); }
        try { Set<List<SObject>> r = (Set<List<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<List<SObject>>', e); }
        try { Set<List<Account>> r = (Set<List<Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<List<Account>>', e); }
        try { Set<List<Integer>> r = (Set<List<Integer>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<List<Integer>>', e); }
        try { Set<List<Decimal>> r = (Set<List<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<List<Decimal>>', e); }
        b += ' Iterable:';
        try { Iterable<Object> r = (Iterable<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Object>', e); }
        try { Iterable<List<Object>> r = (Iterable<List<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<List<Object>>', e); }
        try { Iterable<List<SObject>> r = (Iterable<List<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<List<SObject>>', e); }
        try { Iterable<List<Account>> r = (Iterable<List<Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<List<Account>>', e); }
        try { Iterable<List<Decimal>> r = (Iterable<List<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<List<Decimal>>', e); }
        try { Iterable<Set<Object>> r = (Iterable<Set<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Set<Object>>', e); }
        try { Iterable<Set<Decimal>> r = (Iterable<Set<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Set<Decimal>>', e); }
        try { Iterable<Iterable<SObject>> r = (Iterable<Iterable<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Iterable<SObject>>', e); }
        try { Iterable<Iterable<Account>> r = (Iterable<Iterable<Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Iterable<Account>>', e); }
        try { Iterable<Map<String, SObject>> r = (Iterable<Map<String, SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Map<String, SObject>>', e); }
        b += ' Iterator:';
        try { Iterator<Object> r = (Iterator<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Object>', e); }
        try { Iterator<List<Object>> r = (Iterator<List<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<List<Object>>', e); }
        try { Iterator<List<SObject>> r = (Iterator<List<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<List<SObject>>', e); }
        try { Iterator<List<Account>> r = (Iterator<List<Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<List<Account>>', e); }
        try { Iterator<List<Decimal>> r = (Iterator<List<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<List<Decimal>>', e); }
        try { Iterator<Iterable<Account>> r = (Iterator<Iterable<Account>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Iterable<Account>>', e); }
        b += ' Map:';
        try { Map<String, List<Object>> r = (Map<String, List<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, List<Object>>', e); }
        try { Map<String, List<SObject>> r = (Map<String, List<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, List<SObject>>', e); }
        try { Map<String, List<Decimal>> r = (Map<String, List<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, List<Decimal>>', e); }
        try { Map<String, Iterable<Integer>> r = (Map<String, Iterable<Integer>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Iterable<Integer>>', e); }
        try { Map<String, Iterable<Object>> r = (Map<String, Iterable<Object>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Iterable<Object>>', e); }
        try { Map<String, Set<Integer>> r = (Map<String, Set<Integer>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Set<Integer>>', e); }
        try { Map<String, Set<Decimal>> r = (Map<String, Set<Decimal>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Set<Decimal>>', e); }
        try { Map<String, Object> r = (Map<String, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Object>', e); }
        try { Map<Id, Iterable<SObject>> r = (Map<Id, Iterable<SObject>>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Iterable<SObject>>', e); }
        try { Map<Id, Object> r = (Map<Id, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Object>', e); }
        return b + ' from ' + String.join(new List<String>(froms), ' and ');
    }

    static void failed(String target, Exception e) {
        String m = e.getMessage();
        String start = 'Invalid conversion from runtime type ';
        if (e.getTypeName() != 'System.TypeException' || !m.startsWith(start)) {
            froms.add(e.getTypeName() + ': ' + m);
            return;
        }
        froms.add(m.substring(start.length(), m.indexOf(' to ')));
        String printed = target + ' is printed ' + m.substring(m.indexOf(' to ') + 4);
        if (!seen.contains(printed)) {
            seen.add(printed);
            names.add(printed);
        }
    }
}
