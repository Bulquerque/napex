// The display and SOAP type of one field or more of each schema type whose name is not its DisplayType or SOAP type.
Map<String, Schema.SObjectType> objects = Schema.getGlobalDescribe();
for (String path : new List<String>{ 'ApexLog.Body', 'Attachment.Body', 'ContentVersion.VersionData', 'Document.Body', 'StaticResource.Body', 'AsyncApexJob.State', 'Event.Subject', 'Task.Subject', 'OpportunityCompetitor.CompetitorName', 'ActivityHistory.Subject', 'OpenActivity.Subject', 'AlternativePaymentMethod.GatewayToken', 'EmailRelay.Password', 'DigitalWallet.GatewayTokenEncrypted', 'ApiEvent.Records', 'ListViewEvent.FilterCriteria', 'ListViewEvent.Records', 'PermissionSetEvent.PermissionList', 'PermissionSetEventStore.ParentIdList', 'Location.Location', 'ServiceResource.LastKnownLocation', 'ContentDocument.ContentSizeLong', 'AttachedContentDocument.ContentSizeLong', 'AppAnalyticsQueryRequest.DownloadSize', 'Contact.BuyerAttributes', 'Idea.Categories', 'QuickText.Channel', 'FlowDefinitionView.Environments', 'BusinessHours.MondayStartTime', 'Account.BillingAddress', 'Contact.MailingAddress', 'Organization.Address', 'AccountHistory.OldValue', 'AccountHistory.NewValue', 'CaseHistory.OldValue', 'CaseHistory.NewValue', 'ContactHistory.OldValue', 'ContactHistory.NewValue', 'OpportunityFieldHistory.OldValue', 'OpportunityFieldHistory.NewValue' }) {
    List<String> parts = path.split('\\.');
    Schema.SObjectType token = objects.get(parts[0]);
    if (token == null) {
        System.debug(path + ' no object');
        continue;
    }
    Schema.SObjectField field = token.getDescribe().fields.getMap().get(parts[1]);
    if (field == null) {
        System.debug(path + ' no field');
        continue;
    }
    Schema.DescribeFieldResult f = field.getDescribe();
    try {
        System.debug(path + ' type=' + f.getType() + ' property=' + f.type);
    } catch (Exception e) {
        System.debug(path + ' type ' + e.getTypeName() + ': ' + e.getMessage());
    }
    try {
        System.debug(path + ' soapType=' + f.getSoapType() + ' property=' + f.soapType);
    } catch (Exception e) {
        System.debug(path + ' soapType ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
