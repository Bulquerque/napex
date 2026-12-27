trigger Sb_Run218Trigger on Account (before insert) {
    for (Account record : Trigger.new) {
        if (record.Name == 'Sb_Run218 write') {
            Sb_Run218Writes.write('Sb_Run218t');
        } else if (record.Name == 'Sb_Run218 enqueue') {
            System.enqueueJob(new Sb_Run218Queue('Sb_Run218e', false));
        }
    }
}
