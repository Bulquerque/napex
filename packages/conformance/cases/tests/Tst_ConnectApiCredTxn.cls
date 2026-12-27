// What a later method, a queued job and a runAs block see of what a test wrote.
@IsTest(SeeAllData=true)
private class Tst_ConnectApiCredTxn {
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

    public class Create implements Queueable {
        public void execute(QueueableContext context) {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstTxnQueued'));
            log.add('queued create worked');
        } catch (Exception e) {
            log.add('queued create ' + said(e));
        }
        }
    }

    static ConnectApi.ExternalCredentialInput oauth(String name, String providerName) {
        ConnectApi.ExternalCredentialParameterInput link = new ConnectApi.ExternalCredentialParameterInput();
        link.parameterType = ConnectApi.ExternalCredentialParameterType.ExternalAuthIdentityProvider;
        link.parameterName = 'ExternalAuthIdentityProvider';
        link.parameterValue = providerName;
        ConnectApi.ExternalCredentialInput input = external(name);
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
        input.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ link };
        return input;
    }

    public class CreateOauth implements Queueable {
        public void execute(QueueableContext context) {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(oauth('Sb_TstTxnLater', 'Sb_TstTxnLaterIdp'));
            log.add('queued oauth worked');
        } catch (Exception e) {
            log.add('queued oauth ' + said(e));
        }
        }
    }

    @IsTest
    static void aCreates() {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstTxnExt'));
            log.add('external worked');
        } catch (Exception e) {
            log.add('external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createNamedCredential(named('Sb_TstTxnNamed', 'Sb_TstTxnExt'));
            log.add('named worked');
        } catch (Exception e) {
            log.add('named ' + said(e));
        }
        done();
    }

    @IsTest
    static void bReads() {
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstTxnExt');
            log.add('external worked');
        } catch (Exception e) {
            log.add('external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getNamedCredential('Sb_TstTxnNamed');
            log.add('named worked');
        } catch (Exception e) {
            log.add('named ' + said(e));
        }
        done();
    }

    @IsTest
    static void queuedExternalThenCredential() {
        Test.startTest();
        System.enqueueJob(new Create());
        Test.stopTest();
        try {
            ConnectApi.NamedCredentials.createCredential(credential('Sb_TstTxnQueued'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getCredential('Sb_TstTxnQueued', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.updateCredential(credential('Sb_TstTxnQueued'));
            log.add('update worked');
        } catch (Exception e) {
            log.add('update ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteCredential('Sb_TstTxnQueued', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        done();
    }

    @IsTest
    static void providerSecretInRunAs() {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_TstTxnIdp'));
            log.add('provider worked');
        } catch (Exception e) {
            log.add('provider ' + said(e));
        }
        System.runAs(new User(Id = UserInfo.getUserId())) {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_TstTxnIdp', providerSecret());
            log.add('create secret worked');
        } catch (Exception e) {
            log.add('create secret ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials('Sb_TstTxnIdp');
            log.add('get secret worked');
        } catch (Exception e) {
            log.add('get secret ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials('Sb_TstTxnIdp', providerSecret());
            log.add('update secret worked');
        } catch (Exception e) {
            log.add('update secret ' + said(e));
        }
        }
        try {
            ConnectApi.NamedCredentials.createExternalCredential(oauth('Sb_TstTxnOauth', 'Sb_TstTxnIdp'));
            log.add('oauth external worked');
        } catch (Exception e) {
            log.add('oauth external ' + said(e));
        }
        try {
            String url = ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(authUrl('Sb_TstTxnOauth')).authenticationUrl;
            List<String> names = new List<String>();
            for (String pair : url.substringAfter('?').split('&')) {
                names.add(pair.substringBefore('='));
            }
            log.add('auth url worked, path ' + url.substringBefore('?').substringAfterLast('/') + ', query ' + String.join(names, ','));
        } catch (Exception e) {
            log.add('auth url ' + said(e));
        }
        done();
    }

    @IsTest
    static void queuedOauthThenUrl() {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_TstTxnLaterIdp'));
            log.add('provider worked');
        } catch (Exception e) {
            log.add('provider ' + said(e));
        }
        System.runAs(new User(Id = UserInfo.getUserId())) {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_TstTxnLaterIdp', providerSecret());
            log.add('create secret worked');
        } catch (Exception e) {
            log.add('create secret ' + said(e));
        }
        }
        Test.startTest();
        System.enqueueJob(new CreateOauth());
        Test.stopTest();
        try {
            String url = ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(authUrl('Sb_TstTxnLater')).authenticationUrl;
            List<String> names = new List<String>();
            for (String pair : url.substringAfter('?').split('&')) {
                names.add(pair.substringBefore('='));
            }
            log.add('auth url worked, path ' + url.substringBefore('?').substringAfterLast('/') + ', query ' + String.join(names, ','));
        } catch (Exception e) {
            log.add('auth url ' + said(e));
        }
        done();
    }
}
