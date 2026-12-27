// A disabled named credential and a principal without a stored value, for a user who may use the principal (card 175 Q91, Q94).
insert new PermissionSetAssignment(AssigneeId = UserInfo.getUserId(), PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_CredAccess'].Id);
// next transaction
void call(String endpoint) {
    HttpRequest request = new HttpRequest();
    request.setEndpoint(endpoint);
    request.setMethod('GET');
    System.debug(request.getEndpoint());
    try {
        HttpResponse response = new Http().send(request);
        System.debug('sent to the host');
    } catch (Exception e) {
        System.debug(e.getMessage().containsIgnoreCase('proxy') ? e.getTypeName() + ', sent to the host' : e.getTypeName() + ' ' + e.getMessage());
    }
    System.debug(Limits.getCallouts());
}
call('callout:Sb_NamedOff/path');
call('callout:Sb_NamedFull/path');
call('callout:Sb_NamedOrder/path');
call('callout:Sb_NamedBare/path');
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE AssigneeId = :UserInfo.getUserId() AND PermissionSet.Name = 'Sb_CredAccess'];
