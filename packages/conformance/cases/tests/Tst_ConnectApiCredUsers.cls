// Whether a second user sees the value another user stored for a PerUserPrincipal (card 173 Q69).
@IsTest
private class Tst_ConnectApiCredUsers {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)') + code;
    }

    static User person(String tag) {
        return new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User'].Id,
            Username = 'sb' + UserInfo.getOrganizationId() + '.' + tag + '@example.com',
            Email = 'sb@example.com', Alias = 'sbtst', LastName = 'Sb',
            TimeZoneSidKey = 'America/Los_Angeles', LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US'
        );
    }

    static List<User> granted() {
        List<User> people = new List<User>{ person('one'), person('two') };
        Id principal = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredUser').principals[0].id;
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert people;
            PermissionSet grant = new PermissionSet(Name = 'Sb_TstEach', Label = 'Sb_TstEach');
            insert grant;
            insert new SetupEntityAccess(ParentId = grant.Id, SetupEntityId = principal);
            insert new List<PermissionSetAssignment>{
                new PermissionSetAssignment(PermissionSetId = grant.Id, AssigneeId = people[0].Id),
                new PermissionSetAssignment(PermissionSetId = grant.Id, AssigneeId = people[1].Id)
            };
        }
        return people;
    }

    static ConnectApi.CredentialInput own(String value) {
        ConnectApi.CredentialValueInput username = new ConnectApi.CredentialValueInput();
        username.value = value;
        username.encrypted = false;
        ConnectApi.CredentialValueInput password = new ConnectApi.CredentialValueInput();
        password.value = 'sb-dummy';
        password.encrypted = true;
        ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
        input.externalCredential = 'Sb_CredUser';
        input.principalName = 'Sb_Each';
        input.principalType = ConnectApi.CredentialPrincipalType.PerUserPrincipal;
        input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Basic;
        input.credentials = new Map<String, ConnectApi.CredentialValueInput>{ 'username' => username, 'password' => password };
        return input;
    }

    static String shown(ConnectApi.Credential c) {
        String value = c.credentials == null || !c.credentials.containsKey('username') ? '-' : c.credentials.get('username').value;
        return 'size ' + (c.credentials == null ? 'null' : String.valueOf(c.credentials.size())) + ' username ' + value + ' status ' + c.authenticationStatus;
    }

    static void look(String label) {
        try {
            log.add(label + ' ' + shown(ConnectApi.NamedCredentials.getCredential('Sb_CredUser', 'Sb_Each', ConnectApi.CredentialPrincipalType.PerUserPrincipal)));
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
    }

    static void store(String label, String value) {
        try {
            log.add(label + ' ' + shown(ConnectApi.NamedCredentials.createCredential(own(value))));
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
    }

    static void drop(String label) {
        try {
            ConnectApi.NamedCredentials.deleteCredential('Sb_CredUser', 'Sb_Each', ConnectApi.CredentialPrincipalType.PerUserPrincipal);
            log.add(label + ' deleted');
        } catch (Exception e) {
            log.add(label + ' ' + said(e));
        }
    }

    @IsTest(SeeAllData=true)
    static void twoUsers() {
        List<User> people = granted();
        System.runAs(people[0]) {
            look('one before');
            store('one create', 'sb-one');
            look('one after');
        }
        System.runAs(people[1]) {
            look('two before');
            store('two create', 'sb-two');
            look('two after');
        }
        System.runAs(people[0]) {
            look('one again');
        }
        System.runAs(people[1]) {
            drop('two delete');
            look('two gone');
        }
        System.runAs(people[0]) {
            look('one kept');
        }
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }
}
