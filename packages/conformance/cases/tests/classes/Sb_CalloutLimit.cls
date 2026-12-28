public class Sb_CalloutLimit {
    public static List<String> log = new List<String>();

    public static void read(String name) {
        log.add(name + ' ' + Limits.getCallouts() + '/' + Limits.getLimitCallouts());
    }
}
