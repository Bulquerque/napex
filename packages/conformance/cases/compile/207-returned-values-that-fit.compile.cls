// Returns that an org takes.
public class Sb_Ry_00 {
    public Long run() {
        return 1;
    }
}
// next class
public class Sb_Ry_01 {
    public Decimal run() {
        return 1;
    }
}
// next class
public class Sb_Ry_02 {
    public Double run() {
        return 1;
    }
}
// next class
public class Sb_Ry_03 {
    public Double run() {
        return 1L;
    }
}
// next class
public class Sb_Ry_04 {
    public Decimal run() {
        return 1.5;
    }
}
// next class
public class Sb_Ry_05 {
    public Double run(Decimal v) {
        return v;
    }
}
// next class
public class Sb_Ry_06 {
    public Decimal run(Double v) {
        return v;
    }
}
// next class
public class Sb_Ry_07 {
    public Datetime run(Date v) {
        return v;
    }
}
// next class
public class Sb_Ry_08 {
    public String run(Id v) {
        return v;
    }
}
// next class
public class Sb_Ry_09 {
    public Id run(String v) {
        return v;
    }
}
// next class
public class Sb_Ry_10 {
    public Object run(String v) {
        return v;
    }
}
// next class
public class Sb_Ry_11 {
    public Object run(Account v) {
        return v;
    }
}
// next class
public class Sb_Ry_12 {
    public SObject run(Account v) {
        return v;
    }
}
// next class
public class Sb_Ry_13 {
    public List<SObject> run(List<Account> v) {
        return v;
    }
}
// next class
public class Sb_Ry_14 {
    public List<Object> run(List<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Ry_15 {
    public Object run(List<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Ry_16 {
    public Iterable<String> run(List<String> v) {
        return v;
    }
}
// next class
public class Sb_Ry_17 {
    public Iterable<String> run(Set<String> v) {
        return v;
    }
}
// next class
public class Sb_Ry_18 {
    public List<String> run(List<Id> v) {
        return v;
    }
}
// next class
public class Sb_Ry_19 {
    public List<Id> run(List<String> v) {
        return v;
    }
}
// next class
public class Sb_Ry_20 {
    public Map<String,SObject> run(Map<String,Account> v) {
        return v;
    }
}
// next class
public class Sb_Ry_21 {
    public Object run(LoggingLevel v) {
        return v;
    }
}
// next class
public class Sb_Ry_22 {
    public String run() {
        return null;
    }
}
// next class
public class Sb_Ry_23 {
    public Integer run() {
        return null;
    }
}
// next class
public class Sb_Ry_24 {
    public Account run() {
        return null;
    }
}
// next class
public class Sb_Ry_25 {
    public List<String> run() {
        return null;
    }
}
// next class
public class Sb_Ry_26 {
    public LoggingLevel run() {
        return null;
    }
}
// next class
public class Sb_Ry_27 {
    public void run() {
        return;
    }
}
// next class
public class Sb_Ry_28 {
    public String run() {
        throw new CalloutException('a');
    }
}
// next class
public class Sb_Ry_29 {
    public Decimal run() {
        return true ? 1 : 1.5;
    }
}
// next class
public class Sb_Ry_30 {
    public String run() {
        return true ? null : 'a';
    }
}
// next class
public class Sb_Ry_31 {
    public Long run() {
        return true ? 1 : null;
    }
}
// next class
public class Sb_Ry_32 {
    public SObject run(Account a, Contact b) {
        return true ? (SObject) a : b;
    }
}
// next class
public class Sb_Ry_33 {
    public Account run() {
        return [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class Sb_Ry_34 {
    public List<Account> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Ry_35 {
    public SObject run() {
        return [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class Sb_Ry_36 {
    public List<SObject> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Ry_37 {
    public Object run() {
        return [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class Sb_Ry_38 {
    public Integer run() {
        return [SELECT COUNT() FROM Account];
    }
}
// next class
public class Sb_Ry_39 {
    public Long run() {
        return [SELECT COUNT() FROM Account];
    }
}
// next class
public class Sb_Ry_40 {
    public Object run() {
        return [SELECT COUNT() FROM Account];
    }
}
// next class
public class Sb_Ry_41 {
    public AggregateResult run() {
        return [SELECT COUNT(Id) c FROM Account];
    }
}
// next class
public class Sb_Ry_42 {
    public List<AggregateResult> run() {
        return [SELECT COUNT(Id) c FROM Account];
    }
}
// next class
public class Sb_Ry_43 {
    public Iterable<Account> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Ry_44 {
    public List<List<SObject>> run() {
        return [FIND 'abc' RETURNING Account];
    }
}
// next class
public class Sb_Ry_45 {
    public virtual class Base {}
    public class Sub extends Base {}
    public Base run() { return new Sub(); }
}
// next class
public class Sb_Ry_46 {
    public interface Shape {}
    public class Box implements Shape {}
    public Shape run() { return new Box(); }
}
// next class
public class Sb_Ry_47 {
    public interface Shape {}
    public virtual class Box implements Shape {}
    public class Big extends Box {}
    public Shape run() { return new Big(); }
}
// next class
public class Sb_Ry_48 {
    public interface Shape {}
    public Object run(Shape v) { return v; }
}
// next class
public class Sb_Ry_49 {
    enum Colour { RED }
    public Colour run() { return Colour.RED; }
}
// next class
public class Sb_Ry_50 {
    public Exception run() { return new CalloutException('a'); }
}
// next class
public class Sb_Ry_51 {
    public Sb_Ry_51 run() { return this; }
}
// next class
public class Sb_Ry_52 {
    public Integer p {
        get { if (p == null) { p = 1; } return p; }
        set;
    }
    public Decimal q { get { return 1; } }
}
// next class
public class Sb_Ry_53 {
    public class Nested {
        public String text() { return 'a'; }
    }
    public Integer run() { return 1; }
}
// next class
public class Sb_Ry_54 {
    public List<Object> run() { return new List<String>(); }
}
// next class
public class Sb_Ry_55 {
    public Id run() { return '001000000000001AAA'; }
}
// next class
public class Sb_Ry_56 {
    public Sb_Ry_56() { return; }
}
// next class
public class Sb_Ry_57 {
    public Integer p {
        get;
        set { return; }
    }
}
// next class
public class Sb_Ry_58 {
    public class OwnException extends Exception {}
    public Exception run() { return new OwnException(); }
}
// next class
public class Sb_Ry_59 {
    public Object run(List<Account> v) {
        return v;
    }
}
// next class
public class Sb_Ry_60 {
    public List<Account> run(Account[] v) {
        return v;
    }
}
// next class
public class Sb_Ry_61 {
    public Account run(Account[] l) {
        return l[0];
    }
}
// next class
public class Sb_Ry_62 {
    public SObject run(Map<String,Account> m) {
        return m.get('a');
    }
}
// next class
public class Sb_Ry_63 {
    public virtual class Base {}
    public class Sub extends Base {}
    Sub held() { return new Sub(); }
    public Base run() { return held(); }
}
