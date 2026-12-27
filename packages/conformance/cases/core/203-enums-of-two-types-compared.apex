// Two enum types compared: which values are equal, by name or by place, and by which comparison.
enum One { A, B, C }
enum Two { A, C, B }
Object oneA = One.A;
Object twoA = Two.A;
Object oneB = One.B;
Object twoB = Two.B;
Object twoC = Two.C;
System.debug('System.equals same name and place ' + System.equals(One.A, Two.A));
System.debug('System.equals same name ' + System.equals(One.B, Two.B));
System.debug('System.equals same place ' + System.equals(One.B, Two.C));
System.debug('System.equals other way ' + System.equals(Two.C, One.B) + ' ' + System.equals(Two.B, One.B));
System.debug('== ' + (oneA == twoA) + ' ' + (oneB == twoB) + ' ' + (oneB == twoC));
System.debug('=== ' + (oneA === twoA) + ' ' + (oneB === twoC));
System.debug('equals ' + One.A.equals(Two.A) + ' ' + One.B.equals(Two.B) + ' ' + One.B.equals(Two.C));
System.debug('object equals ' + oneA.equals(twoA) + ' ' + oneB.equals(twoB) + ' ' + oneB.equals(twoC));
System.debug('set ' + new Set<Object>{ oneA }.contains(twoA) + ' ' + new Set<Object>{ oneB }.contains(twoC));
System.debug('list ' + new List<Object>{ oneA }.contains(twoA) + ' ' + new List<Object>{ oneB }.contains(twoC) + ' ' + new List<Object>{ oneB }.contains(twoB));
System.debug('lists ' + (new List<Object>{ oneA } == new List<Object>{ twoA }));
System.debug('system enums ' + System.equals(LoggingLevel.NONE, RoundingMode.UP) + ' ' + System.equals(LoggingLevel.NONE, One.A));
try {
    System.assertEquals(oneA, twoA);
    System.debug('assertEquals passes');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
enum Three { ERROR, UP }
Object own = Three.ERROR;
Object system1 = LoggingLevel.ERROR;
System.debug('own and system enum ' + System.equals(Three.ERROR, LoggingLevel.ERROR) + ' ' + System.equals(LoggingLevel.ERROR, Three.ERROR) + ' ' + System.equals(RoundingMode.UP, Three.UP) + ' ' + (own == system1));
enum Four { a }
System.debug('name by case ' + System.equals(One.A, Four.a));
