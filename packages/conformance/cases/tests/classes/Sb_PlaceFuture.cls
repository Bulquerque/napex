public class Sb_PlaceFuture {
    public static List<String> log = new List<String>();
    public static Boolean armed = false;

    public static void fire() {
        if (!armed) return;
        try {
            later();
            log.add('trigger called, future calls ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls());
        } catch (Exception e) {
            log.add('trigger ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    public static void fireOnRows(List<Sb_Place__c> rows) {
        if (rows[0].Label__c != 'Sbffj') return;
        try {
            insertsLater();
            insert new Account(Name = 'Sbffj trigger called');
        } catch (Exception e) {
            insert new Account(Name = 'Sbffj trigger ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    @future
    static void insertsLater() {
        insert new Account(Name = 'Sbffj future ran');
    }

    @future
    static void later() {
        log.add('future ran');
    }
}
