public class Json_Abstracts {
    public interface Named {
    }
    public virtual class Plain implements Named {
        public Integer x;
    }
    public abstract class Base {
        public Integer x;
    }
    public class OfShape {
        public Json_Shape f;
        public Integer n;
    }
    public class OfShapes {
        public List<Json_Shape> f;
    }
    public class OfBase {
        public Json_Base f;
    }
    public class OfBases {
        public List<Json_Base> f;
    }
    public class OfComparable {
        public Comparable f;
    }
    public class OfComparables {
        public List<Comparable> f;
    }
    public class OfInner {
        public Named f;
        public Base g;
    }
    public class OfMore {
        public Set<Comparable> s;
        public Map<String, Json_Shape> m;
        public transient Json_Shape t;
        public List<List<Json_Base>> nested;
    }
    public class OfPlatform {
        public Queueable q;
        public Schedulable s;
        public Callable c;
        public Database.Batchable<SObject> b;
        public Iterable<String> i;
        public Iterator<Integer> it;
        public HttpCalloutMock h;
        public Finalizer z;
    }
}
