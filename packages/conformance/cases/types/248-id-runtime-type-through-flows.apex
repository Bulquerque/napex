// The runtime type an Object shows for the Ids a flow hands over: as variables of an interview, of an Invocable.Action, and as the fields an Apex action gets.
Account a = new Account(Name = 'SbIdFlow');
insert a;
a = [SELECT Id, Name, OwnerId FROM Account WHERE Id = :a.Id];
Id i = a.Id;
String text = a.Id;
void attempt(String label, Map<String, Object> inputs) {
    try {
        Flow.Interview one = Flow.Interview.createInterview('Sb_IdTypes', inputs);
        one.start();
        System.debug(label + ' ' + Sb_IdTypes.k(one.getVariableValue('vIn')) + ' ' + Sb_IdTypes.k(one.getVariableValue('vText')));
        for (Object o : (List<Object>) one.getVariableValue('vList')) System.debug(label + ' list ' + Sb_IdTypes.k(o));
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
attempt('id into a text', new Map<String, Object>{ 'vIn' => i, 'vRec' => a });
attempt('texts into texts', new Map<String, Object>{ 'vIn' => text, 'vList' => new List<String>{ text }, 'vRec' => a });
attempt('ids into texts', new Map<String, Object>{ 'vIn' => text, 'vList' => new List<Id>{ i }, 'vRec' => a });
attempt('boxed ids into texts', new Map<String, Object>{ 'vIn' => text, 'vList' => new List<Object>{ i }, 'vRec' => a });
Invocable.Action refused = Invocable.Action.createCustomAction('flow', 'Sb_IdTypes');
refused.setInvocationParameter('vIn', i);
refused.setInvocationParameter('vRec', a);
for (Invocable.Action.Error e : refused.invoke()[0].getErrors()) System.debug('action id into a text ' + e.getCode() + ' ' + e.getMessage());
Invocable.Action listed = Invocable.Action.createCustomAction('flow', 'Sb_IdTypes');
listed.setInvocationParameter('vIn', text);
listed.setInvocationParameter('vRec', a);
listed.setInvocationParameter('vList', new List<Id>{ i });
try {
    Invocable.Action.Result ran = listed.invoke()[0];
    System.debug('action ids into texts ' + ran.isSuccess());
    for (Invocable.Action.Error e : ran.getErrors()) System.debug('action ids into texts ' + e.getCode() + ' ' + e.getMessage());
    if (ran.isSuccess()) for (Object o : (List<Object>) ran.getOutputParameters().get('vList')) System.debug('action ids into texts list ' + Sb_IdTypes.k(o));
} catch (Exception e) {
    System.debug('action ids into texts ' + e.getTypeName() + ': ' + e.getMessage());
}
Flow.Interview f = Flow.Interview.createInterview('Sb_IdTypes', new Map<String, Object>{ 'vIn' => text, 'vRec' => a, 'vList' => new List<String>{ text } });
f.start();
for (String name : new List<String>{ 'vIn', 'vText', 'vFromRecord', 'vOwner', 'vFoundId', 'vAutoId', 'vNewId', 'vSeen', 'vApexId', 'vApexText' }) {
    System.debug(name + ' ' + Sb_IdTypes.k(f.getVariableValue(name)));
}
System.debug('record ' + Sb_IdTypes.k(((SObject) f.getVariableValue('vRec')).get('Id')) + ' ' + Sb_IdTypes.k(((SObject) f.getVariableValue('vFound')).get('Id')));
for (Object o : (List<Object>) f.getVariableValue('vList')) System.debug('list ' + Sb_IdTypes.k(o));
System.debug(f.getVariableValue('vSeen'));
Invocable.Action action = Invocable.Action.createCustomAction('apex', 'Sb_IdTypes');
action.setInvocationParameter('recordId', i);
action.setInvocationParameter('text', i);
action.setInvocationParameter('idFromText', text);
action.setInvocationParameter('textFromText', text);
Invocable.Action.Result ran = action.invoke()[0];
for (Invocable.Action.Error e : ran.getErrors()) System.debug('apex action ' + e.getCode() + ' ' + e.getMessage());
Map<String, Object> out = ran.isSuccess() ? ran.getOutputParameters() : new Map<String, Object>();
System.debug('action ' + out.get('seen') + ' ' + Sb_IdTypes.k(out.get('idOut')) + ' ' + Sb_IdTypes.k(out.get('textOut')));
Invocable.Action typed = Invocable.Action.createCustomAction('apex', 'Sb_IdTypes');
typed.setInvocationParameter('recordId', text);
typed.setInvocationParameter('text', text);
Map<String, Object> given = typed.invoke()[0].getOutputParameters();
System.debug('action from texts ' + given.get('seen') + ' ' + Sb_IdTypes.k(given.get('idOut')) + ' ' + Sb_IdTypes.k(given.get('textOut')));
Invocable.Action viaFlow = Invocable.Action.createCustomAction('flow', 'Sb_IdTypes');
viaFlow.setInvocationParameter('vIn', text);
viaFlow.setInvocationParameter('vRec', a);
Map<String, Object> flowOut = viaFlow.invoke()[0].getOutputParameters();
for (String name : new List<String>{ 'vIn', 'vText', 'vFromRecord', 'vNewId', 'vApexId' }) {
    System.debug('flow action ' + name + ' ' + Sb_IdTypes.k(flowOut.get(name)));
}
Invocable.Action many = Invocable.Action.createCustomAction('apex', 'Sb_IdTypes');
many.setInvocationParameter('texts', new List<String>{ text });
Map<String, Object> back = many.invoke()[0].getOutputParameters();
System.debug('action texts ' + back.get('textsSeen'));
for (Object o : (List<Object>) back.get('idsOut')) System.debug('action ids out ' + Sb_IdTypes.k(o));
Invocable.Action bad = Invocable.Action.createCustomAction('apex', 'Sb_IdTypes');
bad.setInvocationParameter('texts', new List<Id>{ i });
for (Invocable.Action.Error e : bad.invoke()[0].getErrors()) System.debug('action ids into apex texts ' + e.getCode() + ' ' + e.getMessage());
