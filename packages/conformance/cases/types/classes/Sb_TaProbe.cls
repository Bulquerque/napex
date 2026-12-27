public class Sb_TaProbe {
    static Set<String> froms = new Set<String>();
    static Set<String> seen = new Set<String>();
    public static List<String> names = new List<String>();

    public static String probe(Object o) {
        froms = new Set<String>();
        String b = 'instanceof';
        b += ' List:';
        b += o instanceof List<Object> ? '1' : '0';
        b += o instanceof List<SObject> ? '1' : '0';
        b += o instanceof List<Account> ? '1' : '0';
        b += o instanceof List<Contact> ? '1' : '0';
        b += o instanceof List<String> ? '1' : '0';
        b += o instanceof List<Id> ? '1' : '0';
        b += o instanceof List<Integer> ? '1' : '0';
        b += o instanceof List<Long> ? '1' : '0';
        b += o instanceof List<Decimal> ? '1' : '0';
        b += o instanceof List<Double> ? '1' : '0';
        b += o instanceof List<Sb_TaTypes.Base> ? '1' : '0';
        b += o instanceof List<Sb_TaTypes.Child> ? '1' : '0';
        b += o instanceof List<Sb_TaTypes.Face> ? '1' : '0';
        b += ' Set:';
        b += o instanceof Set<Object> ? '1' : '0';
        b += o instanceof Set<SObject> ? '1' : '0';
        b += o instanceof Set<Account> ? '1' : '0';
        b += o instanceof Set<Contact> ? '1' : '0';
        b += o instanceof Set<String> ? '1' : '0';
        b += o instanceof Set<Id> ? '1' : '0';
        b += o instanceof Set<Integer> ? '1' : '0';
        b += o instanceof Set<Long> ? '1' : '0';
        b += o instanceof Set<Decimal> ? '1' : '0';
        b += o instanceof Set<Double> ? '1' : '0';
        b += o instanceof Set<Sb_TaTypes.Base> ? '1' : '0';
        b += o instanceof Set<Sb_TaTypes.Child> ? '1' : '0';
        b += o instanceof Set<Sb_TaTypes.Face> ? '1' : '0';
        b += ' Iterable:';
        b += o instanceof Iterable<Object> ? '1' : '0';
        b += o instanceof Iterable<SObject> ? '1' : '0';
        b += o instanceof Iterable<Account> ? '1' : '0';
        b += o instanceof Iterable<Contact> ? '1' : '0';
        b += o instanceof Iterable<String> ? '1' : '0';
        b += o instanceof Iterable<Id> ? '1' : '0';
        b += o instanceof Iterable<Integer> ? '1' : '0';
        b += o instanceof Iterable<Long> ? '1' : '0';
        b += o instanceof Iterable<Decimal> ? '1' : '0';
        b += o instanceof Iterable<Double> ? '1' : '0';
        b += o instanceof Iterable<Sb_TaTypes.Base> ? '1' : '0';
        b += o instanceof Iterable<Sb_TaTypes.Child> ? '1' : '0';
        b += o instanceof Iterable<Sb_TaTypes.Face> ? '1' : '0';
        b += ' Iterator:';
        b += o instanceof Iterator<Object> ? '1' : '0';
        b += o instanceof Iterator<SObject> ? '1' : '0';
        b += o instanceof Iterator<Account> ? '1' : '0';
        b += o instanceof Iterator<Contact> ? '1' : '0';
        b += o instanceof Iterator<String> ? '1' : '0';
        b += o instanceof Iterator<Id> ? '1' : '0';
        b += o instanceof Iterator<Integer> ? '1' : '0';
        b += o instanceof Iterator<Long> ? '1' : '0';
        b += o instanceof Iterator<Decimal> ? '1' : '0';
        b += o instanceof Iterator<Double> ? '1' : '0';
        b += o instanceof Iterator<Sb_TaTypes.Base> ? '1' : '0';
        b += o instanceof Iterator<Sb_TaTypes.Child> ? '1' : '0';
        b += o instanceof Iterator<Sb_TaTypes.Face> ? '1' : '0';
        b += ' Comparator:';
        b += o instanceof Comparator<Object> ? '1' : '0';
        b += o instanceof Comparator<SObject> ? '1' : '0';
        b += o instanceof Comparator<Account> ? '1' : '0';
        b += o instanceof Comparator<Contact> ? '1' : '0';
        b += o instanceof Comparator<String> ? '1' : '0';
        b += o instanceof Comparator<Id> ? '1' : '0';
        b += o instanceof Comparator<Integer> ? '1' : '0';
        b += o instanceof Comparator<Long> ? '1' : '0';
        b += o instanceof Comparator<Decimal> ? '1' : '0';
        b += o instanceof Comparator<Double> ? '1' : '0';
        b += o instanceof Comparator<Sb_TaTypes.Base> ? '1' : '0';
        b += o instanceof Comparator<Sb_TaTypes.Child> ? '1' : '0';
        b += o instanceof Comparator<Sb_TaTypes.Face> ? '1' : '0';
        return b;
    }

    public static String cast(Object o) {
        froms = new Set<String>();
        String b = 'cast';
        b += ' List:';
        try { List<Object> r = (List<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Object>', e); }
        try { List<SObject> r = (List<SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<SObject>', e); }
        try { List<Account> r = (List<Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Account>', e); }
        try { List<Contact> r = (List<Contact>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Contact>', e); }
        try { List<String> r = (List<String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<String>', e); }
        try { List<Id> r = (List<Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Id>', e); }
        try { List<Integer> r = (List<Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Integer>', e); }
        try { List<Long> r = (List<Long>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Long>', e); }
        try { List<Decimal> r = (List<Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Decimal>', e); }
        try { List<Double> r = (List<Double>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Double>', e); }
        try { List<Sb_TaTypes.Base> r = (List<Sb_TaTypes.Base>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Sb_TaTypes.Base>', e); }
        try { List<Sb_TaTypes.Child> r = (List<Sb_TaTypes.Child>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Sb_TaTypes.Child>', e); }
        try { List<Sb_TaTypes.Face> r = (List<Sb_TaTypes.Face>) o; b += '1'; } catch (Exception e) { b += '0'; failed('List<Sb_TaTypes.Face>', e); }
        b += ' Set:';
        try { Set<Object> r = (Set<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Object>', e); }
        try { Set<SObject> r = (Set<SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<SObject>', e); }
        try { Set<Account> r = (Set<Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Account>', e); }
        try { Set<Contact> r = (Set<Contact>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Contact>', e); }
        try { Set<String> r = (Set<String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<String>', e); }
        try { Set<Id> r = (Set<Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Id>', e); }
        try { Set<Integer> r = (Set<Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Integer>', e); }
        try { Set<Long> r = (Set<Long>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Long>', e); }
        try { Set<Decimal> r = (Set<Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Decimal>', e); }
        try { Set<Double> r = (Set<Double>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Double>', e); }
        try { Set<Sb_TaTypes.Base> r = (Set<Sb_TaTypes.Base>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Sb_TaTypes.Base>', e); }
        try { Set<Sb_TaTypes.Child> r = (Set<Sb_TaTypes.Child>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Sb_TaTypes.Child>', e); }
        try { Set<Sb_TaTypes.Face> r = (Set<Sb_TaTypes.Face>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Set<Sb_TaTypes.Face>', e); }
        b += ' Iterable:';
        try { Iterable<Object> r = (Iterable<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Object>', e); }
        try { Iterable<SObject> r = (Iterable<SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<SObject>', e); }
        try { Iterable<Account> r = (Iterable<Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Account>', e); }
        try { Iterable<Contact> r = (Iterable<Contact>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Contact>', e); }
        try { Iterable<String> r = (Iterable<String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<String>', e); }
        try { Iterable<Id> r = (Iterable<Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Id>', e); }
        try { Iterable<Integer> r = (Iterable<Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Integer>', e); }
        try { Iterable<Long> r = (Iterable<Long>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Long>', e); }
        try { Iterable<Decimal> r = (Iterable<Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Decimal>', e); }
        try { Iterable<Double> r = (Iterable<Double>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Double>', e); }
        try { Iterable<Sb_TaTypes.Base> r = (Iterable<Sb_TaTypes.Base>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Sb_TaTypes.Base>', e); }
        try { Iterable<Sb_TaTypes.Child> r = (Iterable<Sb_TaTypes.Child>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Sb_TaTypes.Child>', e); }
        try { Iterable<Sb_TaTypes.Face> r = (Iterable<Sb_TaTypes.Face>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterable<Sb_TaTypes.Face>', e); }
        b += ' Iterator:';
        try { Iterator<Object> r = (Iterator<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Object>', e); }
        try { Iterator<SObject> r = (Iterator<SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<SObject>', e); }
        try { Iterator<Account> r = (Iterator<Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Account>', e); }
        try { Iterator<Contact> r = (Iterator<Contact>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Contact>', e); }
        try { Iterator<String> r = (Iterator<String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<String>', e); }
        try { Iterator<Id> r = (Iterator<Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Id>', e); }
        try { Iterator<Integer> r = (Iterator<Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Integer>', e); }
        try { Iterator<Long> r = (Iterator<Long>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Long>', e); }
        try { Iterator<Decimal> r = (Iterator<Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Decimal>', e); }
        try { Iterator<Double> r = (Iterator<Double>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Double>', e); }
        try { Iterator<Sb_TaTypes.Base> r = (Iterator<Sb_TaTypes.Base>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Sb_TaTypes.Base>', e); }
        try { Iterator<Sb_TaTypes.Child> r = (Iterator<Sb_TaTypes.Child>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Sb_TaTypes.Child>', e); }
        try { Iterator<Sb_TaTypes.Face> r = (Iterator<Sb_TaTypes.Face>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Iterator<Sb_TaTypes.Face>', e); }
        b += ' Comparator:';
        try { Comparator<Object> r = (Comparator<Object>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Object>', e); }
        try { Comparator<SObject> r = (Comparator<SObject>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<SObject>', e); }
        try { Comparator<Account> r = (Comparator<Account>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Account>', e); }
        try { Comparator<Contact> r = (Comparator<Contact>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Contact>', e); }
        try { Comparator<String> r = (Comparator<String>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<String>', e); }
        try { Comparator<Id> r = (Comparator<Id>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Id>', e); }
        try { Comparator<Integer> r = (Comparator<Integer>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Integer>', e); }
        try { Comparator<Long> r = (Comparator<Long>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Long>', e); }
        try { Comparator<Decimal> r = (Comparator<Decimal>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Decimal>', e); }
        try { Comparator<Double> r = (Comparator<Double>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Double>', e); }
        try { Comparator<Sb_TaTypes.Base> r = (Comparator<Sb_TaTypes.Base>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Sb_TaTypes.Base>', e); }
        try { Comparator<Sb_TaTypes.Child> r = (Comparator<Sb_TaTypes.Child>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Sb_TaTypes.Child>', e); }
        try { Comparator<Sb_TaTypes.Face> r = (Comparator<Sb_TaTypes.Face>) o; b += '1'; } catch (Exception e) { b += '0'; failed('Comparator<Sb_TaTypes.Face>', e); }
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
