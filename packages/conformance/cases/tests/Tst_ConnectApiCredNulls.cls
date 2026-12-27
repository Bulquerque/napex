// For a null argument in a plain test, which of the refusal and the argument check comes first.
@IsTest
private class Tst_ConnectApiCredNulls {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
        return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)') + code;
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    @IsTest
    static void updateExternalCredential() {
        try {
            ConnectApi.NamedCredentials.updateExternalCredential(null, null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteNamedCredential() {
        try {
            ConnectApi.NamedCredentials.deleteNamedCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateCredential() {
        try {
            ConnectApi.NamedCredentials.updateCredential(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteCredential() {
        try {
            ConnectApi.NamedCredentials.deleteCredential(null, null, null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void getExternalAuthIdentityProvider() {
        try {
            ConnectApi.NamedCredentials.getExternalAuthIdentityProvider(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void deleteExternalAuthIdentityProvider() {
        try {
            ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider(null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void createExternalAuthIdentityProviderCredentials() {
        try {
            ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials(null, null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }

    @IsTest
    static void updateExternalAuthIdentityProviderCredentials() {
        try {
            ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials(null, null);
            log.add('null worked');
        } catch (Exception e) {
            log.add('null ' + said(e));
        }
        done();
    }
}
