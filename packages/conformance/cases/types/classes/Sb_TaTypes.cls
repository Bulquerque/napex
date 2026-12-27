public class Sb_TaTypes {
    public interface Face {}
    public virtual class Base {}
    public class Child extends Base implements Face {}
    public virtual class ItAccount implements Iterable<Account> { public Iterator<Account> iterator() { return new List<Account>().iterator(); } }
    public class SubItAccount extends ItAccount {}
    public class ItInteger implements Iterable<Integer> { public Iterator<Integer> iterator() { return new List<Integer>().iterator(); } }
    public class ItChild implements Iterable<Child> { public Iterator<Child> iterator() { return new List<Child>().iterator(); } }
    public class ItObject implements Iterable<Object> { public Iterator<Object> iterator() { return new List<Object>().iterator(); } }
    public class TorAccount implements Iterator<Account> { public Boolean hasNext() { return false; } public Account next() { return null; } }
    public class TorInteger implements Iterator<Integer> { public Boolean hasNext() { return false; } public Integer next() { return null; } }
    public class TorChild implements Iterator<Child> { public Boolean hasNext() { return false; } public Child next() { return null; } }
    public class CmpAccount implements Comparator<Account> { public Integer compare(Account a, Account b) { return 0; } }
    public class CmpSObject implements Comparator<SObject> { public Integer compare(SObject a, SObject b) { return 0; } }
    public class CmpInteger implements Comparator<Integer> { public Integer compare(Integer a, Integer b) { return 0; } }
    public class CmpObject implements Comparator<Object> { public Integer compare(Object a, Object b) { return 0; } }
}
