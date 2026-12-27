// A list held where the element type is a parent or a child of its own.
public class Sb_SObjectToAccount {
    void run() {
        List<SObject> a = new List<SObject>();
        List<Account> b = a;
    }
}
// next class
public class Sb_AccountToSObject {
    void run() {
        List<Account> a = new List<Account>();
        List<SObject> b = a;
    }
}
// next class
public class Sb_ObjectToSObject {
    void run() {
        List<Object> a = new List<Object>();
        List<SObject> b = a;
    }
}
// next class
public class Sb_SObjectToObject {
    void run() {
        List<SObject> a = new List<SObject>();
        List<Object> b = a;
    }
}
// next class
public class Sb_ObjectToAccount {
    void run() {
        List<Object> a = new List<Object>();
        List<Account> b = a;
    }
}
// next class
public class Sb_AccountToObject {
    void run() {
        List<Account> a = new List<Account>();
        List<Object> b = a;
    }
}
// next class
public class Sb_ObjectToString {
    void run() {
        List<Object> a = new List<Object>();
        List<String> b = a;
    }
}
// next class
public class Sb_StringToObject {
    void run() {
        List<String> a = new List<String>();
        List<Object> b = a;
    }
}
// next class
public class Sb_ChildToParent {
    virtual class Parent {}
    class Child extends Parent {}
    void run() {
        List<Child> a = new List<Child>();
        List<Parent> b = a;
    }
}
// next class
public class Sb_ParentToChild {
    virtual class Parent {}
    class Child extends Parent {}
    void run() {
        List<Parent> a = new List<Parent>();
        List<Child> b = a;
    }
}
// next class
public class Sb_NestedLists {
    void run() {
        List<List<Object>> a = new List<List<String>>();
    }
}
