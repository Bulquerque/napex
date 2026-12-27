// The arguments System.scheduleBatch refuses, and the ones it takes.
void attempt(String label, Database.Batchable<SObject> job, String name, Integer minutes, Integer size) {
    try {
        String id = System.scheduleBatch(job, name, minutes, size);
        System.debug(label + ' -> ' + id.left(3));
        System.abortJob(id);
    } catch (Exception e) {
        System.debug(label + ' -> ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
void without(String label, Database.Batchable<SObject> job, String name, Integer minutes) {
    try {
        String id = System.scheduleBatch(job, name, minutes);
        System.debug(label + ' -> ' + id.left(3));
        System.abortJob(id);
    } catch (Exception e) {
        System.debug(label + ' -> ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
Database.Batchable<SObject> job = new Sb_LaterBatch();
Database.Batchable<SObject> noJob = null;
Integer none = null;
attempt('null job', noJob, 'Sb_Later a', 60, 10);
attempt('null name', job, null, 60, 10);
attempt('null minutes', job, 'Sb_Later a', none, 10);
attempt('null size', job, 'Sb_Later a', 60, none);
attempt('minutes 0', job, 'Sb_Later a', 0, 10);
attempt('minutes -1', job, 'Sb_Later a', -1, 10);
attempt('minutes 1', job, 'Sb_Later a', 1, 10);
attempt('minutes 600000', job, 'Sb_Later a', 600000, 10);
attempt('size 0', job, 'Sb_Later a', 60, 0);
attempt('size -1', job, 'Sb_Later a', 60, -1);
attempt('size 2000', job, 'Sb_Later a', 60, 2000);
attempt('size 2001', job, 'Sb_Later a', 60, 2001);
attempt('size 100000', job, 'Sb_Later a', 60, 100000);
attempt('minutes 0 and size 0', job, 'Sb_Later a', 0, 0);
attempt('null job, minutes 0, size 0', noJob, 'Sb_Later a', 0, 0);
attempt('null name, size 0', job, null, 60, 0);
without('three, null job', noJob, 'Sb_Later a', 60);
without('three, null name', job, null, 60);
without('three, null minutes', job, 'Sb_Later a', none);
without('three, minutes 0', job, 'Sb_Later a', 0);
System.debug('-- a name already scheduled');
String held = System.scheduleBatch(job, 'Sb_Later held', 60, 10);
attempt('same name', job, 'Sb_Later held', 60, 10);
attempt('same name in capitals', job, 'SB_LATER HELD', 60, 10);
attempt('same name, size 0', job, 'Sb_Later held', 60, 0);
attempt('same name, minutes 0', job, 'Sb_Later held', 0, 10);
without('three, same name', job, 'Sb_Later held', 60);
System.abortJob(held);
attempt('name free after abort', job, 'Sb_Later held', 60, 10);
System.debug('-- which refusal comes first');
attempt('null job, null name', noJob, null, 60, 10);
attempt('null job, null minutes', noJob, 'Sb_Later a', none, 10);
attempt('null job, minutes -1', noJob, 'Sb_Later a', -1, 10);
attempt('null job, null size', noJob, 'Sb_Later a', 60, none);
attempt('null name, null minutes', job, null, none, 10);
attempt('null name, minutes -1', job, null, -1, 10);
attempt('null minutes, size 0', job, 'Sb_Later a', none, 0);
attempt('null minutes, null size', job, 'Sb_Later a', none, none);
without('three, null job, null name', noJob, null, 60);
String order = System.scheduleBatch(job, 'Sb_Later order', 60, 10);
attempt('same name, minutes -1', job, 'Sb_Later order', -1, 10);
attempt('same name, null job', noJob, 'Sb_Later order', 60, 10);
System.debug('-- System.schedule shares the names');
try {
    System.schedule('Sb_Later order', '0 0 0 1 1 ? 2099', new Sb_LaterSched());
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
String capitals = System.schedule('SB_LATER ORDER', '0 0 0 1 1 ? 2099', new Sb_LaterSched());
System.debug('capitals -> ' + capitals.left(3));
System.abortJob(capitals);
System.abortJob(order);
