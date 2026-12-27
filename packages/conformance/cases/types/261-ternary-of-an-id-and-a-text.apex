// What a ternary with one Id branch and one String branch holds, by the order of the branches, the one taken and where it goes.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
String pick(Id x) { return 'id'; }
String pick(String x) { return 'string'; }
Boolean yes = true;
Boolean no = false;
Id i = '001000000000001';
Id nid;
String empty = '';
String bad = 'x';
String short15 = '001000000000002';
String nil;
try { String r = no ? i : empty; System.debug('empty id first string ' + k(r)); } catch (Exception e) { System.debug('empty id first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = no ? i : empty; System.debug('empty id first Id ' + k(r)); } catch (Exception e) { System.debug('empty id first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = no ? i : empty; System.debug('empty id first object ' + k(r)); } catch (Exception e) { System.debug('empty id first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty id first argument ' + k(no ? i : empty)); } catch (Exception e) { System.debug('empty id first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty id first overload ' + pick(no ? i : empty)); } catch (Exception e) { System.debug('empty id first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty id first concat ' + ('|' + (no ? i : empty))); } catch (Exception e) { System.debug('empty id first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = yes ? empty : i; System.debug('empty text first string ' + k(r)); } catch (Exception e) { System.debug('empty text first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = yes ? empty : i; System.debug('empty text first Id ' + k(r)); } catch (Exception e) { System.debug('empty text first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = yes ? empty : i; System.debug('empty text first object ' + k(r)); } catch (Exception e) { System.debug('empty text first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty text first argument ' + k(yes ? empty : i)); } catch (Exception e) { System.debug('empty text first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty text first overload ' + pick(yes ? empty : i)); } catch (Exception e) { System.debug('empty text first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty text first concat ' + ('|' + (yes ? empty : i))); } catch (Exception e) { System.debug('empty text first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = no ? i : bad; System.debug('bad id first string ' + k(r)); } catch (Exception e) { System.debug('bad id first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = no ? i : bad; System.debug('bad id first Id ' + k(r)); } catch (Exception e) { System.debug('bad id first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = no ? i : bad; System.debug('bad id first object ' + k(r)); } catch (Exception e) { System.debug('bad id first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('bad id first argument ' + k(no ? i : bad)); } catch (Exception e) { System.debug('bad id first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('bad id first overload ' + pick(no ? i : bad)); } catch (Exception e) { System.debug('bad id first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('bad id first concat ' + ('|' + (no ? i : bad))); } catch (Exception e) { System.debug('bad id first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = yes ? bad : i; System.debug('bad text first string ' + k(r)); } catch (Exception e) { System.debug('bad text first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = yes ? bad : i; System.debug('bad text first Id ' + k(r)); } catch (Exception e) { System.debug('bad text first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = yes ? bad : i; System.debug('bad text first object ' + k(r)); } catch (Exception e) { System.debug('bad text first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('bad text first argument ' + k(yes ? bad : i)); } catch (Exception e) { System.debug('bad text first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('bad text first overload ' + pick(yes ? bad : i)); } catch (Exception e) { System.debug('bad text first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('bad text first concat ' + ('|' + (yes ? bad : i))); } catch (Exception e) { System.debug('bad text first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = no ? i : short15; System.debug('short id first string ' + k(r)); } catch (Exception e) { System.debug('short id first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = no ? i : short15; System.debug('short id first Id ' + k(r)); } catch (Exception e) { System.debug('short id first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = no ? i : short15; System.debug('short id first object ' + k(r)); } catch (Exception e) { System.debug('short id first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('short id first argument ' + k(no ? i : short15)); } catch (Exception e) { System.debug('short id first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('short id first overload ' + pick(no ? i : short15)); } catch (Exception e) { System.debug('short id first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('short id first concat ' + ('|' + (no ? i : short15))); } catch (Exception e) { System.debug('short id first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = yes ? short15 : i; System.debug('short text first string ' + k(r)); } catch (Exception e) { System.debug('short text first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = yes ? short15 : i; System.debug('short text first Id ' + k(r)); } catch (Exception e) { System.debug('short text first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = yes ? short15 : i; System.debug('short text first object ' + k(r)); } catch (Exception e) { System.debug('short text first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('short text first argument ' + k(yes ? short15 : i)); } catch (Exception e) { System.debug('short text first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('short text first overload ' + pick(yes ? short15 : i)); } catch (Exception e) { System.debug('short text first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('short text first concat ' + ('|' + (yes ? short15 : i))); } catch (Exception e) { System.debug('short text first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = no ? i : nil; System.debug('null id first string ' + k(r)); } catch (Exception e) { System.debug('null id first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = no ? i : nil; System.debug('null id first Id ' + k(r)); } catch (Exception e) { System.debug('null id first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = no ? i : nil; System.debug('null id first object ' + k(r)); } catch (Exception e) { System.debug('null id first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null id first argument ' + k(no ? i : nil)); } catch (Exception e) { System.debug('null id first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null id first overload ' + pick(no ? i : nil)); } catch (Exception e) { System.debug('null id first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null id first concat ' + ('|' + (no ? i : nil))); } catch (Exception e) { System.debug('null id first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = yes ? nil : i; System.debug('null text first string ' + k(r)); } catch (Exception e) { System.debug('null text first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id r = yes ? nil : i; System.debug('null text first Id ' + k(r)); } catch (Exception e) { System.debug('null text first Id ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = yes ? nil : i; System.debug('null text first object ' + k(r)); } catch (Exception e) { System.debug('null text first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null text first argument ' + k(yes ? nil : i)); } catch (Exception e) { System.debug('null text first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null text first overload ' + pick(yes ? nil : i)); } catch (Exception e) { System.debug('null text first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null text first concat ' + ('|' + (yes ? nil : i))); } catch (Exception e) { System.debug('null text first concat ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = yes ? i : bad; System.debug('taken id first string ' + k(r)); } catch (Exception e) { System.debug('taken id first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = yes ? i : bad; System.debug('taken id first object ' + k(r)); } catch (Exception e) { System.debug('taken id first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken id first argument ' + k(yes ? i : bad)); } catch (Exception e) { System.debug('taken id first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken id first overload ' + pick(yes ? i : bad)); } catch (Exception e) { System.debug('taken id first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = no ? bad : i; System.debug('taken text first string ' + k(r)); } catch (Exception e) { System.debug('taken text first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = no ? bad : i; System.debug('taken text first object ' + k(r)); } catch (Exception e) { System.debug('taken text first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken text first argument ' + k(no ? bad : i)); } catch (Exception e) { System.debug('taken text first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken text first overload ' + pick(no ? bad : i)); } catch (Exception e) { System.debug('taken text first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = yes ? nid : bad; System.debug('taken null id first string ' + k(r)); } catch (Exception e) { System.debug('taken null id first string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = yes ? nid : bad; System.debug('taken null id first object ' + k(r)); } catch (Exception e) { System.debug('taken null id first object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken null id first argument ' + k(yes ? nid : bad)); } catch (Exception e) { System.debug('taken null id first argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken null id first overload ' + pick(yes ? nid : bad)); } catch (Exception e) { System.debug('taken null id first overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = no ? bad : nid; System.debug('taken null id last string ' + k(r)); } catch (Exception e) { System.debug('taken null id last string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object r = no ? bad : nid; System.debug('taken null id last object ' + k(r)); } catch (Exception e) { System.debug('taken null id last object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken null id last argument ' + k(no ? bad : nid)); } catch (Exception e) { System.debug('taken null id last argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('taken null id last overload ' + pick(no ? bad : nid)); } catch (Exception e) { System.debug('taken null id last overload ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = i == null ? '' : i; System.debug('literal ' + k(r)); } catch (Exception e) { System.debug('literal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = nid == null ? '' : nid; System.debug('literal null ' + k(r)); } catch (Exception e) { System.debug('literal null ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String r = nid != null ? nid : ''; System.debug('literal null last ' + k(r)); } catch (Exception e) { System.debug('literal null last ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('list ' + String.format('{0}', new List<String>{ nid == null ? '' : nid })); } catch (Exception e) { System.debug('list ' + e.getTypeName() + ': ' + e.getMessage()); }
