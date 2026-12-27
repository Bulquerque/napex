public class Sb_TfLooker {
    public static void look(String label, String name) {
        say(label + ' one', name, 0);
        say(label + ' empty', name, 1);
        say(label + ' null', name, 2);
    }
    private static void say(String label, String name, Integer form) {
        Type t = form == 0 ? Type.forName(name) : Type.forName(form == 1 ? '' : null, name);
        System.debug(label + ' ' + t);
        if (t == null || form != 1) {
            return;
        }
        try {
            System.debug(label + ' new ' + t.newInstance());
        } catch (Exception e) {
            System.debug(label + ' new ' + e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            System.debug(label + ' json ' + JSON.deserialize('{}', t));
        } catch (Exception e) {
            System.debug(label + ' json ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
