// Whether an output and an input survive as members of a Queueable and of a stateful Batchable.
@IsTest
private class Tst_ConnectApiAsyncMembers {
class Job implements Queueable {
    ConnectApi.CredentialValue output = new ConnectApi.CredentialValue();
    ConnectApi.CredentialValueInput input = new ConnectApi.CredentialValueInput();
    Job() {
        output.value = 'out';
        input.value = 'in';
    }
    public void execute(QueueableContext context) {
        insert new Account(Name = 'queueable', Description = output?.value + ' ' + input?.value);
    }
}

    @IsTest
    static void queueable() {
        List<String> out = new List<String>();
        Test.startTest();
        System.enqueueJob(new Job());
        Test.stopTest();
        for (Account a : [SELECT Name, Description FROM Account ORDER BY Name]) {
            out.add(a.Name + ': ' + a.Description);
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void statefulBatch() {
        List<String> out = new List<String>();
        Test.startTest();
        Database.executeBatch(new Sb_ConnectApiBatch(), 200);
        Test.stopTest();
        for (Account a : [SELECT Name, Description FROM Account ORDER BY Name]) {
            out.add(a.Name + ': ' + a.Description);
        }
        System.assertEquals('', String.join(out, '\n'));
    }
}
