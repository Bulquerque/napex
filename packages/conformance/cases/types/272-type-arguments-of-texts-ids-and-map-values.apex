// instanceof and casts that turn on what a text holds or what a map holds.
List<String> out = new List<String>();
Object v_textList = new List<String>{ 'x' };
try { out.add('textList instanceof List<Id> ' + (v_textList instanceof List<Id>)); } catch (Exception e) { out.add('textList instanceof List<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<Id> r = (List<Id>) v_textList; out.add('textList cast List<Id> ok'); } catch (Exception e) { out.add('textList cast List<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('textList instanceof Iterable<Id> ' + (v_textList instanceof Iterable<Id>)); } catch (Exception e) { out.add('textList instanceof Iterable<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Iterable<Id> r = (Iterable<Id>) v_textList; out.add('textList cast Iterable<Id> ok'); } catch (Exception e) { out.add('textList cast Iterable<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('textList instanceof Set<Id> ' + (v_textList instanceof Set<Id>)); } catch (Exception e) { out.add('textList instanceof Set<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Set<Id> r = (Set<Id>) v_textList; out.add('textList cast Set<Id> ok'); } catch (Exception e) { out.add('textList cast Set<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_textListIt = new List<String>{ 'x' }.iterator();
try { out.add('textListIt instanceof Iterator<Id> ' + (v_textListIt instanceof Iterator<Id>)); } catch (Exception e) { out.add('textListIt instanceof Iterator<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Iterator<Id> r = (Iterator<Id>) v_textListIt; out.add('textListIt cast Iterator<Id> ok'); } catch (Exception e) { out.add('textListIt cast Iterator<Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_textLists = new List<List<String>>{ new List<String>{ 'x' } };
try { out.add('textLists instanceof List<List<Id>> ' + (v_textLists instanceof List<List<Id>>)); } catch (Exception e) { out.add('textLists instanceof List<List<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<List<Id>> r = (List<List<Id>>) v_textLists; out.add('textLists cast List<List<Id>> ok'); } catch (Exception e) { out.add('textLists cast List<List<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_idLists = new List<List<Id>>();
try { out.add('idLists instanceof List<List<String>> ' + (v_idLists instanceof List<List<String>>)); } catch (Exception e) { out.add('idLists instanceof List<List<String>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<List<String>> r = (List<List<String>>) v_idLists; out.add('idLists cast List<List<String>> ok'); } catch (Exception e) { out.add('idLists cast List<List<String>> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_textMap = new Map<String, String>{ 'k' => 'x' };
try { out.add('textMap instanceof Map<String, Id> ' + (v_textMap instanceof Map<String, Id>)); } catch (Exception e) { out.add('textMap instanceof Map<String, Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Id> r = (Map<String, Id>) v_textMap; out.add('textMap cast Map<String, Id> ok'); } catch (Exception e) { out.add('textMap cast Map<String, Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('textMap instanceof Map<Object, Id> ' + (v_textMap instanceof Map<Object, Id>)); } catch (Exception e) { out.add('textMap instanceof Map<Object, Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<Object, Id> r = (Map<Object, Id>) v_textMap; out.add('textMap cast Map<Object, Id> ok'); } catch (Exception e) { out.add('textMap cast Map<Object, Id> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('textMap instanceof Map<String, Object> ' + (v_textMap instanceof Map<String, Object>)); } catch (Exception e) { out.add('textMap instanceof Map<String, Object> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Object> r = (Map<String, Object>) v_textMap; out.add('textMap cast Map<String, Object> ok'); } catch (Exception e) { out.add('textMap cast Map<String, Object> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_idMap = new Map<String, Id>();
try { out.add('idMap instanceof Map<String, String> ' + (v_idMap instanceof Map<String, String>)); } catch (Exception e) { out.add('idMap instanceof Map<String, String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, String> r = (Map<String, String>) v_idMap; out.add('idMap cast Map<String, String> ok'); } catch (Exception e) { out.add('idMap cast Map<String, String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('idMap instanceof Map<Object, String> ' + (v_idMap instanceof Map<Object, String>)); } catch (Exception e) { out.add('idMap instanceof Map<Object, String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<Object, String> r = (Map<Object, String>) v_idMap; out.add('idMap cast Map<Object, String> ok'); } catch (Exception e) { out.add('idMap cast Map<Object, String> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_listMap = new Map<String, List<String>>();
try { out.add('listMap instanceof Map<String, List<Id>> ' + (v_listMap instanceof Map<String, List<Id>>)); } catch (Exception e) { out.add('listMap instanceof Map<String, List<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, List<Id>> r = (Map<String, List<Id>>) v_listMap; out.add('listMap cast Map<String, List<Id>> ok'); } catch (Exception e) { out.add('listMap cast Map<String, List<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('listMap instanceof Map<Id, List<Id>> ' + (v_listMap instanceof Map<Id, List<Id>>)); } catch (Exception e) { out.add('listMap instanceof Map<Id, List<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<Id, List<Id>> r = (Map<Id, List<Id>>) v_listMap; out.add('listMap cast Map<Id, List<Id>> ok'); } catch (Exception e) { out.add('listMap cast Map<Id, List<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_setMap = new Map<String, Set<String>>();
try { out.add('setMap instanceof Map<String, Set<Id>> ' + (v_setMap instanceof Map<String, Set<Id>>)); } catch (Exception e) { out.add('setMap instanceof Map<String, Set<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Set<Id>> r = (Map<String, Set<Id>>) v_setMap; out.add('setMap cast Map<String, Set<Id>> ok'); } catch (Exception e) { out.add('setMap cast Map<String, Set<Id>> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_longMap = new Map<String, Long>();
try { out.add('longMap instanceof Map<String, Double> ' + (v_longMap instanceof Map<String, Double>)); } catch (Exception e) { out.add('longMap instanceof Map<String, Double> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Double> r = (Map<String, Double>) v_longMap; out.add('longMap cast Map<String, Double> ok'); } catch (Exception e) { out.add('longMap cast Map<String, Double> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('longMap instanceof Map<String, Integer> ' + (v_longMap instanceof Map<String, Integer>)); } catch (Exception e) { out.add('longMap instanceof Map<String, Integer> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Integer> r = (Map<String, Integer>) v_longMap; out.add('longMap cast Map<String, Integer> ok'); } catch (Exception e) { out.add('longMap cast Map<String, Integer> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_doubleMap = new Map<String, Double>();
try { out.add('doubleMap instanceof Map<String, Decimal> ' + (v_doubleMap instanceof Map<String, Decimal>)); } catch (Exception e) { out.add('doubleMap instanceof Map<String, Decimal> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Decimal> r = (Map<String, Decimal>) v_doubleMap; out.add('doubleMap cast Map<String, Decimal> ok'); } catch (Exception e) { out.add('doubleMap cast Map<String, Decimal> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_childMap = new Map<String, Sb_TaTypes.Child>();
try { out.add('childMap instanceof Map<String, Sb_TaTypes.Face> ' + (v_childMap instanceof Map<String, Sb_TaTypes.Face>)); } catch (Exception e) { out.add('childMap instanceof Map<String, Sb_TaTypes.Face> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Sb_TaTypes.Face> r = (Map<String, Sb_TaTypes.Face>) v_childMap; out.add('childMap cast Map<String, Sb_TaTypes.Face> ok'); } catch (Exception e) { out.add('childMap cast Map<String, Sb_TaTypes.Face> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { out.add('childMap instanceof Map<String, Sb_TaTypes.Base> ' + (v_childMap instanceof Map<String, Sb_TaTypes.Base>)); } catch (Exception e) { out.add('childMap instanceof Map<String, Sb_TaTypes.Base> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Map<String, Sb_TaTypes.Base> r = (Map<String, Sb_TaTypes.Base>) v_childMap; out.add('childMap cast Map<String, Sb_TaTypes.Base> ok'); } catch (Exception e) { out.add('childMap cast Map<String, Sb_TaTypes.Base> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_facesOfChildren = new List<List<Sb_TaTypes.Child>>();
try { out.add('facesOfChildren instanceof List<List<Sb_TaTypes.Face>> ' + (v_facesOfChildren instanceof List<List<Sb_TaTypes.Face>>)); } catch (Exception e) { out.add('facesOfChildren instanceof List<List<Sb_TaTypes.Face>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<List<Sb_TaTypes.Face>> r = (List<List<Sb_TaTypes.Face>>) v_facesOfChildren; out.add('facesOfChildren cast List<List<Sb_TaTypes.Face>> ok'); } catch (Exception e) { out.add('facesOfChildren cast List<List<Sb_TaTypes.Face>> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object v_accountsInLists = new List<List<Object>>();
try { out.add('accountsInLists instanceof List<List<SObject>> ' + (v_accountsInLists instanceof List<List<SObject>>)); } catch (Exception e) { out.add('accountsInLists instanceof List<List<SObject>> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<List<SObject>> r = (List<List<SObject>>) v_accountsInLists; out.add('accountsInLists cast List<List<SObject>> ok'); } catch (Exception e) { out.add('accountsInLists cast List<List<SObject>> ' + e.getTypeName() + ': ' + e.getMessage()); }
Object f0 = new List<String>{ 'x' };
try { List<Id> r = (List<Id>) f0; out.add('fresh list from Object ok ' + r.size()); } catch (Exception e) { out.add('fresh list from Object ' + e.getTypeName() + ': ' + e.getMessage()); }
Object f1 = new Map<String, String>{ 'k' => 'x' };
try { Map<String, Id> r = (Map<String, Id>) f1; out.add('fresh map from Object ok ' + r.size()); } catch (Exception e) { out.add('fresh map from Object ' + e.getTypeName() + ': ' + e.getMessage()); }
List<String> f2 = new List<String>{ 'x' };
try { List<Id> r = (List<Id>) f2; out.add('static list ok ' + r.size()); } catch (Exception e) { out.add('static list ' + e.getTypeName() + ': ' + e.getMessage()); }
Map<String, String> f3 = new Map<String, String>{ 'k' => 'x' };
try { Map<String, Id> r = (Map<String, Id>) f3; out.add('static map ok ' + r.size()); } catch (Exception e) { out.add('static map ' + e.getTypeName() + ': ' + e.getMessage()); }
Object f4 = new Map<String, String>{ 'k' => '001000000000001' };
out.add('id texts in map ' + (f4 instanceof Map<Object, Id>) + ' ' + (f4 instanceof Map<Object, String>) + ' ' + (f4 instanceof Map<String, Id>));
Object f5 = new List<String>{ '001000000000001' };
out.add('id texts in list ' + (f5 instanceof List<Id>) + ' ' + (f5 instanceof Set<Id>));
for (String s : out) System.debug(s);
