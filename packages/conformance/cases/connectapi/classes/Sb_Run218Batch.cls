public with sharing class Sb_Run218Batch implements Database.Batchable<SObject> {
    private String name;
    public Sb_Run218Batch(String name) {
        this.name = name;
    }
    public Database.QueryLocator start(Database.BatchableContext context) {
        return Database.getQueryLocator('SELECT Id FROM Organization');
    }
    public void execute(Database.BatchableContext context, List<SObject> scope) {
        Sb_Run218Writes.write(name);
    }
    public void finish(Database.BatchableContext context) {
    }
}
