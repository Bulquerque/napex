public class Sb_NsHash {
    public enum Size {
        SMALL,
        LARGE
    }

    public static void show() {
        System.debug('top-level enum ' + System.hashCode(Sb_NsColor.RED) + ' ' + System.hashCode(Sb_NsColor.GREEN));
        System.debug('inner enum ' + System.hashCode(Size.SMALL));
        System.debug('system enum ' + System.hashCode(LoggingLevel.NONE));
    }
}
