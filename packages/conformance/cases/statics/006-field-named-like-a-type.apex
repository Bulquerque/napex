// A static method and an inner class see the type, an instance method sees the field.
System.debug(Sb_NmFormula.evaluate('Name'));
System.debug(Sb_NmFormula.level());
System.debug(Sb_NmFormula.red());
System.debug(new Sb_NmFormula('abc').length());
System.debug(new Sb_NmFormula.Part().evaluate());
