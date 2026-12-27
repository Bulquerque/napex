// The sharing reasons every share object has: each token's value and type, the RowCause picklist that lists them, and the owner's row read and left out by its token.
Object owner = Schema.Sb_Private__Share.RowCause.Owner;
System.debug('string ' + (owner instanceof String));
System.debug('custom ' + Schema.Sb_Private__Share.RowCause.Owner + ' ' + Schema.Sb_Private__Share.RowCause.Manual + ' ' + Schema.Sb_Private__Share.RowCause.Rule + ' ' + Schema.Sb_Private__Share.RowCause.ImplicitChild + ' ' + Schema.Sb_Private__Share.RowCause.ImplicitParent + ' ' + Schema.Sb_Private__Share.RowCause.Team + ' ' + Schema.Sb_Private__Share.RowCause.Territory);
System.debug('standard ' + Schema.AccountShare.RowCause.Owner + ' ' + Schema.AccountShare.RowCause.Manual + ' ' + Schema.AccountShare.RowCause.Rule + ' ' + Schema.AccountShare.RowCause.ImplicitChild + ' ' + Schema.ContactShare.RowCause.ImplicitParent + ' ' + Schema.CaseShare.RowCause.Team + ' ' + Schema.LeadShare.RowCause.Territory + ' ' + Schema.OpportunityShare.RowCause.SurveyShare + ' ' + Schema.CampaignShare.RowCause.GuestRule + ' ' + Schema.UserShare.RowCause.ImplicitPerson);
System.debug('any case ' + schema.sb_readonly__share.rowcause.oWnEr + ' ' + Sb_Private__Share.RowCause.sb_reason__C);
for (Schema.DescribeFieldResult field : new List<Schema.DescribeFieldResult>{ Schema.Sb_Private__Share.RowCause.getDescribe(), Schema.Sb_Readonly__Share.RowCause.getDescribe(), Schema.AccountShare.RowCause.getDescribe() }) {
    List<String> entries = new List<String>();
    for (Schema.PicklistEntry e : field.getPicklistValues()) entries.add(e.getValue() + '=' + e.getLabel() + (e.isDefaultValue() ? ' default' : '') + (e.isActive() ? '' : ' inactive'));
    System.debug(entries.size() + ' ' + field.getType() + ' ' + String.join(entries, '|'));
}
Sb_Private__c rec = new Sb_Private__c(Name = 'owned');
insert rec;
Group g = [SELECT Id FROM Group WHERE Type = 'Organization' LIMIT 1];
insert new List<Sb_Private__Share>{
    new Sb_Private__Share(ParentId = rec.Id, UserOrGroupId = g.Id, AccessLevel = 'Read', RowCause = Schema.Sb_Private__Share.RowCause.Sb_Reason__c),
    new Sb_Private__Share(ParentId = rec.Id, UserOrGroupId = g.Id, AccessLevel = 'Read', RowCause = Schema.Sb_Private__Share.RowCause.Manual)
};
List<String> mine = new List<String>();
for (Sb_Private__Share s : [SELECT RowCause FROM Sb_Private__Share WHERE ParentId = :rec.Id AND RowCause = :Schema.Sb_Private__Share.RowCause.Owner]) mine.add(s.RowCause);
System.debug('owner rows ' + mine);
List<String> others = new List<String>();
for (Sb_Private__Share s : [SELECT RowCause FROM Sb_Private__Share WHERE ParentId = :rec.Id AND RowCause != :Schema.Sb_Private__Share.RowCause.Owner ORDER BY RowCause]) others.add(s.RowCause);
System.debug('others ' + others);
List<String> ordered = new List<String>();
for (Sb_Private__Share s : [SELECT RowCause FROM Sb_Private__Share WHERE ParentId = :rec.Id ORDER BY RowCause]) ordered.add(s.RowCause);
System.debug('ordered ' + ordered);
