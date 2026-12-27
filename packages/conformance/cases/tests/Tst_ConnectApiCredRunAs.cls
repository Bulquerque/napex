// Whose access counts for a member called inside System.runAs.
@IsTest
private class Tst_ConnectApiCredRunAs {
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

    @IsTest
    static void plainSelf() {
        User someone = new User(Id = UserInfo.getUserId());
        System.runAs(someone) {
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
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstAsPlainSelf'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstAsPlainSelf');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstAsPlainSelf');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        }
        done();
    }

    @IsTest
    static void plainStandard() {
        User someone = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id,
            Username = 'sb' + UserInfo.getOrganizationId() + '.standard@example.com',
            Email = 'sb@example.com', Alias = 'sbtst', LastName = 'Sb',
            TimeZoneSidKey = 'America/Los_Angeles', LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US'
        );
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert someone;
        }
        System.runAs(someone) {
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
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstAsPlainStandard'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstAsPlainStandard');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstAsPlainStandard');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        }
        done();
    }

    @IsTest
    static void plainGranted() {
        User someone = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id,
            Username = 'sb' + UserInfo.getOrganizationId() + '.granted@example.com',
            Email = 'sb@example.com', Alias = 'sbtst', LastName = 'Sb',
            TimeZoneSidKey = 'America/Los_Angeles', LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US'
        );
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert someone;
            PermissionSet grant = new PermissionSet(Name = 'Sb_TstManage', Label = 'Sb_TstManage', PermissionsManageNamedCredentials = true);
            insert grant;
            insert new PermissionSetAssignment(PermissionSetId = grant.Id, AssigneeId = someone.Id);
        }
        System.runAs(someone) {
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
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstAsPlainGranted'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstAsPlainGranted');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstAsPlainGranted');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeSelf() {
        User someone = new User(Id = UserInfo.getUserId());
        System.runAs(someone) {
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
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstAsSeeSelf'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstAsSeeSelf');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstAsSeeSelf');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeStandard() {
        User someone = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id,
            Username = 'sb' + UserInfo.getOrganizationId() + '.standard@example.com',
            Email = 'sb@example.com', Alias = 'sbtst', LastName = 'Sb',
            TimeZoneSidKey = 'America/Los_Angeles', LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US'
        );
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert someone;
        }
        System.runAs(someone) {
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
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstAsSeeStandard'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstAsSeeStandard');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstAsSeeStandard');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeGranted() {
        User someone = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id,
            Username = 'sb' + UserInfo.getOrganizationId() + '.granted@example.com',
            Email = 'sb@example.com', Alias = 'sbtst', LastName = 'Sb',
            TimeZoneSidKey = 'America/Los_Angeles', LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US'
        );
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert someone;
            PermissionSet grant = new PermissionSet(Name = 'Sb_TstManage', Label = 'Sb_TstManage', PermissionsManageNamedCredentials = true);
            insert grant;
            insert new PermissionSetAssignment(PermissionSetId = grant.Id, AssigneeId = someone.Id);
        }
        System.runAs(someone) {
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
            ConnectApi.NamedCredentials.createExternalCredential(external('Sb_TstAsSeeGranted'));
            log.add('create worked');
        } catch (Exception e) {
            log.add('create ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstAsSeeGranted');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        try {
            ConnectApi.NamedCredentials.deleteExternalCredential('Sb_TstAsSeeGranted');
            log.add('delete worked');
        } catch (Exception e) {
            log.add('delete ' + said(e));
        }
        }
        done();
    }
}
