// What a method with an Iterable parameter gets from an argument with a wider type argument, and which overload takes it.
public class Sb_Iter {
    public Sb_Iter() {}
    public Sb_Iter(Iterable<String> p) { System.debug('ctor iterable ' + p); }
    public Sb_Iter(Object p) { System.debug('ctor object'); }
    public void join(Iterable<String> p) { System.debug(String.join(p, '|')); }
    public void pick(Iterable<String> p) { System.debug('iterable of String'); }
    public void pick(Object p) { System.debug('object'); }
    public void number(Iterable<Integer> p) { System.debug('iterable of Integer'); }
    public void number(Object p) { System.debug('object'); }
    public void walk(Iterator<String> p) { System.debug(p.next()); }
    public void only(Iterable<String> p) { System.debug(p); System.debug(p instanceof List<String>); }
}
Sb_Iter c = new Sb_Iter();
Iterable<Object> mixed = new List<Object>{ 'a', 1, null, Date.newInstance(2020, 1, 2) };
c.only(mixed);
Iterable<Object> words = new List<Object>{ 'a', 'b', null };
c.join(words);
c.pick(mixed);
c.pick(new List<Object>{ 'a' });
c.pick(new Set<Object>{ 'a' });
c.pick(new List<Integer>{ 1 });
Sb_Iter built = new Sb_Iter(mixed);
Sb_Iter listed = new Sb_Iter(new List<Object>{ 'a' });
Iterable<String> texts = new List<String>{ 'b' };
c.number(texts);
c.walk(mixed.iterator());
for (Object o : new List<Object>{ c }) System.debug(o instanceof Sb_Iter);
