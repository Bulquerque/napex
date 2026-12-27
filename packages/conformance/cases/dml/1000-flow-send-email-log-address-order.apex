// The order a logged flow Send Email lists several addresses in.
String who(Id x, Map<Id, String> names) {
    return x == null ? 'null' : names.containsKey(x) ? names.get(x) : 'another ' + x.getSObjectType();
}
String flat(String s, String me) {
    return s == null ? 'null' : s.replace('\r', '').replace('\n', '\\n').replaceAll('(?i)' + me, 'me');
}
void logged(String label, Map<String, Object> inputs, Map<Id, String> names, Set<Id> seen) {
    String me = UserInfo.getUserEmail().replace('.', '\\.').replace('+', '\\+');
    inputs.put('vSubject', label);
    inputs.put('vBody', 'first line\nsecond <b>line</b>');
    Integer before = Limits.getEmailInvocations();
    try {
        Flow.Interview.createInterview('Sb_Email_Log', inputs).start();
        System.debug(label + ' sent, invocations ' + (Limits.getEmailInvocations() - before));
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + flat(e.getMessage(), me) + ', invocations ' + (Limits.getEmailInvocations() - before));
    }
    for (Task t : [SELECT Id, Subject, Status, Priority, TaskSubtype, IsClosed, WhoId, WhatId, OwnerId, ActivityDate, Description FROM Task WHERE Id NOT IN :seen ORDER BY Subject]) {
        seen.add(t.Id);
        names.put(t.Id, 'the task');
        System.debug(label + ' Task ' + t.Subject + '|' + t.Status + '|' + t.Priority + '|' + t.TaskSubtype + '|' + t.IsClosed + '|who ' + who(t.WhoId, names) + '|what ' + who(t.WhatId, names) + '|owner ' + who(t.OwnerId, names) + '|due ' + (t.ActivityDate == null ? 'null' : String.valueOf(Date.today().daysBetween(t.ActivityDate))) + '|' + flat(t.Description, me));
    }
    for (EmailMessage m : [SELECT Id, Subject, ToAddress, CcAddress, BccAddress, FromAddress, FromName, ValidatedFromAddress, Status, Incoming, TextBody, HtmlBody, RelatedToId, ActivityId, MessageDate FROM EmailMessage WHERE Id NOT IN :seen ORDER BY Subject]) {
        seen.add(m.Id);
        System.debug(label + ' EmailMessage ' + m.Subject + '|to ' + m.ToAddress + '|cc ' + m.CcAddress + '|bcc ' + m.BccAddress + '|from ' + flat(m.FromAddress, me) + '|from name ' + (m.FromName == null ? 'null' : String.valueOf(m.FromName == UserInfo.getName())) + '|validated ' + flat(m.ValidatedFromAddress, me) + '|' + m.Status + '|' + m.Incoming + '|text ' + flat(m.TextBody, me) + '|html ' + flat(m.HtmlBody, me) + '|related ' + who(m.RelatedToId, names) + '|activity ' + who(m.ActivityId, names) + '|dated ' + (m.MessageDate != null));
        for (EmailMessageRelation r : [SELECT RelationType, RelationId, RelationAddress, RelationObjectType FROM EmailMessageRelation WHERE EmailMessageId = :m.Id ORDER BY RelationType, RelationAddress]) {
            System.debug(label + ' relation ' + r.RelationType + '|' + who(r.RelationId, names) + '|' + flat(r.RelationAddress, me) + '|' + r.RelationObjectType);
        }
    }
}

Map<Id, String> names = new Map<Id, String>{ UserInfo.getUserId() => 'me' };
Set<Id> seen = new Set<Id>();
logged('X one field', new Map<String, Object>{ 'vLog' => true, 'vTo' => 'sandbar-c@example.com,sandbar-a@example.com,sandbar-b@example.com' }, names, seen);
logged('Y collection', new Map<String, Object>{ 'vLog' => true, 'vList1' => 'sandbar-b@example.com', 'vList2' => 'sandbar-a@example.com' }, names, seen);
logged('Z both', new Map<String, Object>{ 'vLog' => true, 'vTo' => 'sandbar-m@example.com', 'vList1' => 'sandbar-z@example.com', 'vList2' => 'sandbar-a@example.com' }, names, seen);
