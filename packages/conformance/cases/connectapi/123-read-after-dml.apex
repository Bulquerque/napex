// Whether each read still answers after uncommitted DML (card 170 Q31).
insert new Account(Name = 'sb');
try {
    System.debug(ConnectApi.NamedCredentials.getExternalCredential('Sb_CredCustom').developerName);
    System.debug(ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedFull').developerName);
    System.debug(ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials.size() > 0);
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
delete [SELECT Id FROM Account WHERE Name = 'sb'];
