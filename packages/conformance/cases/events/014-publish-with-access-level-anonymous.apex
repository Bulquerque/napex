// EventBus.publishWithAccessLevel in anonymous Apex: both access levels, one event, a list, an empty list and the null arguments.
String say(Database.SaveResult r) {
    List<String> errors = new List<String>();
    for (Database.Error e : r.getErrors()) errors.add(String.valueOf(e.getStatusCode()) + ' ' + e.getFields());
    return r.isSuccess() + ' id=' + (r.getId() != null) + ' ' + errors;
}
try { System.debug('1 one user ' + say(EventBus.publishWithAccessLevel(new Sb_Event__e(Note__c = 'a'), AccessLevel.USER_MODE))); } catch (Exception e) { System.debug('1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('2 one system ' + say(EventBus.publishWithAccessLevel(new Sb_Event__e(Note__c = 'a'), AccessLevel.SYSTEM_MODE))); } catch (Exception e) { System.debug('2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { List<Database.SaveResult> rs = EventBus.publishWithAccessLevel(new List<SObject>{ new Sb_Event__e(Note__c = 'b'), new Sb_Event__e(Note__c = 'c') }, AccessLevel.USER_MODE); System.debug('3 list ' + rs.size() + ' ' + say(rs[0]) + ' ' + say(rs[1])); } catch (Exception e) { System.debug('3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('4 empty ' + EventBus.publishWithAccessLevel(new List<Sb_Event__e>(), AccessLevel.USER_MODE)); } catch (Exception e) { System.debug('4 ' + e.getTypeName() + ': ' + e.getMessage()); }
AccessLevel none = null;
try { EventBus.publishWithAccessLevel(new Sb_Event__e(), none); System.debug('5 published'); } catch (Exception e) { System.debug('5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { EventBus.publishWithAccessLevel(new List<Sb_Event__e>(), none); System.debug('6 published'); } catch (Exception e) { System.debug('6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { EventBus.publishWithAccessLevel((SObject) null, AccessLevel.USER_MODE); System.debug('7 published'); } catch (Exception e) { System.debug('7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { EventBus.publishWithAccessLevel((List<SObject>) null, AccessLevel.USER_MODE); System.debug('8 published'); } catch (Exception e) { System.debug('8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { EventBus.publishWithAccessLevel((SObject) null, none); System.debug('9 published'); } catch (Exception e) { System.debug('9 ' + e.getTypeName() + ': ' + e.getMessage()); }
System.debug('10 statements=' + Limits.getDmlStatements() + ' rows=' + Limits.getDmlRows() + ' immediate=' + Limits.getPublishImmediateDML());
