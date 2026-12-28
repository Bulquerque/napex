public class Sb_PlaceSchedule implements Schedulable {
    public void execute(SchedulableContext ctx) {
        insert new Sb_Place__c(Label__c = 'Sbffj');
        insert new Account(Name = 'Sbffj scheduled inserted');
    }
}
