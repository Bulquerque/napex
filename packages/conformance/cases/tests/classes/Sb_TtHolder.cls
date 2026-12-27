public class Sb_TtHolder {
    private class Hidden {}
    public class Shown {}
    public static String look(String name) {
        return 'one ' + Type.forName(name) + ', empty ' + Type.forName('', name) + ', null ' + Type.forName(null, name);
    }
}
