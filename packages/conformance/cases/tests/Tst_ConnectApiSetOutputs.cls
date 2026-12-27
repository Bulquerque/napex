// Each property of an output object, set in Apex and read back.
@IsTest
private class Tst_ConnectApiSetOutputs {
    @IsTest
    static void credential() {
        List<String> out = new List<String>();
        ConnectApi.Credential o = new ConnectApi.Credential();
        try {
            o.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.values()[0];
            out.add('' + 'authenticationProtocol=' + o.authenticationProtocol);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.authenticationProtocolVariant = ConnectApi.CredentialAuthenticationProtocolVariant.values()[0];
            out.add('' + 'authenticationProtocolVariant=' + o.authenticationProtocolVariant);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.authenticationStatus = ConnectApi.CredentialAuthenticationStatus.values()[0];
            out.add('' + 'authenticationStatus=' + o.authenticationStatus);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.credentials = new Map<String,ConnectApi.CredentialValue>();
            out.add('' + 'credentials=' + o.credentials);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.externalCredential = 'sb-externalCredential';
            out.add('' + 'externalCredential=' + o.externalCredential);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.fingerprint = 'sb-fingerprint';
            out.add('' + 'fingerprint=' + o.fingerprint);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalName = 'sb-principalName';
            out.add('' + 'principalName=' + o.principalName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalType = ConnectApi.CredentialPrincipalType.values()[0];
            out.add('' + 'principalType=' + o.principalType);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.revision = 7;
            out.add('' + 'revision=' + o.revision);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void credentialValue() {
        List<String> out = new List<String>();
        ConnectApi.CredentialValue o = new ConnectApi.CredentialValue();
        try {
            o.encrypted = true;
            out.add('' + 'encrypted=' + o.encrypted);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.revision = 7;
            out.add('' + 'revision=' + o.revision);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.value = 'sb-value';
            out.add('' + 'value=' + o.value);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void credentialCustomHeader() {
        List<String> out = new List<String>();
        ConnectApi.CredentialCustomHeader o = new ConnectApi.CredentialCustomHeader();
        try {
            o.headerName = 'sb-headerName';
            out.add('' + 'headerName=' + o.headerName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.headerValue = 'sb-headerValue';
            out.add('' + 'headerValue=' + o.headerValue);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.sequenceNumber = 7;
            out.add('' + 'sequenceNumber=' + o.sequenceNumber);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredential() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredential o = new ConnectApi.ExternalCredential();
        try {
            o.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.values()[0];
            out.add('' + 'authenticationProtocol=' + o.authenticationProtocol);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.authenticationProtocolVariant = ConnectApi.CredentialAuthenticationProtocolVariant.values()[0];
            out.add('' + 'authenticationProtocolVariant=' + o.authenticationProtocolVariant);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.authenticationStatus = ConnectApi.CredentialAuthenticationStatus.values()[0];
            out.add('' + 'authenticationStatus=' + o.authenticationStatus);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.createdByNamespace = 'sb-createdByNamespace';
            out.add('' + 'createdByNamespace=' + o.createdByNamespace);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.customHeaders = new List<ConnectApi.CredentialCustomHeader>();
            out.add('' + 'customHeaders=' + o.customHeaders);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.developerName = 'sb-developerName';
            out.add('' + 'developerName=' + o.developerName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.masterLabel = 'sb-masterLabel';
            out.add('' + 'masterLabel=' + o.masterLabel);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameters = new List<ConnectApi.ExternalCredentialParameter>();
            out.add('' + 'parameters=' + o.parameters);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principals = new List<ConnectApi.ExternalCredentialPrincipal>();
            out.add('' + 'principals=' + o.principals);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.relatedNamedCredentials = new List<ConnectApi.NamedCredential>();
            out.add('' + 'relatedNamedCredentials=' + o.relatedNamedCredentials);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.url = 'sb-url';
            out.add('' + 'url=' + o.url);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialParameter() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialParameter o = new ConnectApi.ExternalCredentialParameter();
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterDescription = 'sb-parameterDescription';
            out.add('' + 'parameterDescription=' + o.parameterDescription);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterName = 'sb-parameterName';
            out.add('' + 'parameterName=' + o.parameterName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterType = ConnectApi.ExternalCredentialParameterType.values()[0];
            out.add('' + 'parameterType=' + o.parameterType);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterValue = 'sb-parameterValue';
            out.add('' + 'parameterValue=' + o.parameterValue);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialPrincipal() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialPrincipal o = new ConnectApi.ExternalCredentialPrincipal();
        try {
            o.authenticationStatus = ConnectApi.CredentialAuthenticationStatus.values()[0];
            out.add('' + 'authenticationStatus=' + o.authenticationStatus);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameters = new List<ConnectApi.ExternalCredentialParameter>();
            out.add('' + 'parameters=' + o.parameters);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalAccess = new List<ConnectApi.ExternalCredentialPrincipalAccess>();
            out.add('' + 'principalAccess=' + o.principalAccess);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalName = 'sb-principalName';
            out.add('' + 'principalName=' + o.principalName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalType = ConnectApi.CredentialPrincipalType.values()[0];
            out.add('' + 'principalType=' + o.principalType);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.sequenceNumber = 7;
            out.add('' + 'sequenceNumber=' + o.sequenceNumber);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialPrincipalAccess() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialPrincipalAccess o = new ConnectApi.ExternalCredentialPrincipalAccess();
        try {
            o.developerName = 'sb-developerName';
            out.add('' + 'developerName=' + o.developerName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.type = ConnectApi.ExternalCredentialPrincipalAccessType.values()[0];
            out.add('' + 'type=' + o.type);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void externalCredentialList() {
        List<String> out = new List<String>();
        ConnectApi.ExternalCredentialList o = new ConnectApi.ExternalCredentialList();
        try {
            o.externalCredentials = new List<ConnectApi.ExternalCredential>();
            out.add('' + 'externalCredentials=' + o.externalCredentials);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredential() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredential o = new ConnectApi.NamedCredential();
        try {
            o.calloutOptions = new ConnectApi.NamedCredentialCalloutOptions();
            out.add('' + 'calloutOptions=' + o.calloutOptions);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.calloutStatus = ConnectApi.CalloutStatus.values()[0];
            out.add('' + 'calloutStatus=' + o.calloutStatus);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.calloutUrl = 'sb-calloutUrl';
            out.add('' + 'calloutUrl=' + o.calloutUrl);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.createdByNamespace = 'sb-createdByNamespace';
            out.add('' + 'createdByNamespace=' + o.createdByNamespace);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.customHeaders = new List<ConnectApi.CredentialCustomHeader>();
            out.add('' + 'customHeaders=' + o.customHeaders);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.description = 'sb-description';
            out.add('' + 'description=' + o.description);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.developerName = 'sb-developerName';
            out.add('' + 'developerName=' + o.developerName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.externalCredentials = new List<ConnectApi.ExternalCredential>();
            out.add('' + 'externalCredentials=' + o.externalCredentials);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.masterLabel = 'sb-masterLabel';
            out.add('' + 'masterLabel=' + o.masterLabel);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.networkConnection = new ConnectApi.NetworkConnection();
            out.add('' + 'networkConnection=' + o.networkConnection);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameters = new List<ConnectApi.NamedCredentialParameter>();
            out.add('' + 'parameters=' + o.parameters);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.type = ConnectApi.NamedCredentialType.values()[0];
            out.add('' + 'type=' + o.type);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.url = 'sb-url';
            out.add('' + 'url=' + o.url);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredentialCalloutOptions() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredentialCalloutOptions o = new ConnectApi.NamedCredentialCalloutOptions();
        try {
            o.allowMergeFieldsInBody = true;
            out.add('' + 'allowMergeFieldsInBody=' + o.allowMergeFieldsInBody);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.allowMergeFieldsInHeader = true;
            out.add('' + 'allowMergeFieldsInHeader=' + o.allowMergeFieldsInHeader);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.generateAuthorizationHeader = true;
            out.add('' + 'generateAuthorizationHeader=' + o.generateAuthorizationHeader);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void namedCredentialParameter() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredentialParameter o = new ConnectApi.NamedCredentialParameter();
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.managedByFeatureCapabilities = new ConnectApi.NamedCredentialParameterManagedByFeatureCapabilities();
            out.add('' + 'managedByFeatureCapabilities=' + o.managedByFeatureCapabilities);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterName = 'sb-parameterName';
            out.add('' + 'parameterName=' + o.parameterName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterType = ConnectApi.NamedCredentialParameterType.values()[0];
            out.add('' + 'parameterType=' + o.parameterType);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterValue = 'sb-parameterValue';
            out.add('' + 'parameterValue=' + o.parameterValue);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void oAuthCredentialAuthUrl() {
        List<String> out = new List<String>();
        ConnectApi.OAuthCredentialAuthUrl o = new ConnectApi.OAuthCredentialAuthUrl();
        try {
            o.authenticationUrl = 'sb-authenticationUrl';
            out.add('' + 'authenticationUrl=' + o.authenticationUrl);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.externalCredential = 'sb-externalCredential';
            out.add('' + 'externalCredential=' + o.externalCredential);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalName = 'sb-principalName';
            out.add('' + 'principalName=' + o.principalName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.principalType = ConnectApi.CredentialPrincipalType.values()[0];
            out.add('' + 'principalType=' + o.principalType);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void idp() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProvider o = new ConnectApi.ExternalAuthIdentityProvider();
        try {
            o.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.values()[0];
            out.add('' + 'authenticationFlow=' + o.authenticationFlow);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.values()[0];
            out.add('' + 'authenticationProtocol=' + o.authenticationProtocol);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.authorizeUrl = 'sb-authorizeUrl';
            out.add('' + 'authorizeUrl=' + o.authorizeUrl);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.callbackUrl = 'sb-callbackUrl';
            out.add('' + 'callbackUrl=' + o.callbackUrl);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.clientAuthentication = ConnectApi.IdentityProviderClientAuth.values()[0];
            out.add('' + 'clientAuthentication=' + o.clientAuthentication);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.createdByNamespace = 'sb-createdByNamespace';
            out.add('' + 'createdByNamespace=' + o.createdByNamespace);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredential>();
            out.add('' + 'credentials=' + o.credentials);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.description = 'sb-description';
            out.add('' + 'description=' + o.description);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.fullName = 'sb-fullName';
            out.add('' + 'fullName=' + o.fullName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.id = '001000000000001';
            out.add('' + 'id=' + o.id);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.label = 'sb-label';
            out.add('' + 'label=' + o.label);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameters = new List<ConnectApi.ExternalAuthIdentityProviderParameter>();
            out.add('' + 'parameters=' + o.parameters);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.standardExternalIdentityProvider = 'sb-standardExternalIdentityProvider';
            out.add('' + 'standardExternalIdentityProvider=' + o.standardExternalIdentityProvider);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.tokenUrl = 'sb-tokenUrl';
            out.add('' + 'tokenUrl=' + o.tokenUrl);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.url = 'sb-url';
            out.add('' + 'url=' + o.url);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.userInfoUrl = 'sb-userInfoUrl';
            out.add('' + 'userInfoUrl=' + o.userInfoUrl);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void idpCredentials() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProviderCredentials o = new ConnectApi.ExternalAuthIdentityProviderCredentials();
        try {
            o.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredential>();
            out.add('' + 'credentials=' + o.credentials);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void idpCredential() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProviderCredential o = new ConnectApi.ExternalAuthIdentityProviderCredential();
        try {
            o.credentialName = 'sb-credentialName';
            out.add('' + 'credentialName=' + o.credentialName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.credentialValue = 'sb-credentialValue';
            out.add('' + 'credentialValue=' + o.credentialValue);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.encrypted = true;
            out.add('' + 'encrypted=' + o.encrypted);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void idpParameter() {
        List<String> out = new List<String>();
        ConnectApi.ExternalAuthIdentityProviderParameter o = new ConnectApi.ExternalAuthIdentityProviderParameter();
        try {
            o.parameterName = 'sb-parameterName';
            out.add('' + 'parameterName=' + o.parameterName);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.values()[0];
            out.add('' + 'parameterType=' + o.parameterType);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.parameterValue = 'sb-parameterValue';
            out.add('' + 'parameterValue=' + o.parameterValue);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.sequenceNumber = 7;
            out.add('' + 'sequenceNumber=' + o.sequenceNumber);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void capabilities() {
        List<String> out = new List<String>();
        ConnectApi.NamedCredentialParameterManagedByFeatureCapabilities o = new ConnectApi.NamedCredentialParameterManagedByFeatureCapabilities();
        try {
            o.globalNamedPrincipalCredential = true;
            out.add('' + 'globalNamedPrincipalCredential=' + o.globalNamedPrincipalCredential);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.managedFeatureEnabledCallout = true;
            out.add('' + 'managedFeatureEnabledCallout=' + o.managedFeatureEnabledCallout);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.readOnlyNamedCredential = true;
            out.add('' + 'readOnlyNamedCredential=' + o.readOnlyNamedCredential);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            o.systemUserNamedCredential = true;
            out.add('' + 'systemUserNamedCredential=' + o.systemUserNamedCredential);
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }
}
