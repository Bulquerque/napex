// Values a class field may start with: null, a narrower number, a subclass, an implementation, a wider declared type and a downcast.
public class FieldNulls {
    String a = null;
    static Integer b = null;
    final List<Account> c = null;
}
// next class
public class FieldWiderNumbers {
    Decimal a = 1;
    Long b = 2;
    Double c = 3L;
    Decimal d = 4.5;
    Object e = 5;
}
// next class
public class FieldSubclass {
    public virtual class Parent {}
    public class Child extends Parent {}
    public interface Named {}
    public class Implementation implements Named {}
    Parent a = new Child();
    static Named b = new Implementation();
    List<Parent> d = new List<Child>();
}
// next class
public class FieldPlatformValues {
    Id a = '001000000000001';
    String b = a;
    SObject c = new Account();
    Datetime d = Date.newInstance(2024, 1, 1);
    Set<Id> e = new Set<Id>();
    Map<Id, SObject> f = new Map<Id, Account>();
    Exception g = new DmlException();
}
// next class
public class FieldQueries {
    Account a = [SELECT Id FROM Account LIMIT 1];
    static List<Account> b = [SELECT Id FROM Account];
    final SObject c = [SELECT Id FROM Account LIMIT 1];
    List<SObject> d = [SELECT Id FROM Account];
    Integer e = [SELECT COUNT() FROM Account];
    List<AggregateResult> f = [SELECT COUNT(Id) total FROM Account];
}
// next class
public class FieldCollections {
    public enum Colour { RED }
    Colour a = Colour.RED;
    String[] b = new List<String>();
    List<String> c = new String[] { 'x' };
    List<Object> d = new List<String>();
    List<SObject> e = new List<Account>();
    List<Account> f = new List<SObject>();
    Map<String, Object> g = new Map<String, String>();
    Iterable<String> h = new List<String>();
    Double i = 4.5;
    Decimal j = true ? 1 : 2.5;
    Account k = (Account) Account.SObjectType.newSObject();
    Object o = 'x';
    Comparable m = null;
    Type n = String.class;
    Blob p = Blob.valueOf('x');
}
