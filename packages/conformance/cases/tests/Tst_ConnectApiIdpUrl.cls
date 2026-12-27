// An authorization URL asked for inside a test, for committed credentials: with and without a stored client id, and by users with and without access.
@IsTest
private class Tst_ConnectApiIdpUrl {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)') + code;
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    static void ask(String label) {
        ConnectApi.OAuthCredentialAuthUrlInput input = new ConnectApi.OAuthCredentialAuthUrlInput();
        input.externalCredential = 'Sb_RefHeldOauth';
        input.principalName = 'Sb_RefNamed';
        input.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        try {
            log.add(label + ' url ' + ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(input).authenticationUrl.substringBefore('?'));
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
    }

    static ConnectApi.ExternalAuthIdentityProviderCredentialsInput secrets() {
        ConnectApi.ExternalAuthIdentityProviderCredentialsInput input = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
        input.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>();
        for (String name : new List<String>{ 'clientId', 'clientSecret' }) {
            ConnectApi.ExternalAuthIdentityProviderCredentialInput one = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
            one.credentialName = name;
            one.credentialValue = 'sb-dummy';
            input.credentials.add(one);
        }
        return input;
    }

    static void store(String label, String provider) {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials(provider, secrets());
            log.add(label + ' stored');
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
    }

    static User standard(String suffix) {
        User someone = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id,
            Username = 'sb' + UserInfo.getOrganizationId() + suffix + '@example.com',
            Email = 'sb@example.com', Alias = 'sbidp', LastName = 'Sb',
            TimeZoneSidKey = 'America/Los_Angeles', LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US'
        );
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert someone;
        }
        return someone;
    }

    @IsTest
    static void plain() {
        ask('url');
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProvider('Sb_RefHeldIdp');
            log.add('get worked');
        } catch (Exception e) {
            log.add('get ' + said(e));
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeAsDeployed() {
        ask('deployed');
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeStoredInTest() {
        store('create', 'Sb_RefHeldIdp');
        ask('after create');
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeStandardWithoutAccess() {
        User someone = standard('.idpnone');
        System.runAs(someone) {
            ask('without access');
        }
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeStandardWithAccess() {
        User someone = standard('.idpheld');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert new PermissionSetAssignment(AssigneeId = someone.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_RefHeld'].Id);
        }
        System.runAs(someone) {
            ask('with access');
        }
        done();
    }

    static void read(String label, String provider) {
        try {
            List<String> names = new List<String>();
            for (ConnectApi.ExternalAuthIdentityProviderCredential one : ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials(provider).credentials) {
                names.add(one.credentialName + '=' + one.credentialValue);
            }
            log.add(label + ' (' + String.join(names, ', ') + ')');
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
    }

    @IsTest(SeeAllData=true)
    static void seeDeployedCredentials() {
        read('read', 'Sb_RefHeldIdp');
        try {
            ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials('Sb_RefHeldIdp', secrets());
            log.add('updated');
        } catch (Exception e) {
            log.add('update ' + said(e));
        }
        read('read after', 'Sb_RefHeldIdp');
        ask('after update');
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeOwnProvider() {
        ConnectApi.ExternalAuthIdentityProviderInput input = new ConnectApi.ExternalAuthIdentityProviderInput();
        input.fullName = 'Sb_IdpInTest';
        input.label = 'Sb_IdpInTest';
        input.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
        input.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
        input.authorizeUrl = 'https://example.com/authorize';
        input.tokenUrl = 'https://example.com/token';
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(input);
            log.add('provider made');
        } catch (Exception e) {
            log.add('provider ' + said(e));
        }
        store('create', 'Sb_IdpInTest');
        read('read', 'Sb_IdpInTest');
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeStandardWithObjectAccess() {
        User someone = standard('.idpobject');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            PermissionSet extra = new PermissionSet(Name = 'Sb_IdpUrlRead', Label = 'Sb_IdpUrlRead');
            insert extra;
            insert new ObjectPermissions(ParentId = extra.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true);
            insert new List<PermissionSetAssignment>{
                new PermissionSetAssignment(AssigneeId = someone.Id, PermissionSetId = extra.Id),
                new PermissionSetAssignment(AssigneeId = someone.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_RefHeld'].Id)
            };
        }
        System.runAs(someone) {
            ask('with object access');
        }
        done();
    }
}
