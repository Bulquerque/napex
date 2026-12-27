// What code reached through a trigger or a flow action gets, next to code called directly.
@IsTest
private class Tst_ConnectApiCredReached {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)') + code;
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    @IsTest
    static void plain() {
        log.add('direct ' + Sb_TstCredCall.get());
        insert new Account(Name = 'Sb_TstCredTrg');
        log.add('trigger ' + Sb_TstCredCall.fromTrigger);
        Flow.Interview flow = Flow.Interview.createInterview('Sb_TstCredFlow', new Map<String, Object>());
        flow.start();
        log.add('flow ' + (String) flow.getVariableValue('said'));
        done();
    }

    @IsTest(SeeAllData=true)
    static void see() {
        log.add('direct ' + Sb_TstCredCall.get());
        insert new Account(Name = 'Sb_TstCredTrg');
        log.add('trigger ' + Sb_TstCredCall.fromTrigger);
        Flow.Interview flow = Flow.Interview.createInterview('Sb_TstCredFlow', new Map<String, Object>());
        flow.start();
        log.add('flow ' + (String) flow.getVariableValue('said'));
        done();
    }
}
