public class Sb_TtLooker {
    public static String look(String name) {
        return 'one ' + Type.forName(name) + ', empty ' + Type.forName('', name) + ', null ' + Type.forName(null, name);
    }
    public static String make(String name) {
        Type t = Type.forName('', name);
        if (t == null) {
            return 'not found';
        }
        String said;
        try {
            said = 'new ' + t.newInstance();
        } catch (Exception e) {
            said = 'new ' + e.getTypeName() + ': ' + e.getMessage();
        }
        try {
            said += ', json ' + JSON.deserialize('{}', t);
        } catch (Exception e) {
            said += ', json ' + e.getTypeName() + ': ' + e.getMessage();
        }
        return said;
    }
}
