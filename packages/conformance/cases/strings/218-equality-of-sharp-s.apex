// == and System.equals of texts with a sharp s against its two-letter capital.
String lower = 'straße';
String upper = 'STRASSE';
String mixed = 'STRAßE';
System.debug('== ' + (lower == upper) + ' ' + (lower == mixed) + ' ' + (lower == 'strasse'));
System.debug('System.equals ' + System.equals(lower, upper) + ' ' + System.equals(lower, mixed));
System.debug('equalsIgnoreCase ' + lower.equalsIgnoreCase(upper) + ' ' + lower.equalsIgnoreCase(mixed));
System.debug('toUpperCase ' + lower.toUpperCase());
