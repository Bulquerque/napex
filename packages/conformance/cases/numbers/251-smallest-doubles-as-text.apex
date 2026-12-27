// The text of Doubles whose shortest form has one digit, down to the smallest one.
for (String text : new List<String>{ '4.9E-324', '1E-323', '1.5E-323', '2E-323', '3E-323', '4E-323', '5E-323', '1E-322', '1E-320', '2E-310', '1E-300', '1E-5', '1E7', '2E23', '1E300' }) System.debug(text + ' ' + Double.valueOf(text) + ' ' + -Double.valueOf(text));
