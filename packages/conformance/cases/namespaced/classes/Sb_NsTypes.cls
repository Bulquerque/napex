public class Sb_NsTypes {
    public static void show() {
        System.debug('names ' + Sb_NsColor.class.getName() + ' ' + Sb_NsHash.Size.class.getName());
        System.debug('hashes ' + System.hashCode(Sb_NsColor.class) + ' ' + System.hashCode(Sb_NsHash.Size.class));
    }
}
