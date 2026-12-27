// The display and SOAP type of the fields the standard schema types as complexvalue, on each object Apex describes.
Map<String, Schema.SObjectType> objects = Schema.getGlobalDescribe();
for (String path : new List<String>{ 'AIApplication.Metadata', 'AIApplicationConfig.Metadata', 'ApexClass.Metadata', 'ApexClass.SymbolTable', 'ApexPage.Metadata', 'ApexTrigger.Metadata', 'AsyncOperationEvent.SourceEvent', 'AsyncOperationEvent.OperationDetails', 'AsyncOperationStatus.Fields', 'AuraDefinitionBundle.Metadata', 'BrandingSet.Metadata', 'BriefcaseDefinition.Metadata', 'BusinessProcess.Metadata', 'CustomHelpMenuSection.Metadata', 'Document.Metadata', 'EmailTemplate.Metadata', 'EntityDefinition.RecordTypesSupported', 'EntityDefinition.Metadata', 'EntityParticle.ReferenceTo', 'EventRelayConfig.Metadata', 'ExternalDataSource.Metadata', 'ExternalDataSrcDescriptor.Metadata', 'FieldDefinition.ReferenceTo', 'FieldDefinition.Metadata', 'GtwyProvPaymentMethodType.Metadata', 'IPAddressRange.Metadata', 'LightningExperienceTheme.Metadata', 'LightningOnboardingConfig.Metadata', 'MLPredictionDefinition.Metadata', 'MLRecommendationDefinition.Metadata', 'NamedCredential.Metadata', 'PaymentGatewayProvider.Metadata', 'Profile.Metadata', 'Prompt.Metadata', 'RecordType.Metadata', 'RelationshipDomain.JunctionIdListNames', 'RelationshipInfo.JunctionIdListNames', 'SchedulingObjective.Metadata', 'SchedulingRule.Metadata', 'SearchLayout.FieldsDisplayed', 'SearchLayout.ButtonsDisplayed', 'StaticResource.Metadata', 'TransactionSecurityPolicy.Metadata', 'WebLink.Metadata', 'AccountChangeEvent.ChangeEventHeader', 'ContactChangeEvent.ChangeEventHeader', 'CaseChangeEvent.ChangeEventHeader' }) {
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
