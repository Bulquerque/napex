// the same for a user in Paris: which day does a flow's Date variable hold after it is given a Datetime: by an assignment, as an input from Apex or as an input from a parent flow? The org deploys no Add of a Datetime to a Date collection. (#356)
for (Datetime at : new List<Datetime>{ Datetime.newInstanceGmt(2024, 3, 5, 3, 0, 0), Datetime.newInstanceGmt(2024, 3, 5, 23, 30, 0) }) {
    System.debug(UserInfo.getTimeZone().getID() + ' at ' + at.formatGmt('yyyy-MM-dd HH:mm'));
    for (String mode : new String[]{ 'assign', 'input', 'sub' }) {
        Map<String, Object> inputs = new Map<String, Object>{ 'vMode' => mode };
        inputs.put(mode == 'input' ? 'vDay' : 'vAt', at);
        try {
            Flow.Interview i = Flow.Interview.createInterview(mode == 'sub' ? 'Sb_Date_Var_Parent' : 'Sb_Date_Var', inputs);
            i.start();
            Object day = mode == 'sub' ? null : i.getVariableValue('vDay');
            System.debug(mode + ' day ' + JSON.serialize(day) + ' text ' + i.getVariableValue('vOut'));
        } catch (Exception e) {
            System.debug(mode + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }
}
insert new Sb_FlowDate__c(Name = 'tmpl', Day__c = Date.newInstance(2024, 1, 9));
for (String mode : new String[]{ 'field', 'formula' }) {
    Flow.Interview i = Flow.Interview.createInterview('Sb_Date_Var', new Map<String, Object>{ 'vMode' => mode });
    i.start();
    System.debug(mode + ' text ' + i.getVariableValue('vOut'));
}
// user: da_DK
