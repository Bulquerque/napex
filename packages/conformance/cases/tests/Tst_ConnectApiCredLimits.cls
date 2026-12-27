// What a call counts, whether the transaction goes on, and what jobs get.
@IsTest
private class Tst_ConnectApiCredLimits {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)') + code;
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    static ConnectApi.ExternalCredentialInput external(String name) {
        ConnectApi.ExternalCredentialPrincipalInput principal = new ConnectApi.ExternalCredentialPrincipalInput();
        principal.principalName = 'Sb_TstPrincipal';
        principal.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        principal.sequenceNumber = 1;
        ConnectApi.ExternalCredentialInput input = new ConnectApi.ExternalCredentialInput();
        input.developerName = name;
        input.masterLabel = name;
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        input.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal };
        return input;
    }

    static ConnectApi.NamedCredentialInput named(String name, String externalName) {
        ConnectApi.ExternalCredentialInput linked = new ConnectApi.ExternalCredentialInput();
        linked.developerName = externalName;
        ConnectApi.NamedCredentialInput input = new ConnectApi.NamedCredentialInput();
        input.developerName = name;
        input.masterLabel = name;
        input.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
        input.calloutUrl = 'https://example.com';
        ConnectApi.NamedCredentialCalloutOptionsInput options = new ConnectApi.NamedCredentialCalloutOptionsInput();
        options.allowMergeFieldsInBody = false;
        options.allowMergeFieldsInHeader = false;
        options.generateAuthorizationHeader = true;
        input.calloutOptions = options;
        input.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ linked };
        return input;
    }

    static ConnectApi.CredentialInput credential(String externalName) {
        ConnectApi.CredentialValueInput value = new ConnectApi.CredentialValueInput();
        value.value = 'sb-dummy';
        value.encrypted = true;
        ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
        input.externalCredential = externalName;
        input.principalName = 'Sb_TstPrincipal';
        input.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        input.credentials = new Map<String, ConnectApi.CredentialValueInput>{ 'token' => value };
        return input;
    }

    static ConnectApi.ExternalAuthIdentityProviderInput provider(String name) {
        ConnectApi.ExternalAuthIdentityProviderInput input = new ConnectApi.ExternalAuthIdentityProviderInput();
        input.fullName = name;
        input.label = name;
        input.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
        input.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
        input.clientAuthentication = ConnectApi.IdentityProviderClientAuth.ClientSecretBasic;
        input.authorizeUrl = 'https://example.com/authorize';
        input.tokenUrl = 'https://example.com/token';
        return input;
    }

    static ConnectApi.ExternalAuthIdentityProviderCredentialsInput providerSecret() {
        ConnectApi.ExternalAuthIdentityProviderCredentialInput id = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
        id.credentialName = 'clientId';
        id.credentialValue = 'sb-dummy';
        ConnectApi.ExternalAuthIdentityProviderCredentialInput secret = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
        secret.credentialName = 'clientSecret';
        secret.credentialValue = 'sb-dummy';
        ConnectApi.ExternalAuthIdentityProviderCredentialsInput input = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
        input.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>{ id, secret };
        return input;
    }

    static ConnectApi.OAuthCredentialAuthUrlInput authUrl(String externalName) {
        ConnectApi.OAuthCredentialAuthUrlInput input = new ConnectApi.OAuthCredentialAuthUrlInput();
        input.externalCredential = externalName;
        input.principalName = 'Sb_TstPrincipal';
        input.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        return input;
    }

    static void count(String at) {
        log.add(at + ' dml ' + Limits.getDmlStatements() + ' rows ' + Limits.getDmlRows() + ' callouts ' + Limits.getCallouts() + ' soql ' + Limits.getQueries());
    }

    public class Read implements Queueable {
        public void execute(QueueableContext context) {
        try {
            ConnectApi.NamedCredentials.getExternalCredentials();
            log.add('queueable worked');
        } catch (Exception e) {
            log.add('queueable ' + said(e));
        }
        }
    }

    @future
    static void later() {
        try {
            ConnectApi.NamedCredentials.getExternalCredentials();
            log.add('future worked');
        } catch (Exception e) {
            log.add('future ' + said(e));
        }
    }

    @IsTest
    static void plainRefused() {
        count('before');
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        count('after get');
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstLimitPlain'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        count('after create');
        try {
            insert new Account(Name = 'Sb_TstAfter');
            log.add('insert worked');
        } catch (Exception e) {
            log.add('insert ' + said(e));
        }
        try {
            List<Account> found = [SELECT Id FROM Account WHERE Name = 'Sb_TstAfter'];
            log.add('query worked');
        } catch (Exception e) {
            log.add('query ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeRefused() {
        count('before');
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        count('after get');
        try {
            ConnectApi.NamedCredentials.createExternalCredential(new ConnectApi.ExternalCredentialInput());
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        count('after create');
        try {
            insert new Account(Name = 'Sb_TstAfter');
            log.add('insert worked');
        } catch (Exception e) {
            log.add('insert ' + said(e));
        }
        try {
            List<Account> found = [SELECT Id FROM Account WHERE Name = 'Sb_TstAfter'];
            log.add('query worked');
        } catch (Exception e) {
            log.add('query ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeWorked() {
        count('before');
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstLimitExt'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        count('after create');
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstLimitExt');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        count('after get');
        try {
            insert new Account(Name = 'Sb_TstAfter');
            log.add('insert worked');
        } catch (Exception e) {
            log.add('insert ' + said(e));
        }
        try {
            List<Account> found = [SELECT Id FROM Account WHERE Name = 'Sb_TstAfter'];
            log.add('query worked');
        } catch (Exception e) {
            log.add('query ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeDmlFirst() {
        insert new Account(Name = 'Sb_TstBefore');
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstLimitDml'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        done();
    }

    @IsTest
    static void plainJobs() {
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('direct worked');
        } catch (Exception e) {
            log.add('direct ' + said(e));
        }
        count('before start');
        Test.startTest();
        count('started');
        System.enqueueJob(new Read());
        later();
        Test.stopTest();
        count('stopped');
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeJobs() {
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('direct worked');
        } catch (Exception e) {
            log.add('direct ' + said(e));
        }
        count('before start');
        Test.startTest();
        count('started');
        System.enqueueJob(new Read());
        later();
        Test.stopTest();
        count('stopped');
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeWritesAroundStartTest() {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstLimitOut'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        count('before start');
        Test.startTest();
        count('started');
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstLimitIn'));
            log.add('create inside worked');
        } catch (Exception e) {
            log.add('create inside ' + said(e));
        }
        count('inside');
        Test.stopTest();
        count('stopped');
        done();
    }
}
