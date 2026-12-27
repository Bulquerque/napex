// flow interview by namespace: createInterview(namespace, name, inputs) with a null, empty, blank, unknown and managed namespace, a null, empty and unknown name, and null inputs.
Savepoint sbSp = Database.setSavepoint();
Map<String, Object> inputs;
Flow.Interview itv;
for (String ns : new List<String>{ null, '', 'btcdev', 'sbnope', 'c', ' ' }) {
    String label = ns == null ? 'null' : '[' + ns + ']';
    for (String name : new List<String>{ 'Sb_Make_Trig', 'Sb_No_Such_Flow', null, '' }) {
        String what = label + ' ' + (name == null ? 'null' : '[' + name + ']');
        try {
            itv = Flow.Interview.createInterview(ns, name, new Map<String, Object>{ 'vNote' => what });
            System.debug(what + ' created ' + (itv != null));
            itv.start();
            System.debug(what + ' rows ' + [SELECT COUNT() FROM Task WHERE Subject = :what]);
        } catch (Exception e) { System.debug(what + ' ' + e.getTypeName() + ' ' + e.getMessage()); }
    }
}
try {
    itv = Flow.Interview.createInterview(null, 'sb_make_trig', new Map<String, Object>{ 'vNote' => 'lower' });
    itv.start();
    System.debug('lower rows ' + [SELECT COUNT() FROM Task WHERE Subject = 'lower']);
} catch (Exception e) { System.debug('lower ' + e.getTypeName() + ' ' + e.getMessage()); }
for (String ns : new List<String>{ null, '', 'btcdev', 'sbnope' }) {
    try {
        itv = Flow.Interview.createInterview(ns, 'Sb_Make_Trig', inputs);
        System.debug(ns + ' null inputs created ' + (itv != null));
        itv.start();
        System.debug(ns + ' null inputs started ' + (itv.getVariableValue('vRecordId') != null));
    } catch (Exception e) { System.debug(ns + ' null inputs ' + e.getTypeName() + ' ' + e.getMessage()); }
}
try { System.debug('two args null name ' + (Flow.Interview.createInterview((String) null, new Map<String, Object>()) != null)); }
catch (Exception e) { System.debug('two args null name ' + e.getTypeName() + ' ' + e.getMessage()); }
try { Flow.Interview.createInterview('Sb_Make_Trig', inputs).start(); System.debug('two args null inputs started'); }
catch (Exception e) { System.debug('two args null inputs ' + e.getTypeName() + ' ' + e.getMessage()); }
Integer i = 0;
for (String ns : new List<String>{ '  ', '\t', '\n' }) {
    i++;
    try {
        itv = Flow.Interview.createInterview(ns, 'Sb_Make_Trig', new Map<String, Object>());
        System.debug('blank ' + i + ' created ' + (itv != null));
    } catch (Exception e) { System.debug('blank ' + i + ' ' + e.getTypeName() + ' ' + e.getMessage()); }
}
try { System.debug('null name null inputs ' + (Flow.Interview.createInterview(null, null, inputs) != null)); }
catch (Exception e) { System.debug('null name null inputs ' + e.getTypeName() + ' ' + e.getMessage()); }
try { System.debug('unknown null inputs ' + (Flow.Interview.createInterview(null, 'Sb_No_Such_Flow', inputs) != null)); }
catch (Exception e) { System.debug('unknown null inputs ' + e.getTypeName() + ' ' + e.getMessage()); }
try { System.debug('two args unknown null inputs ' + (Flow.Interview.createInterview('Sb_No_Such_Flow', inputs) != null)); }
catch (Exception e) { System.debug('two args unknown null inputs ' + e.getTypeName() + ' ' + e.getMessage()); }
try { new Flow.Interview.Sb_Make_Trig(inputs).start(); System.debug('constructor null inputs started'); }
catch (Exception e) { System.debug('constructor null inputs ' + e.getTypeName() + ' ' + e.getMessage()); }
Database.rollback(sbSp);
