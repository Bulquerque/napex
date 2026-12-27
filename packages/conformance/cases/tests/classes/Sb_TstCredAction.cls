public class Sb_TstCredAction {
    @InvocableMethod
    public static List<String> run() {
        return new List<String>{ Sb_TstCredCall.get() };
    }
}
