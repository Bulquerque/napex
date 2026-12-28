// Contract lists Opportunities among its child relationships, as every parent does a named child the REST describe leaves out.
List<String> found = new List<String>();
for (Schema.ChildRelationship c : Contract.SObjectType.getDescribe().getChildRelationships()) {
    String line = c.getChildSObject() + '.' + c.getField() + ' ' + c.getRelationshipName() + ' ' + c.isCascadeDelete() + ' ' + c.isRestrictedDelete();
    if (!line.contains('__')) found.add(line);
}
System.debug(found.size());
for (String line : found) System.debug(line);
Set<String> wanted = new Set<String>{ 'Account LiveChatTranscript.AccountId', 'AIApplication AIState.AiApplicationId', 'AIApplication MLMigration.V2ApplicationId', 'AIApplication MLMigration.V3ApplicationId', 'AIInsightReason AIInsightReasonMLModelFactor.InsightReasonId', 'AiJobRun AiJobRunItem.AiJobRunId', 'AiJobRun AiJobRunItem.SourceAiJobRunId', 'AssetWarranty Case.AssetWarrantyId', 'BusinessHours Case.BusinessHoursId', 'Case LiveChatTranscript.CaseId', 'Contact LiveChatTranscript.ContactId', 'ContentDocument ContentDocumentListViewMapping.ContentDocumentId', 'Contract Opportunity.ContractId', 'DataUsePurpose CommSubscription.DataUsePurposeId', 'EmailTemplate EmailContent.TemplateId', 'Entitlement Case.EntitlementId', 'Event S2XEventMap.InternalRecordId', 'FlowInterview TenantScrIstgnRmdnPlanItem.FlowInterviewId', 'Lead LiveChatTranscript.LeadId', 'ListView ContentDocumentListViewMapping.ListViewId', 'MLModel AIState.TargetId', 'MLPredictionDefinition AIState.TargetId', 'MLRecommendationDefinition AIState.TargetId', 'Opportunity Order.OpportunityId', 'Product2 Case.ProductId', 'ReturnOrderLineItem ShipmentItem.ReturnOrderLineItemId', 'ServiceContract Case.ServiceContractId', 'ServiceResource ShiftAllocationRequest.CurrentAssigneeId', 'Skill LiveChatTranscript.SkillId', 'User TenantScrIstgnContainment.TargetUserId', 'User TenantScrIstgnRmdnPlanItem.ExecutedById' };
Map<String, Schema.SObjectType> globals = Schema.getGlobalDescribe();
for (String name : new List<String>{ 'AIApplication', 'AIInsightReason', 'Account', 'AiJobRun', 'AssetWarranty', 'BusinessHours', 'Case', 'Contact', 'ContentDocument', 'Contract', 'DataUsePurpose', 'EmailTemplate', 'Entitlement', 'Event', 'FlowInterview', 'Lead', 'ListView', 'MLModel', 'MLPredictionDefinition', 'MLRecommendationDefinition', 'Opportunity', 'Product2', 'ReturnOrderLineItem', 'ServiceContract', 'ServiceResource', 'Skill', 'User' }) {
    Schema.SObjectType t = globals.get(name);
    for (Schema.ChildRelationship c : t.getDescribe().getChildRelationships()) {
        String key = t + ' ' + c.getChildSObject() + '.' + c.getField();
        if (wanted.contains(key)) System.debug(key + ' ' + c.getRelationshipName() + ' ' + c.isCascadeDelete() + ' ' + c.isRestrictedDelete());
    }
}
System.debug(Schema.getGlobalDescribe().get('Opportunity').getDescribe().fields.getMap().containsKey('contractid'));
