// What each writing member does in a plain test, with well-formed arguments.
@IsTest
private class Tst_ConnectApiCredWrites {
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
    static void createExternalCredential() {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstPlainExt'));
            log.add('new worked');
        } catch (Exception e) {
            log.add('new ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateExternalCredential() {
        try {
            ConnectApi.NamedCredentials.updateExternalCredential('Sb_TstUnknown', external('Sb_TstUnknown'));
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteExternalCredential() {
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstUnknown');
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void createNamedCredential() {
        try {
            ConnectApi.NamedCredentials.createNamedCredential(named('Sb_TstPlainNamed', 'Sb_TstUnknown'));
            log.add('unknownExternal worked');
        } catch (Exception e) {
            log.add('unknownExternal ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateNamedCredential() {
        try {
            ConnectApi.NamedCredentials.updateNamedCredential('Sb_TstUnknown', named('Sb_TstUnknown', 'Sb_TstUnknown'));
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteNamedCredential() {
        try {
            ConnectApi.NamedCredentials.deleteNamedCredential('Sb_TstUnknown');
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void createCredential() {
        try {
            ConnectApi.NamedCredentials.createCredential(credential('Sb_TstUnknown'));
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateCredential() {
        try {
            ConnectApi.NamedCredentials.updateCredential(credential('Sb_TstUnknown'));
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteCredential() {
        try {
            ConnectApi.NamedCredentials.deleteCredential('Sb_TstUnknown', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void createExternalAuthIdentityProvider() {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_TstPlainIdp'));
            log.add('new worked');
        } catch (Exception e) {
            log.add('new ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteExternalAuthIdentityProvider() {
        try {
            ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_TstUnknown');
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void createExternalAuthIdentityProviderCredentials() {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_TstUnknown', providerSecret());
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateExternalAuthIdentityProviderCredentials() {
        try {
            ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials('Sb_TstUnknown', providerSecret());
            log.add('unknown worked');
        } catch (Exception e) {
            log.add('unknown ' + said(e));
        }
        done();
    }
}
