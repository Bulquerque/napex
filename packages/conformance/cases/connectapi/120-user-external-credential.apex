// Whether UserExternalCredential and ExternalCredential exist in describe and SOQL (card 170 Q29).
for (String name : new List<String>{ 'UserExternalCredential', 'ExternalCredential', 'ExternalCredentialParameter', 'NamedCredential' }) {
    System.debug(name + ' ' + (Schema.getGlobalDescribe().get(name) != null));
    try {
        System.debug(Database.query('SELECT Id FROM ' + name + ' LIMIT 1').size());
    } catch (Exception e) {
        System.debug(e.getTypeName() + ' ' + e.getMessage());
    }
}
