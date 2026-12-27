// valueOf of an unknown, empty, null and differently cased name.
void shows(String name) {
    try {
        System.debug(ConnectApi.CredentialPrincipalType.valueOf(name));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
shows('NamedPrincipal');
shows('namedprincipal');
shows('NAMEDPRINCIPAL');
shows(' NamedPrincipal');
shows('Nope');
shows('');
shows(null);
try { ConnectApi.CredentialAuthenticationProtocol.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.CredentialAuthenticationProtocolVariant.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.CredentialAuthenticationStatus.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.ExternalCredentialParameterType.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.ExternalCredentialPrincipalAccessType.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.NamedCredentialType.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.NamedCredentialParameterType.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.CalloutStatus.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.IdentityProviderAuthFlow.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.IdentityProviderAuthProtocol.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.IdentityProviderClientAuth.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { ConnectApi.ExternalAuthIdentityProviderParamType.valueOf('Nope'); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug(ConnectApi.CredentialPrincipalType.NamedPrincipal.equals('NamedPrincipal'));
System.debug(ConnectApi.CredentialPrincipalType.NamedPrincipal == ConnectApi.CredentialPrincipalType.valueOf('namedPRINCIPAL'));
