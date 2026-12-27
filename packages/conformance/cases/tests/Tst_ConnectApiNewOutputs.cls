// What each property of a new output object holds in a test.
@IsTest
private class Tst_ConnectApiNewOutputs {
    @IsTest
    static void credential() {
        List<String> out = new List<String>();
        ConnectApi.Credential o = new ConnectApi.Credential();
        out.add('' + 'authenticationProtocol=' + o.authenticationProtocol);
        out.add('' + 'authenticationProtocolVariant=' + o.authenticationProtocolVariant);
        out.add('' + 'authenticationStatus=' + o.authenticationStatus);
        out.add('' + 'credentials=' + o.credentials);
        out.add('' + 'externalCredential=' + o.externalCredential);
        out.add('' + 'fingerprint=' + o.fingerprint);
        out.add('' + 'principalName=' + o.principalName);
        out.add('' + 'principalType=' + o.principalType);
        out.add('' + 'revision=' + o.revision);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void credentialValue() {
        List<String> out = new List<String>();
        ConnectApi.CredentialValue o = new ConnectApi.CredentialValue();
        out.add('' + 'encrypted=' + o.encrypted);
        out.add('' + 'id=' + o.id);
        out.add('' + 'revision=' + o.revision);
        out.add('' + 'value=' + o.value);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void credentialCustomHeader() {
        List<String> out = new List<String>();
        ConnectApi.CredentialCustomHeader o = new ConnectApi.CredentialCustomHeader();
        out.add('' + 'headerName=' + o.headerName);
        out.add('' + 'headerValue=' + o.headerValue);
        out.add('' + 'id=' + o.id);
        out.add('' + 'sequenceNumber=' + o.sequenceNumber);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredential() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredential o = new ConnectApi.ExternalCredential();
        out.add('' + 'authenticationProtocol=' + o.authenticationProtocol);
        out.add('' + 'authenticationProtocolVariant=' + o.authenticationProtocolVariant);
        out.add('' + 'authenticationStatus=' + o.authenticationStatus);
        out.add('' + 'createdByNamespace=' + o.createdByNamespace);
        out.add('' + 'customHeaders=' + o.customHeaders);
        out.add('' + 'developerName=' + o.developerName);
        out.add('' + 'id=' + o.id);
        out.add('' + 'masterLabel=' + o.masterLabel);
        out.add('' + 'parameters=' + o.parameters);
        out.add('' + 'principals=' + o.principals);
        out.add('' + 'relatedNamedCredentials=' + o.relatedNamedCredentials);
        out.add('' + 'url=' + o.url);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialParameter() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialParameter o = new ConnectApi.ExternalCredentialParameter();
        out.add('' + 'id=' + o.id);
        out.add('' + 'parameterDescription=' + o.parameterDescription);
        out.add('' + 'parameterName=' + o.parameterName);
        out.add('' + 'parameterType=' + o.parameterType);
        out.add('' + 'parameterValue=' + o.parameterValue);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialPrincipal() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialPrincipal o = new ConnectApi.ExternalCredentialPrincipal();
        out.add('' + 'authenticationStatus=' + o.authenticationStatus);
        out.add('' + 'id=' + o.id);
        out.add('' + 'parameters=' + o.parameters);
        out.add('' + 'principalAccess=' + o.principalAccess);
        out.add('' + 'principalName=' + o.principalName);
        out.add('' + 'principalType=' + o.principalType);
        out.add('' + 'sequenceNumber=' + o.sequenceNumber);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialPrincipalAccess() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialPrincipalAccess o = new ConnectApi.ExternalCredentialPrincipalAccess();
        out.add('' + 'developerName=' + o.developerName);
        out.add('' + 'id=' + o.id);
        out.add('' + 'type=' + o.type);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialList() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialList o = new ConnectApi.ExternalCredentialList();
        out.add('' + 'externalCredentials=' + o.externalCredentials);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredential() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredential o = new ConnectApi.NamedCredential();
        out.add('' + 'calloutOptions=' + o.calloutOptions);
        out.add('' + 'calloutStatus=' + o.calloutStatus);
        out.add('' + 'calloutUrl=' + o.calloutUrl);
        out.add('' + 'createdByNamespace=' + o.createdByNamespace);
        out.add('' + 'customHeaders=' + o.customHeaders);
        out.add('' + 'description=' + o.description);
        out.add('' + 'developerName=' + o.developerName);
        out.add('' + 'externalCredentials=' + o.externalCredentials);
        out.add('' + 'id=' + o.id);
        out.add('' + 'masterLabel=' + o.masterLabel);
        out.add('' + 'networkConnection=' + o.networkConnection);
        out.add('' + 'parameters=' + o.parameters);
        out.add('' + 'type=' + o.type);
        out.add('' + 'url=' + o.url);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredentialCalloutOptions() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredentialCalloutOptions o = new ConnectApi.NamedCredentialCalloutOptions();
        out.add('' + 'allowMergeFieldsInBody=' + o.allowMergeFieldsInBody);
        out.add('' + 'allowMergeFieldsInHeader=' + o.allowMergeFieldsInHeader);
        out.add('' + 'generateAuthorizationHeader=' + o.generateAuthorizationHeader);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredentialParameter() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredentialParameter o = new ConnectApi.NamedCredentialParameter();
        out.add('' + 'id=' + o.id);
        out.add('' + 'managedByFeatureCapabilities=' + o.managedByFeatureCapabilities);
        out.add('' + 'parameterName=' + o.parameterName);
        out.add('' + 'parameterType=' + o.parameterType);
        out.add('' + 'parameterValue=' + o.parameterValue);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void oAuthCredentialAuthUrl() {
        List<String> out = new List<String>();
        ConnectApi.OAuthCredentialAuthUrl o = new ConnectApi.OAuthCredentialAuthUrl();
        out.add('' + 'authenticationUrl=' + o.authenticationUrl);
        out.add('' + 'externalCredential=' + o.externalCredential);
        out.add('' + 'principalName=' + o.principalName);
        out.add('' + 'principalType=' + o.principalType);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalAuthIdentityProvider() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProvider o = new ConnectApi.ExternalAuthIdentityProvider();
        out.add('' + 'authenticationFlow=' + o.authenticationFlow);
        out.add('' + 'authenticationProtocol=' + o.authenticationProtocol);
        out.add('' + 'authorizeUrl=' + o.authorizeUrl);
        out.add('' + 'callbackUrl=' + o.callbackUrl);
        out.add('' + 'clientAuthentication=' + o.clientAuthentication);
        out.add('' + 'createdByNamespace=' + o.createdByNamespace);
        out.add('' + 'credentials=' + o.credentials);
        out.add('' + 'description=' + o.description);
        out.add('' + 'fullName=' + o.fullName);
        out.add('' + 'id=' + o.id);
        out.add('' + 'label=' + o.label);
        out.add('' + 'parameters=' + o.parameters);
        out.add('' + 'standardExternalIdentityProvider=' + o.standardExternalIdentityProvider);
        out.add('' + 'tokenUrl=' + o.tokenUrl);
        out.add('' + 'url=' + o.url);
        out.add('' + 'userInfoUrl=' + o.userInfoUrl);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalAuthIdentityProviderCredentials() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProviderCredentials o = new ConnectApi.ExternalAuthIdentityProviderCredentials();
        out.add('' + 'credentials=' + o.credentials);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalAuthIdentityProviderCredential() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProviderCredential o = new ConnectApi.ExternalAuthIdentityProviderCredential();
        out.add('' + 'credentialName=' + o.credentialName);
        out.add('' + 'credentialValue=' + o.credentialValue);
        out.add('' + 'encrypted=' + o.encrypted);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalAuthIdentityProviderParameter() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProviderParameter o = new ConnectApi.ExternalAuthIdentityProviderParameter();
        out.add('' + 'parameterName=' + o.parameterName);
        out.add('' + 'parameterType=' + o.parameterType);
        out.add('' + 'parameterValue=' + o.parameterValue);
        out.add('' + 'sequenceNumber=' + o.sequenceNumber);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredentialParameterManagedByFeatureCapabilities() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredentialParameterManagedByFeatureCapabilities o = new ConnectApi.NamedCredentialParameterManagedByFeatureCapabilities();
        out.add('' + 'globalNamedPrincipalCredential=' + o.globalNamedPrincipalCredential);
        out.add('' + 'managedFeatureEnabledCallout=' + o.managedFeatureEnabledCallout);
        out.add('' + 'readOnlyNamedCredential=' + o.readOnlyNamedCredential);
        out.add('' + 'systemUserNamedCredential=' + o.systemUserNamedCredential);
        System.assertEquals('', String.join(out, '\n'));
    }
}
