// instanceof between two statically known generic types.
public class Sb_Ta132_00 {
    public static void run(List<Integer> v) {
        Boolean b = v instanceof List<Decimal>;
    }
}
// next class
public class Sb_Ta132_01 {
    public static void run(List<Decimal> v) {
        Boolean b = v instanceof List<Integer>;
    }
}
// next class
public class Sb_Ta132_02 {
    public static void run(List<Integer> v) {
        Boolean b = v instanceof List<Long>;
    }
}
// next class
public class Sb_Ta132_03 {
    public static void run(List<Long> v) {
        Boolean b = v instanceof List<Double>;
    }
}
// next class
public class Sb_Ta132_04 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof List<SObject>;
    }
}
// next class
public class Sb_Ta132_05 {
    public static void run(List<SObject> v) {
        Boolean b = v instanceof List<Account>;
    }
}
// next class
public class Sb_Ta132_06 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof List<Object>;
    }
}
// next class
public class Sb_Ta132_07 {
    public static void run(List<Object> v) {
        Boolean b = v instanceof List<Account>;
    }
}
// next class
public class Sb_Ta132_08 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof List<Contact>;
    }
}
// next class
public class Sb_Ta132_09 {
    public static void run(List<String> v) {
        Boolean b = v instanceof List<Integer>;
    }
}
// next class
public class Sb_Ta132_10 {
    public static void run(List<String> v) {
        Boolean b = v instanceof List<Id>;
    }
}
// next class
public class Sb_Ta132_11 {
    public static void run(List<Id> v) {
        Boolean b = v instanceof List<String>;
    }
}
// next class
public class Sb_Ta132_12 {
    public static void run(Set<Integer> v) {
        Boolean b = v instanceof Set<Decimal>;
    }
}
// next class
public class Sb_Ta132_13 {
    public static void run(Set<Account> v) {
        Boolean b = v instanceof Set<SObject>;
    }
}
// next class
public class Sb_Ta132_14 {
    public static void run(Set<SObject> v) {
        Boolean b = v instanceof Set<Account>;
    }
}
// next class
public class Sb_Ta132_15 {
    public static void run(Set<String> v) {
        Boolean b = v instanceof Set<Object>;
    }
}
// next class
public class Sb_Ta132_16 {
    public static void run(Set<Id> v) {
        Boolean b = v instanceof Set<String>;
    }
}
// next class
public class Sb_Ta132_17 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_18 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof Iterable<SObject>;
    }
}
// next class
public class Sb_Ta132_19 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof Iterable<Object>;
    }
}
// next class
public class Sb_Ta132_20 {
    public static void run(List<SObject> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_21 {
    public static void run(List<Integer> v) {
        Boolean b = v instanceof Iterable<Decimal>;
    }
}
// next class
public class Sb_Ta132_22 {
    public static void run(Set<Account> v) {
        Boolean b = v instanceof Iterable<SObject>;
    }
}
// next class
public class Sb_Ta132_23 {
    public static void run(Set<Integer> v) {
        Boolean b = v instanceof Iterable<Decimal>;
    }
}
// next class
public class Sb_Ta132_24 {
    public static void run(Set<String> v) {
        Boolean b = v instanceof Iterable<Id>;
    }
}
// next class
public class Sb_Ta132_25 {
    public static void run(List<String> v) {
        Boolean b = v instanceof Iterable<Integer>;
    }
}
// next class
public class Sb_Ta132_26 {
    public static void run(Iterable<Account> v) {
        Boolean b = v instanceof Iterable<SObject>;
    }
}
// next class
public class Sb_Ta132_27 {
    public static void run(Iterable<SObject> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_28 {
    public static void run(Iterable<Account> v) {
        Boolean b = v instanceof List<Account>;
    }
}
// next class
public class Sb_Ta132_29 {
    public static void run(Iterator<Account> v) {
        Boolean b = v instanceof Iterator<SObject>;
    }
}
// next class
public class Sb_Ta132_30 {
    public static void run(Iterator<Account> v) {
        Boolean b = v instanceof Iterator<Object>;
    }
}
// next class
public class Sb_Ta132_31 {
    public static void run(Iterator<SObject> v) {
        Boolean b = v instanceof Iterator<Account>;
    }
}
// next class
public class Sb_Ta132_32 {
    public static void run(Iterator<Integer> v) {
        Boolean b = v instanceof Iterator<Decimal>;
    }
}
// next class
public class Sb_Ta132_33 {
    public static void run(Iterator<String> v) {
        Boolean b = v instanceof Iterator<Integer>;
    }
}
// next class
public class Sb_Ta132_34 {
    public static void run(Map<String, Account> v) {
        Boolean b = v instanceof Map<String, SObject>;
    }
}
// next class
public class Sb_Ta132_35 {
    public static void run(Map<String, SObject> v) {
        Boolean b = v instanceof Map<String, Account>;
    }
}
// next class
public class Sb_Ta132_36 {
    public static void run(Map<String, Integer> v) {
        Boolean b = v instanceof Map<String, Decimal>;
    }
}
// next class
public class Sb_Ta132_37 {
    public static void run(Map<Id, Account> v) {
        Boolean b = v instanceof Map<String, Account>;
    }
}
// next class
public class Sb_Ta132_38 {
    public static void run(Map<String, String> v) {
        Boolean b = v instanceof Map<String, Object>;
    }
}
// next class
public class Sb_Ta132_39 {
    public static void run(Comparator<SObject> v) {
        Boolean b = v instanceof Comparator<Account>;
    }
}
// next class
public class Sb_Ta132_40 {
    public static void run(Comparator<Account> v) {
        Boolean b = v instanceof Comparator<SObject>;
    }
}
// next class
public class Sb_Ta132_41 {
    public static void run(Comparator<Integer> v) {
        Boolean b = v instanceof Comparator<Decimal>;
    }
}
// next class
public class Sb_Ta132_42 {
    public static void run(List<List<Account>> v) {
        Boolean b = v instanceof List<List<SObject>>;
    }
}
// next class
public class Sb_Ta132_43 {
    public static void run(List<List<Integer>> v) {
        Boolean b = v instanceof List<Iterable<Decimal>>;
    }
}
// next class
public class Sb_Ta132_44 {
    public static void run(Object v) {
        Boolean b = v instanceof Iterable<Object>;
    }
}
// next class
public class Sb_Ta132_45 {
    public static void run(List<SObject> v) {
        Boolean b = v instanceof List<Object>;
    }
}
// next class
public class Sb_Ta132_46 {
    public static void run(List<Integer> v) {
        Boolean b = v instanceof List<Object>;
    }
}
// next class
public class Sb_Ta132_47 {
    public static void run(List<String> v) {
        Boolean b = v instanceof List<Object>;
    }
}
// next class
public class Sb_Ta132_48 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof List<Account>;
    }
}
// next class
public class Sb_Ta132_49 {
    public static void run(Set<Account> v) {
        Boolean b = v instanceof Set<Account>;
    }
}
// next class
public class Sb_Ta132_50 {
    public static void run(Set<Account> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_51 {
    public static void run(List<SObject> v) {
        Boolean b = v instanceof Iterable<SObject>;
    }
}
// next class
public class Sb_Ta132_52 {
    public static void run(List<Integer> v) {
        Boolean b = v instanceof Iterable<Object>;
    }
}
// next class
public class Sb_Ta132_53 {
    public static void run(List<String> v) {
        Boolean b = v instanceof Iterable<String>;
    }
}
// next class
public class Sb_Ta132_54 {
    public static void run(List<Decimal> v) {
        Boolean b = v instanceof List<Double>;
    }
}
// next class
public class Sb_Ta132_55 {
    public static void run(List<Double> v) {
        Boolean b = v instanceof List<Decimal>;
    }
}
// next class
public class Sb_Ta132_56 {
    public static void run(Iterator<Account> v) {
        Boolean b = v instanceof Iterator<Account>;
    }
}
// next class
public class Sb_Ta132_57 {
    public static void run(Comparator<Account> v) {
        Boolean b = v instanceof Comparator<Account>;
    }
}
// next class
public class Sb_Ta132_58 {
    public static void run(Iterable<Account> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_59 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof Set<Account>;
    }
}
// next class
public class Sb_Ta132_60 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof Iterator<Account>;
    }
}
// next class
public class Sb_Ta132_61 {
    public static void run(Map<String, Account> v) {
        Boolean b = v instanceof Map<String, Object>;
    }
}
// next class
public class Sb_Ta132_62 {
    public static void run(Map<String, Account> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_63 {
    public static void run(Map<String, List<Account>> v) {
        Boolean b = v instanceof Map<String, List<SObject>>;
    }
}
// next class
public class Sb_Ta132_64 {
    public static void run(Map<Id, Account> v) {
        Boolean b = v instanceof Map<String, SObject>;
    }
}
// next class
public class Sb_Ta132_65 {
    public static void run(List<Object> v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_66 {
    public static void run(Iterable<Object> v) {
        Boolean b = v instanceof Iterable<SObject>;
    }
}
// next class
public class Sb_Ta132_67 {
    public static void run(Iterable<Integer> v) {
        Boolean b = v instanceof Iterable<Decimal>;
    }
}
// next class
public class Sb_Ta132_68 {
    public static void run(List<List<Account>> v) {
        Boolean b = v instanceof List<List<Contact>>;
    }
}
// next class
public class Sb_Ta132_69 {
    public static void run(List<List<Account>> v) {
        Boolean b = v instanceof List<List<Object>>;
    }
}
// next class
public class Sb_Ta132_70 {
    public static void run(List<Account> v) {
        Boolean b = v instanceof Object;
    }
}
// next class
public class Sb_Ta132_71 {
    public static void run(Iterator<Integer> v) {
        Boolean b = v instanceof List<Integer>;
    }
}
// next class
public class Sb_Ta132_U0 {
    public class It implements Iterable<Account> { public Iterator<Account> iterator() { return null; } }
    public void run(It v) {
        Boolean b = v instanceof Iterable<Account>;
    }
}
// next class
public class Sb_Ta132_U1 {
    public class It implements Iterable<Account> { public Iterator<Account> iterator() { return null; } }
    public void run(It v) {
        Boolean b = v instanceof Iterable<SObject>;
    }
}
// next class
public class Sb_Ta132_U2 {
    public class It implements Iterable<Account> { public Iterator<Account> iterator() { return null; } }
    public void run(It v) {
        Boolean b = v instanceof Iterable<Object>;
    }
}
// next class
public class Sb_Ta132_U3 {
    public class It implements Iterable<Account> { public Iterator<Account> iterator() { return null; } }
    public void run(It v) {
        Boolean b = v instanceof Iterable<Contact>;
    }
}
// next class
public class Sb_Ta132_U4 {
    public class It implements Iterable<Account> { public Iterator<Account> iterator() { return null; } }
    public void run(It v) {
        Boolean b = v instanceof List<Account>;
    }
}
// next class
public class Sb_Ta132_U5 {
    public class Cmp implements Comparator<Account> { public Integer compare(Account a, Account b) { return 0; } }
    public void run(Cmp v) {
        Boolean b = v instanceof Comparator<Account>;
    }
}
// next class
public class Sb_Ta132_U6 {
    public class Cmp implements Comparator<Account> { public Integer compare(Account a, Account b) { return 0; } }
    public void run(Cmp v) {
        Boolean b = v instanceof Comparator<SObject>;
    }
}
