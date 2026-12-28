// An SObject field set to a Decimal that holds NaN: the org stores it and refuses the read.
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('field');
try { System.debug('field ' + '' + new Opportunity(Amount = d).Amount); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('assignField');
try { Opportunity record = new Opportunity(); record.Amount = d; System.debug('assigned'); System.debug('read ' + record.Amount); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('putField');
try { Opportunity record = new Opportunity(); record.put('Amount', d); System.debug('put'); System.debug('read ' + record.get('Amount')); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
