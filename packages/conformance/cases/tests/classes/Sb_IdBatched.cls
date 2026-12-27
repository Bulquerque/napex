public class Sb_IdBatched implements Database.Batchable<SObject> {
    static String k(Object o) {
        if (o == null) return 'null';
        try {
            Date d = (Date) o;
            return 'Date';
        } catch (System.TypeException e) {
            return e.getMessage().substringBetween('runtime type ', ' to ');
        }
    }

    public Database.QueryLocator start(Database.BatchableContext ctx) {
        insert new Account(Name = 'batch start ' + k(ctx.getJobId()));
        return Database.getQueryLocator('SELECT Id FROM Account WHERE Name = \'batch row\'');
    }
    public void execute(Database.BatchableContext ctx, List<SObject> scope) {
        insert new Account(Name = 'batch execute ' + k(ctx.getJobId()));
    }
    public void finish(Database.BatchableContext ctx) {
        insert new Account(Name = 'batch finish ' + k(ctx.getJobId()));
    }
}
