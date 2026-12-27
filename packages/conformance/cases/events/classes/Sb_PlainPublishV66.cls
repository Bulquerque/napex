public class Sb_PlainPublishV66 {
    public static List<Database.SaveResult> one() {
        return new List<Database.SaveResult>{ EventBus.publish(new Sb_Event__e(Note__c = 'plain')) };
    }

    public static List<Database.SaveResult> many() {
        return EventBus.publish(new List<Sb_Event__e>{ new Sb_Event__e(Note__c = 'first'), new Sb_Event__e(Note__c = 'second') });
    }
}
