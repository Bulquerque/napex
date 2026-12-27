// The action of the flow Sb_Ev_One whose input is the event itself.
public class Evt_FlowList {
    @InvocableMethod(label='Evt Flow List')
    public static void run(List<Sb_Flow_Event__e> events) {
        for (Sb_Flow_Event__e e : events) {
            String id;
            try {
                id = '' + e.Id;
            } catch (Exception ex) {
                id = ex.getTypeName() + ': ' + ex.getMessage();
            }
            Evt_FlowAct.note('list size=' + events.size() + ' note=' + e.Note__c + ' replay=' + (e.ReplayId != null) + ' uuid=' + (e.EventUuid != null) + ' created=' + (e.CreatedDate != null) + ' by=' + [SELECT Name FROM User WHERE Id = :e.CreatedById].Name + ' id=' + id);
        }
    }
}
