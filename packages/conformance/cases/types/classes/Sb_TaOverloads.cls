public class Sb_TaOverloads {
    static String a(List<Long> p) { return 'List<Long>'; }
    static String a(List<Object> p) { return 'List<Object>'; }
    static String b(List<Long> p) { return 'List<Long>'; }
    static String b(List<Decimal> p) { return 'List<Decimal>'; }
    static String c(List<Long> p) { return 'List<Long>'; }
    static String c(Object p) { return 'Object'; }
    static String d(List<Id> p) { return 'List<Id>'; }
    static String d(List<Object> p) { return 'List<Object>'; }
    static String e(List<Id> p) { return 'List<Id>'; }
    static String e(Object p) { return 'Object'; }
    static String f(Map<Object, Object> p) { return 'Map<Object,Object>'; }
    static String f(Object p) { return 'Object'; }
    static String g(Set<Object> p) { return 'Set<Object>'; }
    static String g(Object p) { return 'Object'; }
    static String h(Iterable<Integer> p) { return 'Iterable<Integer>'; }
    static String h(Object p) { return 'Object'; }

    public static List<String> run() {
        List<Integer> ints = new List<Integer>();
        List<String> texts = new List<String>();
        Map<String, Object> m = new Map<String, Object>();
        Set<String> s = new Set<String>();
        Object o = ints;
        List<Object> objects = (List<Object>) o;
        return new List<String>{
            a(ints), b(ints), c(ints), d(texts), e(texts), f(m), g(s), h(texts), h(ints),
            a(objects), c(o), c(objects)
        };
    }
}
