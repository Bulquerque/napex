// Whether == refuses a text that is no Id beside a null Id, by where the null Id comes from and how the text is written.
class Box {
    public Id held;
}
Id nid;
String bad = 'x';
Contact r = new Contact();
Box b = new Box();
List<Id> ids = new List<Id>{ null };
Id none() { return null; }
try { System.debug('variable literal ' + (nid == 'x')); } catch (Exception e) { System.debug('variable literal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('variable variable ' + (nid == bad)); } catch (Exception e) { System.debug('variable variable ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('field literal ' + (r.AccountId == 'x')); } catch (Exception e) { System.debug('field literal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('field variable ' + (r.AccountId == bad)); } catch (Exception e) { System.debug('field variable ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('field not ' + (r.AccountId != bad)); } catch (Exception e) { System.debug('field not ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('field last ' + (bad == r.AccountId)); } catch (Exception e) { System.debug('field last ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('member literal ' + (b.held == 'x')); } catch (Exception e) { System.debug('member literal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('member variable ' + (b.held == bad)); } catch (Exception e) { System.debug('member variable ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('element literal ' + (ids[0] == 'x')); } catch (Exception e) { System.debug('element literal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('element variable ' + (ids[0] == bad)); } catch (Exception e) { System.debug('element variable ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('method literal ' + (none() == 'x')); } catch (Exception e) { System.debug('method literal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('method variable ' + (none() == bad)); } catch (Exception e) { System.debug('method variable ' + e.getTypeName() + ': ' + e.getMessage()); }
