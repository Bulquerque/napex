// Texts whose first 15 characters are zeros, or zeros but for the last: what assignment, cast, Id.valueOf, instanceof, getSObjectType, an Id map key and an sObject field make of them.
for (String s : new List<String>{ '000000000000000', '000000000000001', '000000000000000AAA', '000000000000000000', '000000000000000001', '000000000000001AAA' }) {
    try { Id a = s; System.debug(s + ' assign ' + a); } catch (Exception e) { System.debug(s + ' assign ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug(s + ' cast ' + (Id) s); } catch (Exception e) { System.debug(s + ' cast ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { Object o = s; Id a = (Id) o; System.debug(s + ' cast Object ' + a); } catch (Exception e) { System.debug(s + ' cast Object ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug(s + ' valueOf ' + Id.valueOf(s)); } catch (Exception e) { System.debug(s + ' valueOf ' + e.getTypeName() + ': ' + e.getMessage()); }
    Object boxed = s;
    System.debug(s + ' instanceof ' + (boxed instanceof Id));
    try { Id a = s; System.debug(s + ' type ' + a.getSObjectType()); } catch (Exception e) { System.debug(s + ' type ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { Account acc = new Account(); acc.put('OwnerId', s); System.debug(s + ' put ' + acc.OwnerId); } catch (Exception e) { System.debug(s + ' put ' + e.getTypeName() + ': ' + e.getMessage()); }
}
try {
    Map<Id, String> byId = new Map<Id, String>{ '000000000000000001' => 'one', '000000000000000002' => 'two', '000000000000000003' => 'three' };
    System.debug('map ' + byId.size() + ' ' + byId.get('000000000000000001') + ' ' + byId.get('000000000000000002') + ' ' + byId.keySet());
} catch (Exception e) { System.debug('map ' + e.getTypeName() + ': ' + e.getMessage()); }
try {
    Id one = '000000000000000001';
    Id two = '000000000000000002';
    Object boxedOne = one;
    System.debug('equals ' + (one == two) + ' ' + (one == '000000000000000001') + ' ' + (one == '000000000000000AAA') + ' ' + one.equals(two) + ' ' + (boxedOne == (Object) two) + ' ' + new Set<Id>{ one, two }.size() + ' ' + new List<Id>{ one }.contains(two));
} catch (Exception e) { System.debug('equals ' + e.getTypeName() + ': ' + e.getMessage()); }
try {
    List<Id> ids = new List<Id>{ '000000000000000001', '000000000000000AAA' };
    ids.add('000000000000000002');
    System.debug('list ' + ids);
} catch (Exception e) { System.debug('list ' + e.getTypeName() + ': ' + e.getMessage()); }
try {
    System.debug('query ' + [SELECT COUNT() FROM Account WHERE Id = '000000000000000001']);
} catch (Exception e) { System.debug('query ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Account acc = new Account(OwnerId = '000000000000000001'); acc.OwnerId = '000000000000000'; System.debug('field ' + acc.OwnerId); } catch (Exception e) { System.debug('field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json ' + ((Account) JSON.deserialize('{"Id":"000000000000000"}', Account.class)).Id); } catch (Exception e) { System.debug('json ' + e.getTypeName() + ': ' + e.getMessage()); }
