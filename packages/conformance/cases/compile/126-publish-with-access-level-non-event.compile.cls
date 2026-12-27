public class Sb_PublishWrongKind {
    public static void run() {
        EventBus.publishWithAccessLevel(new Account(), AccessLevel.SYSTEM_MODE);
    }
}
