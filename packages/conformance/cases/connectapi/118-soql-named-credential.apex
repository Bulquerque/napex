// SOQL on NamedCredential for each fixture, field by field (card 170 Q28).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
for (NamedCredential row : [SELECT Id, CreatedById, DeveloperName, MasterLabel, NamespacePrefix, Language, Endpoint, PrincipalType, CalloutOptionsGenerateAuthorizationHeader, CalloutOptionsAllowMergeFieldsInHeader, CalloutOptionsAllowMergeFieldsInBody, AuthProviderId, Description, JwtIssuer, JwtFormulaSubject, JwtTextSubject, JwtValidityPeriodSeconds, JwtAudience, AuthTokenEndpointUrl, IsDeleted FROM NamedCredential WHERE DeveloperName LIKE 'Sb_Named%' ORDER BY DeveloperName]) {
    System.debug(masked(row.Id));
    System.debug(row.CreatedById == UserInfo.getUserId());
    for (String field : 'DeveloperName,MasterLabel,NamespacePrefix,Language,Endpoint,PrincipalType,CalloutOptionsGenerateAuthorizationHeader,CalloutOptionsAllowMergeFieldsInHeader,CalloutOptionsAllowMergeFieldsInBody,AuthProviderId,Description,JwtIssuer,JwtFormulaSubject,JwtTextSubject,JwtValidityPeriodSeconds,JwtAudience,AuthTokenEndpointUrl,IsDeleted'.split(',')) {
        System.debug(field + '=' + masked(row.get(field)));
    }
}
for (String filter : new List<String>{ 'Endpoint = null', 'MasterLabel = \'Sb NamedFull\'', 'Description != null', 'CalloutOptionsAllowMergeFieldsInHeader = true', 'PrincipalType = \'Anonymous\'' }) {
    try {
        System.debug(Database.query('SELECT DeveloperName FROM NamedCredential WHERE DeveloperName LIKE \'Sb_Named%\' AND ' + filter + ' ORDER BY DeveloperName').size());
    } catch (Exception e) {
        System.debug(e.getTypeName() + ' ' + e.getMessage());
    }
}
