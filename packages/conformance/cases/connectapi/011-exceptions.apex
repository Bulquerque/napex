// The ConnectApi exceptions a missing credential and Type.newInstance give, and what their methods return.
void show(Exception e) {
    System.debug(e.getTypeName());
    System.debug(e.getMessage());
    System.debug(e);
    System.debug(e instanceof ConnectApi.ConnectApiException);
    System.debug(e instanceof ConnectApi.NotFoundException);
    System.debug(e instanceof ConnectApi.RateLimitException);
    if (e instanceof ConnectApi.ConnectApiException) {
        System.debug(((ConnectApi.ConnectApiException) e).getErrorCode());
    }
    if (e instanceof ConnectApi.RateLimitException) {
        System.debug(((ConnectApi.RateLimitException) e).getErrorCode());
    }
    System.debug(e.getCause());
    System.debug(e.getStackTraceString());
}
try {
    ConnectApi.NamedCredentials.getNamedCredential('Sb_Nope');
} catch (Exception e) {
    show(e);
}
try {
    ConnectApi.NamedCredentials.createNamedCredential(new ConnectApi.NamedCredentialInput());
} catch (Exception e) {
    show(e);
}
for (String name : new List<String>{ 'ConnectApiException', 'NotFoundException', 'RateLimitException' }) {
    try {
        Exception made = (Exception) Type.forName('ConnectApi.' + name).newInstance();
        show(made);
        made.setMessage('sb');
        System.debug(made.getMessage());
        throw made;
    } catch (ConnectApi.NotFoundException e) {
        System.debug('caught NotFoundException');
    } catch (ConnectApi.RateLimitException e) {
        System.debug('caught RateLimitException');
    } catch (ConnectApi.ConnectApiException e) {
        System.debug('caught ConnectApiException');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
