// Continuation: the stack trace of an uncaught write to other read-only collections (issue 215).
@IsTest
private class Tst_ContinuationReadOnly {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        return e.getTypeName() + ': ' + e.getMessage();
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    static HttpRequest named(String path) {
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');
        request.setEndpoint('callout:Sb_NamedFull/' + path);
        return request;
    }

    static HttpResponse answer(Integer status, String body) {
        HttpResponse response = new HttpResponse();
        response.setStatusCode(status);
        response.setBody(body);
        return response;
    }


    @IsTest static void populatedPut() {
        new Account(Name = 'Sb').getPopulatedFieldsAsMap().put('Name', 'x');
    }

    @IsTest static void describeKeyAdd() {
        Schema.SObjectType.Account.fields.getMap().keySet().add('sb_other');
    }

    @IsTest static void keySetAdd() {
        Map<String, Integer> counts = new Map<String, Integer>{ 'a' => 1 };
        counts.keySet().add('b');
    }

    @IsTest static void metadataPut() {
        Sb_Setting__mdt.getAll().put('Sb_Other', null);
    }

    @IsTest static void settingPut() {
        Sb_List__c.getAll().put('Sb_Other', null);
    }
}
