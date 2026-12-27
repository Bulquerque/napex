// The rows of AssignmentRule, which code reads to name a rule in DmlOptions: one for the rule Sb_Case_Assign of source.
for (AssignmentRule r : [SELECT Id, Name, SobjectType, Active FROM AssignmentRule WHERE Active = true]) {
    System.debug(r.Name + ' ' + r.SobjectType + ' ' + r.Active + ' ' + String.valueOf(r.Id).left(3));
}
