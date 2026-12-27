// Where an Id value that is no Id, or an empty one in a List<Id>, goes on to: variables, collections, comparisons and reads.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
void take(Id x) { System.debug('taken ' + x); }
Contact r = new Contact(LastName = 'Sb');
r.put('AccountId', 'some text');
String t = 'some text';
String nil;
Id nid;
List<Id> blank = (List<Id>) new List<String>{ '' };
try { Id x = r.AccountId; System.debug('variable ' + k(x)); } catch (Exception e) { System.debug('variable ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Id x; x = r.AccountId; System.debug('assigned ' + k(x)); } catch (Exception e) { System.debug('assigned ' + e.getTypeName() + ': ' + e.getMessage()); }
try { take(r.AccountId); } catch (Exception e) { System.debug('argument ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cast ' + k((Id) r.AccountId)); } catch (Exception e) { System.debug('cast ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<Id> x = new List<Id>{ r.AccountId }; System.debug('list init ' + k(x[0])); } catch (Exception e) { System.debug('list init ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<Id> x = new List<Id>(); x.add(r.AccountId); System.debug('list add ' + k(x[0])); } catch (Exception e) { System.debug('list add ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Set<Id> x = new Set<Id>(); x.add(r.AccountId); System.debug('set add ' + x); } catch (Exception e) { System.debug('set add ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<Id, String> x = new Map<Id, String>{ r.AccountId => 'a' }; System.debug('map key ' + x); } catch (Exception e) { System.debug('map key ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Id> x = new Map<String, Id>(); x.put('a', r.AccountId); System.debug('map value ' + k(x.get('a'))); } catch (Exception e) { System.debug('map value ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Contact c = new Contact(AccountId = r.AccountId); System.debug('field ' + k(c.AccountId)); } catch (Exception e) { System.debug('field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Contact c = new Contact(); c.AccountId = r.AccountId; System.debug('field assigned ' + k(c.AccountId)); } catch (Exception e) { System.debug('field assigned ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Contact c = new Contact(); c.put('AccountId', r.AccountId); System.debug('put back ' + k(c.AccountId)); } catch (Exception e) { System.debug('put back ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Contact c = new Contact(); c.put('AccountId', 'fifteen letters'); System.debug('put fifteen ' + k(c.AccountId)); } catch (Exception e) { System.debug('put fifteen ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('ternary ' + k(true ? r.AccountId : null)); } catch (Exception e) { System.debug('ternary ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('coalesce ' + k(r.AccountId ?? nid)); } catch (Exception e) { System.debug('coalesce ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('eq null ' + (r.AccountId == null)); } catch (Exception e) { System.debug('eq null ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('ne null ' + (r.AccountId != null)); } catch (Exception e) { System.debug('ne null ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null eq ' + (null == r.AccountId)); } catch (Exception e) { System.debug('null eq ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('eq nil ' + (r.AccountId == nil)); } catch (Exception e) { System.debug('eq nil ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('eq nid ' + (r.AccountId == nid)); } catch (Exception e) { System.debug('eq nid ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('equals same ' + (r.AccountId.equals(t))); } catch (Exception e) { System.debug('equals same ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('equals self ' + (r.AccountId.equals(r.AccountId))); } catch (Exception e) { System.debug('equals self ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('string equals ' + (t.equals(r.AccountId))); } catch (Exception e) { System.debug('string equals ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('system equals ' + (System.equals(r.AccountId, t))); } catch (Exception e) { System.debug('system equals ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('eq string var ' + (r.AccountId == t)); } catch (Exception e) { System.debug('eq string var ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('string var eq ' + (t == r.AccountId)); } catch (Exception e) { System.debug('string var eq ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('ne string var ' + (r.AccountId != t)); } catch (Exception e) { System.debug('ne string var ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('in strings ' + (new Set<String>{ t }.contains(r.AccountId))); } catch (Exception e) { System.debug('in strings ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('list contains ' + (new List<Id>().contains(r.AccountId))); } catch (Exception e) { System.debug('list contains ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank eq ' + (blank[0] == '')); } catch (Exception e) { System.debug('blank eq ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank null ' + (blank[0] == null)); } catch (Exception e) { System.debug('blank null ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank contains ' + (blank.contains(''))); } catch (Exception e) { System.debug('blank contains ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank index ' + k(blank[0])); } catch (Exception e) { System.debug('blank index ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank get ' + k(blank.get(0))); } catch (Exception e) { System.debug('blank get ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String s = blank[0]; System.debug('blank string ' + k(s)); } catch (Exception e) { System.debug('blank string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { for (Id x : blank) System.debug('blank loop ' + k(x)); } catch (Exception e) { System.debug('blank loop ' + e.getTypeName() + ': ' + e.getMessage()); }
try { for (Object x : blank) System.debug('blank loop object ' + k(x)); } catch (Exception e) { System.debug('blank loop object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank object ' + k(((List<Object>) blank)[0])); } catch (Exception e) { System.debug('blank object ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank remove ' + k(blank.remove(0))); } catch (Exception e) { System.debug('blank remove ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<Id> x = (List<Id>) JSON.deserialize('[""]', List<Id>.class); System.debug('json empty ' + k(x[0])); } catch (Exception e) { System.debug('json empty ' + e.getTypeName() + ': ' + e.getMessage()); }
