// hashCode() and equals() called on a primitive, a null one included.
Integer i = 5;
Long l = -5;
Decimal d = 1.50;
Double x = 1.5;
Boolean b = true;
Date day = Date.newInstance(2024, 1, 2);
Id key = '001000000000001';
Object heldDecimal = d;
System.debug('integer ' + i.hashCode());
System.debug('long ' + l.hashCode());
System.debug('decimal ' + d.hashCode());
System.debug('double ' + x.hashCode());
System.debug('boolean ' + b.hashCode());
System.debug('date ' + day.hashCode());
System.debug('id ' + key.hashCode());
System.debug('object ' + heldDecimal.hashCode());
System.debug('decimal equals ' + d.equals(1.5) + ' ' + d.equals(x) + ' ' + x.equals(d) + ' ' + d.equals(null) + ' ' + d.equals('1.5'));
System.debug('id equals ' + key.equals('001000000000001') + ' ' + key.equals('001000000000001AAA') + ' ' + key.equals(null));
System.debug('big ' + i.equals(5000000000L) + ' ' + i.equals(5.5) + ' ' + l.equals(-5.0));
Integer noInteger;
Long noLong;
Decimal noDecimal;
Double noDouble;
Boolean noBoolean;
Date noDate;
Id noId;
String noString;
Object noObject;
try { System.debug(noInteger.hashCode()); } catch (Exception e) { System.debug('integer ' + e.getMessage()); }
try { System.debug(noLong.hashCode()); } catch (Exception e) { System.debug('long ' + e.getMessage()); }
try { System.debug(noDecimal.hashCode()); } catch (Exception e) { System.debug('decimal ' + e.getMessage()); }
try { System.debug(noBoolean.hashCode()); } catch (Exception e) { System.debug('boolean ' + e.getMessage()); }
try { System.debug(noDate.hashCode()); } catch (Exception e) { System.debug('date ' + e.getMessage()); }
try { System.debug(noId.hashCode()); } catch (Exception e) { System.debug('id ' + e.getMessage()); }
try { System.debug(noString.hashCode()); } catch (Exception e) { System.debug('string ' + e.getMessage()); }
try { System.debug(noObject.hashCode()); } catch (Exception e) { System.debug('object ' + e.getMessage()); }
try { System.debug(noInteger.equals(null)); } catch (Exception e) { System.debug('integer equals ' + e.getMessage()); }
try { System.debug(noLong.equals(5L)); } catch (Exception e) { System.debug('long equals ' + e.getMessage()); }
try { System.debug(noDecimal.equals(5.0)); } catch (Exception e) { System.debug('decimal equals ' + e.getMessage()); }
try { System.debug(noDouble.equals(5.0)); } catch (Exception e) { System.debug('double equals ' + e.getMessage()); }
try { System.debug(noBoolean.equals(true)); } catch (Exception e) { System.debug('boolean equals ' + e.getMessage()); }
try { System.debug(noDate.equals(day)); } catch (Exception e) { System.debug('date equals ' + e.getMessage()); }
try { System.debug(noId.equals(key)); } catch (Exception e) { System.debug('id equals ' + e.getMessage()); }
try { System.debug(noString.equals('a')); } catch (Exception e) { System.debug('string equals ' + e.getMessage()); }
try { System.debug(noObject.equals('a')); } catch (Exception e) { System.debug('object equals ' + e.getMessage()); }
