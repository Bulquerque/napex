// What an Apex action's List<Id> and List<String> inputs hold when an Invocable.Action is given the other, and what it hands back.
Id i = '001000000000001';
String s15 = '001000000000001';
void attempt(String label, String name, Object value) {
    try {
        Invocable.Action action = Invocable.Action.createCustomAction('apex', 'Sb_IdLists');
        action.setInvocationParameter(name, value);
        Invocable.Action.Result ran = action.invoke()[0];
        for (Invocable.Action.Error e : ran.getErrors()) System.debug(label + ' ' + e.getCode() + ' ' + e.getMessage());
        if (ran.isSuccess()) {
            Map<String, Object> out = ran.getOutputParameters();
            System.debug(label + ' ' + out.get('seen'));
            System.debug(label + ' out ' + Sb_IdLists.each(out.get('idsOut')) + ' ' + Sb_IdLists.each(out.get('textsOut')));
        }
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
attempt('ids to ids', 'ids', new List<Id>{ i });
attempt('texts to texts', 'texts', new List<String>{ s15 });
attempt('ids to texts', 'texts', new List<Id>{ i, null });
attempt('texts to ids', 'ids', new List<String>{ s15, null });
attempt('empty text to ids', 'ids', new List<String>{ '' });
attempt('boxed ids to texts', 'texts', new List<Object>{ i });
attempt('boxed texts to ids', 'ids', new List<Object>{ s15 });
