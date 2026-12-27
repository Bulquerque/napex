// What a refresh throws in a test, plain and with SeeAllData=true: which refusal comes before which check.
@IsTest
private class Tst_ConnectApiRefresh {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)') + code;
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    static ConnectApi.CredentialInput cred(String externalName, String principal, String protocol) {
        ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
        input.externalCredential = externalName;
        input.principalName = principal;
        input.principalType = principal == 'Sb_RefPerUser' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
        input.credentials = new Map<String, ConnectApi.CredentialValueInput>();
        return input;
    }

    static void refresh(String label, ConnectApi.CredentialInput input) {
        Integer statements = Limits.getDmlStatements();
        try {
            ConnectApi.Credential result = ConnectApi.NamedCredentials.createCredential(input, ConnectApi.CreateCredentialAction.Refresh);
            log.add(label + ' ' + result.authenticationStatus);
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
        log.add(label + ' statements ' + (Limits.getDmlStatements() - statements) + ' callouts ' + Limits.getCallouts());
    }

    static void refused() {
        ConnectApi.CredentialInput missing = cred('Sb_Ref506Nope', 'Sb_RefNamed', 'OAuth');
        refresh('unknown', missing);
        missing.credentials = null;
        refresh('no credentials', missing);
        refresh('null input', null);
        refresh('empty input', new ConnectApi.CredentialInput());
        try {
            ConnectApi.NamedCredentials.createCredential(null, null);
            log.add('null action worked');
        } catch (Exception e) {
            log.add('null action ' + said(e));
        }
    }

    @IsTest
    static void plain() {
        refused();
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeAllDataBadInput() {
        refused();
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeAllDataDeployedCredential() {
        refresh('oauth named', cred('Sb_RefHeldOauth', 'Sb_RefNamed', 'OAuth'));
        refresh('oauth unknown principal', cred('Sb_RefHeldOauth', 'Sb_Nope', 'OAuth'));
        done();
    }

    static void make() {
        ConnectApi.ExternalAuthIdentityProviderInput provider = new ConnectApi.ExternalAuthIdentityProviderInput();
        provider.fullName = 'Sb_Ref506Idp';
        provider.label = 'Sb_Ref506Idp';
        provider.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
        provider.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
        provider.clientAuthentication = ConnectApi.IdentityProviderClientAuth.ClientSecretBasic;
        provider.authorizeUrl = 'https://example.com/authorize';
        provider.tokenUrl = 'https://example.com/token';
        ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider);
        System.runAs(new User(Id = UserInfo.getUserId())) {
            ConnectApi.ExternalAuthIdentityProviderCredentialsInput secrets = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
            secrets.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>();
            for (String name : new List<String>{ 'clientId', 'clientSecret' }) {
                ConnectApi.ExternalAuthIdentityProviderCredentialInput secret = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
                secret.credentialName = name;
                secret.credentialValue = 'sb-dummy';
                secrets.credentials.add(secret);
            }
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_Ref506Idp', secrets);
        }
        ConnectApi.ExternalCredentialInput oauth = new ConnectApi.ExternalCredentialInput();
        oauth.developerName = 'Sb_Ref506Oauth';
        oauth.masterLabel = 'Sb_Ref506Oauth';
        oauth.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
        ConnectApi.ExternalCredentialParameterInput link = new ConnectApi.ExternalCredentialParameterInput();
        link.parameterType = ConnectApi.ExternalCredentialParameterType.ExternalAuthIdentityProvider;
        link.parameterName = 'ExternalAuthIdentityProvider';
        link.parameterValue = 'Sb_Ref506Idp';
        oauth.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ link };
        oauth.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
        ConnectApi.ExternalCredentialPrincipalInput oauthPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
        oauthPrincipal1.principalName = 'Sb_RefNamed';
        oauthPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        oauthPrincipal1.sequenceNumber = 1;
        oauth.principals.add(oauthPrincipal1);
        ConnectApi.ExternalCredentialPrincipalInput oauthPrincipal2 = new ConnectApi.ExternalCredentialPrincipalInput();
        oauthPrincipal2.principalName = 'Sb_RefPerUser';
        oauthPrincipal2.principalType = ConnectApi.CredentialPrincipalType.PerUserPrincipal;
        oauthPrincipal2.sequenceNumber = 2;
        oauth.principals.add(oauthPrincipal2);
        ConnectApi.NamedCredentials.createExternalCredential(oauth);
        ConnectApi.ExternalCredentialInput custom = new ConnectApi.ExternalCredentialInput();
        custom.developerName = 'Sb_Ref506Custom';
        custom.masterLabel = 'Sb_Ref506Custom';
        custom.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        custom.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
        ConnectApi.ExternalCredentialPrincipalInput customPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
        customPrincipal1.principalName = 'Sb_RefNamed';
        customPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        customPrincipal1.sequenceNumber = 1;
        custom.principals.add(customPrincipal1);
        ConnectApi.NamedCredentials.createExternalCredential(custom);
        System.runAs(new User(Id = UserInfo.getUserId())) {
            PermissionSet granted = new PermissionSet(Name = 'Sb_Ref506', Label = 'Sb_Ref506');
            insert granted;
            List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
            for (String name : new List<String>{ 'Sb_Ref506Oauth', 'Sb_Ref506Custom' }) {
                for (ConnectApi.ExternalCredentialPrincipal principal : ConnectApi.NamedCredentials.getExternalCredential(name).principals) {
                    access.add(new SetupEntityAccess(ParentId = granted.Id, SetupEntityId = principal.id));
                }
            }
            insert access;
            insert new PermissionSetAssignment(AssigneeId = UserInfo.getUserId(), PermissionSetId = granted.Id);
        }
    }

    public class Later implements Queueable {
        public void execute(QueueableContext context) {
            refresh('oauth named', cred('Sb_Ref506Oauth', 'Sb_RefNamed', 'OAuth'));
            refresh('custom', cred('Sb_Ref506Custom', 'Sb_RefNamed', 'Custom'));
            done();
        }
    }

    @IsTest(SeeAllData=true)
    static void seeAllDataInAQueuedJob() {
        make();
        Test.startTest();
        System.enqueueJob(new Later());
        Test.stopTest();
        done();
    }

    @IsTest(SeeAllData=true)
    static void seeAllDataOwnCredential() {
        try {
            make();
            log.add('made');
        } catch (Exception e) {
            log.add('make ' + said(e));
        }
        refresh('oauth named', cred('Sb_Ref506Oauth', 'Sb_RefNamed', 'OAuth'));
        refresh('oauth per user', cred('Sb_Ref506Oauth', 'Sb_RefPerUser', 'OAuth'));
        refresh('oauth unknown principal', cred('Sb_Ref506Oauth', 'Sb_Nope', 'OAuth'));
        refresh('oauth other protocol', cred('Sb_Ref506Oauth', 'Sb_RefNamed', 'Custom'));
        refresh('custom', cred('Sb_Ref506Custom', 'Sb_RefNamed', 'Custom'));
        done();
    }
}
