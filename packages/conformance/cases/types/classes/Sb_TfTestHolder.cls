@IsTest
public class Sb_TfTestHolder {
    private class Hidden {}
    public class Shown {}
    public static void lookInside() {
        say('inside hidden', 'Sb_TfTestHolder.Hidden');
        say('inside shown', 'Sb_TfTestHolder.Shown');
        try {
            Object made = new Hidden();
            SelectOption o = (SelectOption) made;
        } catch (TypeException e) {
            System.debug(e.getMessage());
        }
    }
    private static void say(String label, String name) {
        System.debug(label + ' one ' + Type.forName(name));
        System.debug(label + ' empty ' + Type.forName('', name));
        System.debug(label + ' null ' + Type.forName(null, name));
    }
}
