public class Sb_ConnectApiBatch implements Database.Batchable<Integer>, Database.Stateful {
    ConnectApi.CredentialValue output = new ConnectApi.CredentialValue();
    ConnectApi.CredentialValueInput input = new ConnectApi.CredentialValueInput();
    public Sb_ConnectApiBatch() {
        output.value = 'out';
        input.value = 'in';
    }
    public Iterable<Integer> start(Database.BatchableContext context) {
        return new List<Integer>{ 1, 2 };
    }
    public void execute(Database.BatchableContext context, List<Integer> scope) {
        output.value += scope[0];
        input.value += scope[0];
    }
    public void finish(Database.BatchableContext context) {
        insert new Account(Name = 'batch', Description = output?.value + ' ' + input?.value);
    }
}
