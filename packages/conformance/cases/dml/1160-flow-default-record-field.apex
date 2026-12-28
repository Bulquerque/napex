// A flow's text variable whose default is a field of $Record: what it starts with on insert and update, before and after save, filled and empty
Sb_Start__c parent = new Sb_Start__c(Name = 'parent');
insert parent;
for (String mode : new List<String>{ 'before', 'after' }) {
    Sb_Start__c filled = new Sb_Start__c(Name = 'Filled', Mode__c = mode, Text__c = 'Hello', Pick__c = 'Red', Long__c = 'one\ntwo',
        Mail__c = 'A.B@example.com', Phone__c = '(555) 010-0100', Url__c = 'example.com/A', Parent__c = parent.Id);
    Sb_Start__c empty = new Sb_Start__c(Name = 'Empty', Mode__c = mode);
    for (Sb_Start__c row : new List<Sb_Start__c>{ filled, empty }) {
        insert row;
        show(mode + ' insert ' + row.Name, mode, row.Id, parent.Id);
        row.Text__c = row.Name == 'Empty' ? null : 'Again';
        update row;
        show(mode + ' update ' + row.Name, mode, row.Id, parent.Id);
    }
}

void show(String what, String mode, Id rowId, Id parentId) {
    String fields = 'SELECT Text__c, OutName__c, OutId__c, OutText__c, OutPick__c, OutLong__c, OutMail__c, OutPhone__c, OutUrl__c, OutParent__c, OutCopy__c, OutEarly__c, OutLate__c, OutAgain__c, OutCopyEarly__c, OutMailCopy__c, OutLitCopy__c, OutLitEarly__c, OutKept__c, OutMergeEarly__c, OutMerge__c, OutNumEarly__c, OutNum__c, NullText__c, NullParent__c, NullId__c FROM Sb_Start__c';
    Sb_Start__c r = Database.query(fields + (mode == 'before' ? ' WHERE Id = :rowId' : ' WHERE Name = \'log\''));
    System.debug(what);
    System.debug(r.Text__c);
    System.debug(r.OutName__c);
    System.debug(r.OutId__c == null ? 'no id' : (r.OutId__c == String.valueOf(rowId) ? 'the id' : r.OutId__c));
    System.debug(r.OutText__c);
    System.debug(r.OutPick__c);
    System.debug(r.OutLong__c);
    System.debug(r.OutMail__c);
    System.debug(r.OutPhone__c);
    System.debug(r.OutUrl__c);
    System.debug(r.OutParent__c == null ? 'no parent' : (r.OutParent__c == String.valueOf(parentId) ? 'the parent' : r.OutParent__c));
    System.debug(r.OutCopy__c);
    System.debug(r.OutEarly__c);
    System.debug(r.OutAgain__c);
    System.debug(r.OutLate__c);
    System.debug(r.OutCopyEarly__c);
    System.debug(r.OutMailCopy__c);
    System.debug(r.OutLitCopy__c);
    System.debug(r.OutLitEarly__c);
    System.debug(r.OutKept__c);
    System.debug(r.OutMergeEarly__c);
    System.debug(r.OutMerge__c);
    System.debug(r.OutNumEarly__c);
    System.debug(r.OutNum__c);
    System.debug(r.NullText__c + ' ' + r.NullParent__c + ' ' + r.NullId__c);
    if (mode == 'after') delete r;
}
