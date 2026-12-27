// The members with SeeAllData=true on the method alone.
@IsTest
private class Tst_ConnectApiCredSeeOne {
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

    @IsTest(SeeAllData=true)
    static void externalCredentials() {
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            log.add('get unknown worked');
        } catch (Exception e) {
            log.add('get unknown ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredentials();
            log.add('list worked');
        } catch (Exception e) {
            log.add('list ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstOneExt'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstOneExt');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.updateExternalCredential('Sb_TstOneExt', external('Sb_TstOneExt'));
            log.add('update worked');
        } catch (Exception e) {
            log.add('update ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstOneExt');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstOneExt');
            log.add('get deleted worked');
        } catch (Exception e) {
            log.add('get deleted ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void namedCredentials() {
        try {
            ConnectApi.NamedCredentials.getNamedCredential('Sb_TstUnknown');
            log.add('get unknown worked');
        } catch (Exception e) {
            log.add('get unknown ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstOneExt'));
            log.add('external worked');
        } catch (Exception e) {
            log.add('external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createNamedCredential(named('Sb_TstOneNamed', 'Sb_TstOneExt'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getNamedCredential('Sb_TstOneNamed');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.updateNamedCredential('Sb_TstOneNamed', named('Sb_TstOneNamed', 'Sb_TstOneExt'));
            log.add('update worked');
        } catch (Exception e) {
            log.add('update ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteNamedCredential('Sb_TstOneNamed');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstOneExt');
            log.add('delete external worked');
        } catch (Exception e) {
            log.add('delete external ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void credentials() {
        try {
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstOneExt'));
            log.add('external worked');
        } catch (Exception e) {
            log.add('external ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getCredential('Sb_TstOneExt', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createCredential(credential('Sb_TstOneExt'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.updateCredential(credential('Sb_TstOneExt'));
            log.add('update worked');
        } catch (Exception e) {
            log.add('update ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteCredential('Sb_TstOneExt', 'Sb_TstPrincipal', ConnectApi.CredentialPrincipalType.NamedPrincipal);
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(authUrl('Sb_TstOneExt'));
            log.add('auth url worked');
        } catch (Exception e) {
            log.add('auth url ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstOneExt');
            log.add('delete external worked');
        } catch (Exception e) {
            log.add('delete external ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void identityProviders() {
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProvider('Sb_TstUnknown');
            log.add('get unknown worked');
        } catch (Exception e) {
            log.add('get unknown ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_TstOneIdp'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProvider('Sb_TstOneIdp');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_TstOneIdp', providerSecret());
            log.add('create secret worked');
        } catch (Exception e) {
            log.add('create secret ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials('Sb_TstOneIdp');
            log.add('get secret worked');
        } catch (Exception e) {
            log.add('get secret ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials('Sb_TstOneIdp', providerSecret());
            log.add('update secret worked');
        } catch (Exception e) {
            log.add('update secret ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_TstOneIdp');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        done();
    }
}
