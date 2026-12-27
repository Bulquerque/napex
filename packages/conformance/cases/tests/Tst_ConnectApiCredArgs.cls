// Whether a plain test refuses before or after the argument is checked.
@IsTest
private class Tst_ConnectApiCredArgs {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage() + code;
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

    @IsTest
    static void getExternalCredential() {
        try {
            ConnectApi.NamedCredentials.getExternalCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('');
            log.add('empty worked');
        } catch (Exception e) {
            log.add('empty ' + said(e));
        }
        done();
    }

    @IsTest
    static void getNamedCredential() {
        try {
            ConnectApi.NamedCredentials.getNamedCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getNamedCredential('');
            log.add('empty worked');
        } catch (Exception e) {
            log.add('empty ' + said(e));
        }
        done();
    }

    @IsTest
    static void createExternalCredential() {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalCredential(new ConnectApi.ExternalCredentialInput());
            log.add('blank worked');
        } catch (Exception e) {
            log.add('blank ' + said(e));
        }
        done();
    }

    @IsTest
    static void createNamedCredential() {
        try {
            ConnectApi.NamedCredentials.createNamedCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createNamedCredential(new ConnectApi.NamedCredentialInput());
            log.add('blank worked');
        } catch (Exception e) {
            log.add('blank ' + said(e));
        }
        done();
    }

    @IsTest
    static void createCredential() {
        try {
            ConnectApi.NamedCredentials.createCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createCredential(new ConnectApi.CredentialInput());
            log.add('blank worked');
        } catch (Exception e) {
            log.add('blank ' + said(e));
        }
        done();
    }

    @IsTest
    static void getCredential() {
        try {
            ConnectApi.NamedCredentials.getCredential(null, null, null);
            log.add('nulls worked');
        } catch (Exception e) {
            log.add('nulls ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteExternalCredential() {
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateNamedCredential() {
        try {
            ConnectApi.NamedCredentials.updateNamedCredential(null, null);
            log.add('nulls worked');
        } catch (Exception e) {
            log.add('nulls ' + said(e));
        }
        done();
    }

    @IsTest
    static void createExternalAuthIdentityProvider() {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(new ConnectApi.ExternalAuthIdentityProviderInput());
            log.add('blank worked');
        } catch (Exception e) {
            log.add('blank ' + said(e));
        }
        done();
    }

    @IsTest
    static void getOAuthCredentialAuthUrl() {
        try {
            ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(new ConnectApi.OAuthCredentialAuthUrlInput());
            log.add('blank worked');
        } catch (Exception e) {
            log.add('blank ' + said(e));
        }
        done();
    }

    @IsTest
    static void getExternalAuthIdentityProviderCredentials() {
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }
}
