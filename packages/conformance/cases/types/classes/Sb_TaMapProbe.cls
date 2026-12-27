public class Sb_TaMapProbe {
    static Set<String> froms = new Set<String>();
    static Set<String> seen = new Set<String>();
    public static List<String> names = new List<String>();

    public static String probe(Object o) {
        froms = new Set<String>();
        String b = 'instanceof';
        b += ' Object:';
        b += o instanceof Map<Object, Object> ? '1' : '0';
        b += o instanceof Map<Object, SObject> ? '1' : '0';
        b += o instanceof Map<Object, Account> ? '1' : '0';
        b += o instanceof Map<Object, String> ? '1' : '0';
        b += o instanceof Map<Object, Id> ? '1' : '0';
        b += o instanceof Map<Object, Integer> ? '1' : '0';
        b += o instanceof Map<Object, Decimal> ? '1' : '0';
        b += ' SObject:';
        b += o instanceof Map<SObject, Object> ? '1' : '0';
        b += o instanceof Map<SObject, SObject> ? '1' : '0';
        b += o instanceof Map<SObject, Account> ? '1' : '0';
        b += o instanceof Map<SObject, String> ? '1' : '0';
        b += o instanceof Map<SObject, Id> ? '1' : '0';
        b += o instanceof Map<SObject, Integer> ? '1' : '0';
        b += o instanceof Map<SObject, Decimal> ? '1' : '0';
        b += ' Account:';
        b += o instanceof Map<Account, Object> ? '1' : '0';
        b += o instanceof Map<Account, SObject> ? '1' : '0';
        b += o instanceof Map<Account, Account> ? '1' : '0';
        b += o instanceof Map<Account, String> ? '1' : '0';
        b += o instanceof Map<Account, Id> ? '1' : '0';
        b += o instanceof Map<Account, Integer> ? '1' : '0';
        b += o instanceof Map<Account, Decimal> ? '1' : '0';
        b += ' String:';
        b += o instanceof Map<String, Object> ? '1' : '0';
        b += o instanceof Map<String, SObject> ? '1' : '0';
        b += o instanceof Map<String, Account> ? '1' : '0';
        b += o instanceof Map<String, String> ? '1' : '0';
        b += o instanceof Map<String, Id> ? '1' : '0';
        b += o instanceof Map<String, Integer> ? '1' : '0';
        b += o instanceof Map<String, Decimal> ? '1' : '0';
        b += ' Id:';
        b += o instanceof Map<Id, Object> ? '1' : '0';
        b += o instanceof Map<Id, SObject> ? '1' : '0';
        b += o instanceof Map<Id, Account> ? '1' : '0';
        b += o instanceof Map<Id, String> ? '1' : '0';
        b += o instanceof Map<Id, Id> ? '1' : '0';
        b += o instanceof Map<Id, Integer> ? '1' : '0';
        b += o instanceof Map<Id, Decimal> ? '1' : '0';
        b += ' Integer:';
        b += o instanceof Map<Integer, Object> ? '1' : '0';
        b += o instanceof Map<Integer, SObject> ? '1' : '0';
        b += o instanceof Map<Integer, Account> ? '1' : '0';
        b += o instanceof Map<Integer, String> ? '1' : '0';
        b += o instanceof Map<Integer, Id> ? '1' : '0';
        b += o instanceof Map<Integer, Integer> ? '1' : '0';
        b += o instanceof Map<Integer, Decimal> ? '1' : '0';
        b += ' Long:';
        b += o instanceof Map<Long, Object> ? '1' : '0';
        b += o instanceof Map<Long, SObject> ? '1' : '0';
        b += o instanceof Map<Long, Account> ? '1' : '0';
        b += o instanceof Map<Long, String> ? '1' : '0';
        b += o instanceof Map<Long, Id> ? '1' : '0';
        b += o instanceof Map<Long, Integer> ? '1' : '0';
        b += o instanceof Map<Long, Decimal> ? '1' : '0';
        b += ' Decimal:';
        b += o instanceof Map<Decimal, Object> ? '1' : '0';
        b += o instanceof Map<Decimal, SObject> ? '1' : '0';
        b += o instanceof Map<Decimal, Account> ? '1' : '0';
        b += o instanceof Map<Decimal, String> ? '1' : '0';
        b += o instanceof Map<Decimal, Id> ? '1' : '0';
        b += o instanceof Map<Decimal, Integer> ? '1' : '0';
        b += o instanceof Map<Decimal, Decimal> ? '1' : '0';
        return b;
    }

    public static String cast(Object o) {
        froms = new Set<String>();
        String b = 'cast';
        b += ' Object:';
        try { Map<Object, Object> r = (Map<Object, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, Object>', e); }
        try { Map<Object, SObject> r = (Map<Object, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, SObject>', e); }
        try { Map<Object, Account> r = (Map<Object, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, Account>', e); }
        try { Map<Object, String> r = (Map<Object, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, String>', e); }
        try { Map<Object, Id> r = (Map<Object, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, Id>', e); }
        try { Map<Object, Integer> r = (Map<Object, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, Integer>', e); }
        try { Map<Object, Decimal> r = (Map<Object, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Object, Decimal>', e); }
        b += ' SObject:';
        try { Map<SObject, Object> r = (Map<SObject, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, Object>', e); }
        try { Map<SObject, SObject> r = (Map<SObject, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, SObject>', e); }
        try { Map<SObject, Account> r = (Map<SObject, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, Account>', e); }
        try { Map<SObject, String> r = (Map<SObject, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, String>', e); }
        try { Map<SObject, Id> r = (Map<SObject, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, Id>', e); }
        try { Map<SObject, Integer> r = (Map<SObject, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, Integer>', e); }
        try { Map<SObject, Decimal> r = (Map<SObject, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<SObject, Decimal>', e); }
        b += ' Account:';
        try { Map<Account, Object> r = (Map<Account, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, Object>', e); }
        try { Map<Account, SObject> r = (Map<Account, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, SObject>', e); }
        try { Map<Account, Account> r = (Map<Account, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, Account>', e); }
        try { Map<Account, String> r = (Map<Account, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, String>', e); }
        try { Map<Account, Id> r = (Map<Account, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, Id>', e); }
        try { Map<Account, Integer> r = (Map<Account, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, Integer>', e); }
        try { Map<Account, Decimal> r = (Map<Account, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Account, Decimal>', e); }
        b += ' String:';
        try { Map<String, Object> r = (Map<String, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Object>', e); }
        try { Map<String, SObject> r = (Map<String, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, SObject>', e); }
        try { Map<String, Account> r = (Map<String, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Account>', e); }
        try { Map<String, String> r = (Map<String, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, String>', e); }
        try { Map<String, Id> r = (Map<String, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Id>', e); }
        try { Map<String, Integer> r = (Map<String, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Integer>', e); }
        try { Map<String, Decimal> r = (Map<String, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<String, Decimal>', e); }
        b += ' Id:';
        try { Map<Id, Object> r = (Map<Id, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Object>', e); }
        try { Map<Id, SObject> r = (Map<Id, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, SObject>', e); }
        try { Map<Id, Account> r = (Map<Id, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Account>', e); }
        try { Map<Id, String> r = (Map<Id, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, String>', e); }
        try { Map<Id, Id> r = (Map<Id, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Id>', e); }
        try { Map<Id, Integer> r = (Map<Id, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Integer>', e); }
        try { Map<Id, Decimal> r = (Map<Id, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Id, Decimal>', e); }
        b += ' Integer:';
        try { Map<Integer, Object> r = (Map<Integer, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, Object>', e); }
        try { Map<Integer, SObject> r = (Map<Integer, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, SObject>', e); }
        try { Map<Integer, Account> r = (Map<Integer, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, Account>', e); }
        try { Map<Integer, String> r = (Map<Integer, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, String>', e); }
        try { Map<Integer, Id> r = (Map<Integer, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, Id>', e); }
        try { Map<Integer, Integer> r = (Map<Integer, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, Integer>', e); }
        try { Map<Integer, Decimal> r = (Map<Integer, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Integer, Decimal>', e); }
        b += ' Long:';
        try { Map<Long, Object> r = (Map<Long, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, Object>', e); }
        try { Map<Long, SObject> r = (Map<Long, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, SObject>', e); }
        try { Map<Long, Account> r = (Map<Long, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, Account>', e); }
        try { Map<Long, String> r = (Map<Long, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, String>', e); }
        try { Map<Long, Id> r = (Map<Long, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, Id>', e); }
        try { Map<Long, Integer> r = (Map<Long, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, Integer>', e); }
        try { Map<Long, Decimal> r = (Map<Long, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Long, Decimal>', e); }
        b += ' Decimal:';
        try { Map<Decimal, Object> r = (Map<Decimal, Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, Object>', e); }
        try { Map<Decimal, SObject> r = (Map<Decimal, SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, SObject>', e); }
        try { Map<Decimal, Account> r = (Map<Decimal, Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, Account>', e); }
        try { Map<Decimal, String> r = (Map<Decimal, String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, String>', e); }
        try { Map<Decimal, Id> r = (Map<Decimal, Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, Id>', e); }
        try { Map<Decimal, Integer> r = (Map<Decimal, Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, Integer>', e); }
        try { Map<Decimal, Decimal> r = (Map<Decimal, Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Map<Decimal, Decimal>', e); }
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
