// A collection type written without its element types, a reserved word after a Set or a Map type, and List.add held as a value.
public class Sb_SetClass {
    void run() {
        Type t = Set.class;
    }
}
// next class
public class Sb_MapClass {
    void run() {
        Type t = Map.class;
    }
}
// next class
public class Sb_TypedListClass {
    void run() {
        Type t = List<String>.class;
    }
}
// next class
public class Sb_MapLocal_select {
    void run() {
        Map<String, Integer> select;
    }
}
// next class
public class Sb_SetLocal_select {
    void run() {
        Set<Integer> select = new Set<Integer>();
    }
}
// next class
public class Sb_ListAddValue {
    void run() {
        Object o = new List<Integer>().add(1);
    }
}
