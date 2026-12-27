trigger Evt_FlowBeside on Sb_Flow_Event2__e (after insert) {
    List<String> notes = new List<String>();
    for (Sb_Flow_Event2__e e : Trigger.new) notes.add(e.Note__c);
    String all = String.join(notes, ',');
    Evt_FlowAct.note('trigger size=' + Trigger.size + ' [' + all + ']' + (all.contains('context') ? ' ' + Evt_FlowAct.context() : ''));
    if (all.contains('chain')) EventBus.publish(new Sb_Flow_Event__e(Note__c = 'main context'));
    if (all.contains('ttt')) throw new IllegalArgumentException('boom');
}
