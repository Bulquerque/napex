// A Case the active escalation rule Sb_Case_Escalate matches and one it does not match: what the save leaves on the row.
for (Case c : new List<Case>{ new Case(Subject = 'sb escalate'), new Case(Subject = 'sb none') }) {
    insert c;
    Case after = [SELECT Subject, IsEscalated FROM Case WHERE Id = :c.Id];
    System.debug(after.Subject + ' escalated ' + after.IsEscalated);
}
