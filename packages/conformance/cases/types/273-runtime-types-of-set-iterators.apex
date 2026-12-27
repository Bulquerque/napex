// The class a failed cast names for an iterator over a set, by the type the set holds.
List<String> out = new List<String>();
try { Object o = new Set<Opportunity>().iterator(); String s = (String) o; out.add('Opportunity cast'); } catch (Exception e) { out.add('Opportunity ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Lead>().iterator(); String s = (String) o; out.add('Lead cast'); } catch (Exception e) { out.add('Lead ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Case>().iterator(); String s = (String) o; out.add('Case cast'); } catch (Exception e) { out.add('Case ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<User>().iterator(); String s = (String) o; out.add('User cast'); } catch (Exception e) { out.add('User ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Task>().iterator(); String s = (String) o; out.add('Task cast'); } catch (Exception e) { out.add('Task ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Group>().iterator(); String s = (String) o; out.add('Group cast'); } catch (Exception e) { out.add('Group ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Profile>().iterator(); String s = (String) o; out.add('Profile cast'); } catch (Exception e) { out.add('Profile ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<RecordType>().iterator(); String s = (String) o; out.add('RecordType cast'); } catch (Exception e) { out.add('RecordType ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<ContentVersion>().iterator(); String s = (String) o; out.add('ContentVersion cast'); } catch (Exception e) { out.add('ContentVersion ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<PermissionSet>().iterator(); String s = (String) o; out.add('PermissionSet cast'); } catch (Exception e) { out.add('PermissionSet ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_Child__c>().iterator(); String s = (String) o; out.add('Sb_Child__c cast'); } catch (Exception e) { out.add('Sb_Child__c ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<sb_child__c>().iterator(); String s = (String) o; out.add('sb_child__c cast'); } catch (Exception e) { out.add('sb_child__c ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_Entity__mdt>().iterator(); String s = (String) o; out.add('Sb_Entity__mdt cast'); } catch (Exception e) { out.add('Sb_Entity__mdt ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_Event__e>().iterator(); String s = (String) o; out.add('Sb_Event__e cast'); } catch (Exception e) { out.add('Sb_Event__e ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<AggregateResult>().iterator(); String s = (String) o; out.add('AggregateResult cast'); } catch (Exception e) { out.add('AggregateResult ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_TaTop>().iterator(); String s = (String) o; out.add('Sb_TaTop cast'); } catch (Exception e) { out.add('Sb_TaTop ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<sb_tatop>().iterator(); String s = (String) o; out.add('sb_tatop cast'); } catch (Exception e) { out.add('sb_tatop ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_TaTopFace>().iterator(); String s = (String) o; out.add('Sb_TaTopFace cast'); } catch (Exception e) { out.add('Sb_TaTopFace ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_TaTopKind>().iterator(); String s = (String) o; out.add('Sb_TaTopKind cast'); } catch (Exception e) { out.add('Sb_TaTopKind ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_TaKinds>().iterator(); String s = (String) o; out.add('Sb_TaKinds cast'); } catch (Exception e) { out.add('Sb_TaKinds ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_TaKinds.Kind>().iterator(); String s = (String) o; out.add('Sb_TaKinds.Kind cast'); } catch (Exception e) { out.add('Sb_TaKinds.Kind ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Sb_TaKinds.FaultException>().iterator(); String s = (String) o; out.add('Sb_TaKinds.FaultException cast'); } catch (Exception e) { out.add('Sb_TaKinds.FaultException ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Boolean>().iterator(); String s = (String) o; out.add('Boolean cast'); } catch (Exception e) { out.add('Boolean ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Date>().iterator(); String s = (String) o; out.add('Date cast'); } catch (Exception e) { out.add('Date ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Datetime>().iterator(); String s = (String) o; out.add('Datetime cast'); } catch (Exception e) { out.add('Datetime ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Time>().iterator(); String s = (String) o; out.add('Time cast'); } catch (Exception e) { out.add('Time ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Blob>().iterator(); String s = (String) o; out.add('Blob cast'); } catch (Exception e) { out.add('Blob ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Type>().iterator(); String s = (String) o; out.add('Type cast'); } catch (Exception e) { out.add('Type ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Schema.SObjectType>().iterator(); String s = (String) o; out.add('Schema.SObjectType cast'); } catch (Exception e) { out.add('Schema.SObjectType ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Schema.SObjectField>().iterator(); String s = (String) o; out.add('Schema.SObjectField cast'); } catch (Exception e) { out.add('Schema.SObjectField ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Exception>().iterator(); String s = (String) o; out.add('Exception cast'); } catch (Exception e) { out.add('Exception ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<NullPointerException>().iterator(); String s = (String) o; out.add('NullPointerException cast'); } catch (Exception e) { out.add('NullPointerException ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Http>().iterator(); String s = (String) o; out.add('Http cast'); } catch (Exception e) { out.add('Http ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<HttpRequest>().iterator(); String s = (String) o; out.add('HttpRequest cast'); } catch (Exception e) { out.add('HttpRequest ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<System.Version>().iterator(); String s = (String) o; out.add('System.Version cast'); } catch (Exception e) { out.add('System.Version ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<List<String>>().iterator(); String s = (String) o; out.add('List<String> cast'); } catch (Exception e) { out.add('List<String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Set<String>>().iterator(); String s = (String) o; out.add('Set<String> cast'); } catch (Exception e) { out.add('Set<String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Map<String, String>>().iterator(); String s = (String) o; out.add('Map<String, String> cast'); } catch (Exception e) { out.add('Map<String, String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Set<Iterable<String>>().iterator(); String s = (String) o; out.add('Iterable<String> cast'); } catch (Exception e) { out.add('Iterable<String> ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Object o = new Map<Opportunity, Integer>().keySet().iterator(); Integer n = (Integer) o; } catch (Exception e) { out.add('key set ' + e.getMessage()); }
for (String s : out) System.debug(s);
