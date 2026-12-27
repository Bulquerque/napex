// Callouts after a ConnectApi read or write in the same test (card 175 Q92).
@IsTest
private class Tst_NamedCalloutTxn {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        return e.getTypeName() + ': ' + e.getMessage();
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    public class Spy implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            log.add('mock got ' + request.getMethod() + ' ' + request.getEndpoint());
            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
            response.setBody('ok');
            return response;
        }
    }

    static void call(String endpoint) {
        HttpRequest request = new HttpRequest();
        try {
            request.setEndpoint(endpoint);
            request.setMethod('GET');
            HttpResponse response = new Http().send(request);
            log.add('status ' + response.getStatusCode() + ', callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e) + ', callouts ' + Limits.getCallouts());
        }
    }

    static void create() {
        ConnectApi.ExternalCredentialPrincipalInput principal = new ConnectApi.ExternalCredentialPrincipalInput();
        principal.principalName = 'Sb_TstPrincipal';
        principal.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        principal.sequenceNumber = 1;
        ConnectApi.ExternalCredentialInput input = new ConnectApi.ExternalCredentialInput();
        input.developerName = 'Sb_TstCallout';
        input.masterLabel = 'Sb_TstCallout';
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        input.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal };
        ConnectApi.NamedCredentials.createExternalCredential(input);
    }

    static void credential() {
        ConnectApi.CredentialValueInput value = new ConnectApi.CredentialValueInput();
        value.value = 'sb-dummy';
        value.encrypted = true;
        ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
        input.externalCredential = 'Sb_CredCustom';
        input.principalName = 'Sb_Zed';
        input.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        input.credentials = new Map<String, ConnectApi.CredentialValueInput>{ 'token' => value };
        ConnectApi.NamedCredentials.createCredential(input);
    }

    static void read() {
        ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedFull');
    }

    @IsTest(SeeAllData=true) static void readThenCallout() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            read();
            log.add('read worked, dml ' + Limits.getDmlStatements());
        } catch (Exception e) {
            log.add('read ' + said(e));
        }
        
        call('callout:Sb_NamedFull/path');
        call('https://example.com/path');
        
        done();
    }

    @IsTest(SeeAllData=true) static void readThenStartTest() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            read();
            log.add('read worked, dml ' + Limits.getDmlStatements());
        } catch (Exception e) {
            log.add('read ' + said(e));
        }
        Test.startTest();
        call('callout:Sb_NamedFull/path');
        call('https://example.com/path');
        Test.stopTest();
        done();
    }

    @IsTest(SeeAllData=true) static void createThenCallout() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            create();
            log.add('create worked, dml ' + Limits.getDmlStatements());
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        
        call('callout:Sb_NamedFull/path');
        call('https://example.com/path');
        
        done();
    }

    @IsTest(SeeAllData=true) static void createThenStartTest() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            create();
            log.add('create worked, dml ' + Limits.getDmlStatements());
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        Test.startTest();
        call('callout:Sb_NamedFull/path');
        call('https://example.com/path');
        Test.stopTest();
        done();
    }

    @IsTest(SeeAllData=true) static void credentialThenCallout() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            credential();
            log.add('credential worked, dml ' + Limits.getDmlStatements());
        } catch (Exception e) {
            log.add('credential ' + said(e));
        }
        
        call('callout:Sb_NamedFull/path');
        call('https://example.com/path');
        
        done();
    }

    @IsTest(SeeAllData=true) static void credentialThenStartTest() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            credential();
            log.add('credential worked, dml ' + Limits.getDmlStatements());
        } catch (Exception e) {
            log.add('credential ' + said(e));
        }
        Test.startTest();
        call('callout:Sb_NamedFull/path');
        call('https://example.com/path');
        Test.stopTest();
        done();
    }
}
