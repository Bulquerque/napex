// Whether any member goes through an HttpCalloutMock.
@IsTest
private class Tst_ConnectApiCredMock {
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

    public class Spy implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            log.add('mock asked ' + request.getMethod() + ' ' + request.getEndpoint().substringBefore('?'));
            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
            response.setBody('{}');
            return response;
        }
    }

    @IsTest
    static void plain() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('get external worked');
        } catch (Exception e) {
            log.add('get external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredentials();
            log.add('list worked');
        } catch (Exception e) {
            log.add('list ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getNamedCredential('Sb_TstUnknown');
            log.add('get named worked');
        } catch (Exception e) {
            log.add('get named ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstMockplain'));
            log.add('create external worked');
        } catch (Exception e) {
            log.add('create external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createNamedCredential(named('Sb_TstMockNplain', 'Sb_TstMockplain'));
            log.add('create named worked');
        } catch (Exception e) {
            log.add('create named ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getCredential('Sb_TstMockplain', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('get credential worked');
        } catch (Exception e) {
            log.add('get credential ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProvider('Sb_TstUnknown');
            log.add('get provider worked');
        } catch (Exception e) {
            log.add('get provider ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_TstMockIplain'));
            log.add('create provider worked');
        } catch (Exception e) {
            log.add('create provider ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(authUrl('Sb_TstMockplain'));
            log.add('auth url worked');
        } catch (Exception e) {
            log.add('auth url ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void see() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('get external worked');
        } catch (Exception e) {
            log.add('get external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredentials();
            log.add('list worked');
        } catch (Exception e) {
            log.add('list ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getNamedCredential('Sb_TstUnknown');
            log.add('get named worked');
        } catch (Exception e) {
            log.add('get named ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstMocksee'));
            log.add('create external worked');
        } catch (Exception e) {
            log.add('create external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createNamedCredential(named('Sb_TstMockNsee', 'Sb_TstMocksee'));
            log.add('create named worked');
        } catch (Exception e) {
            log.add('create named ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getCredential('Sb_TstMocksee', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('get credential worked');
        } catch (Exception e) {
            log.add('get credential ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProvider('Sb_TstUnknown');
            log.add('get provider worked');
        } catch (Exception e) {
            log.add('get provider ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_TstMockIsee'));
            log.add('create provider worked');
        } catch (Exception e) {
            log.add('create provider ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(authUrl('Sb_TstMocksee'));
            log.add('auth url worked');
        } catch (Exception e) {
            log.add('auth url ' + said(e));
        }
        done();
    }
}
