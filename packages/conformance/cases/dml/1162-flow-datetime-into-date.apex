// a flow that writes a Datetime to a Date field writes its day in GMT, not the day of the running user (Los Angeles), from every element, null included; Apex still refuses the assignment (#356)
List<String> modes = new List<String>{ 'before', 'create', 'filtered', 'record', 'variable', 'datevar' };
List<Datetime> times = new List<Datetime>{ Datetime.newInstanceGmt(2024, 3, 5, 3, 0, 0), Datetime.newInstanceGmt(2024, 3, 5, 23, 30, 0), null };
for (Datetime at : times) {
    System.debug('at ' + (at == null ? 'null' : at.formatGmt('yyyy-MM-dd HH:mm')));
    System.debug(UserInfo.getTimeZone().getID() + ' day ' + (at == null ? 'null' : at.format('yyyy-MM-dd')));
    for (String mode : modes) {
        delete [SELECT Id FROM Sb_FlowDate__c];
        Sb_FlowDate__c row = new Sb_FlowDate__c(Name = mode, Mode__c = mode, At__c = at, Day__c = Date.newInstance(2000, 1, 1));
        try {
            insert row;
            Boolean own = mode == 'before' || mode == 'filtered' || mode == 'record' || mode == 'variable';
            for (Sb_FlowDate__c r : [SELECT Day__c, Now__c FROM Sb_FlowDate__c WHERE Mode__c = :(own ? mode : 'made_' + mode)]) {
                System.debug(mode + ' ' + r.Day__c + (mode == 'datevar' ? '' : ' today ' + (r.Now__c == Date.today())));
            }
        } catch (Exception e) {
            System.debug(mode + ' ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
try {
    new Sb_FlowDate__c().put('Day__c', Datetime.newInstanceGmt(2024, 3, 5, 3, 0, 0));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
