public class Sb_CacheHolder {
    public transient String passing = 'set';
    public transient Integer counted;
    public String kept = 'kept';
    public List<Sb_CacheHolder> children = new List<Sb_CacheHolder>();

    public Sb_CacheHolder() {
        counted = 7;
    }

    public String show() {
        return 'passing ' + passing + ' counted ' + counted + ' kept ' + kept + (children.isEmpty() ? '' : ' children ' + children[0].show());
    }
}
