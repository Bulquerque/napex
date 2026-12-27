// A Datetime plus or minus a Decimal with a negative scale.
Datetime start = Datetime.newInstanceGmt(2024, 1, 1, 0, 0, 0);
Decimal ten = Decimal.valueOf('1E1');
System.debug((start + ten).formatGmt('yyyy-MM-dd HH:mm:ss.SSS'));
System.debug((start - ten).formatGmt('yyyy-MM-dd HH:mm:ss.SSS'));
System.debug((start + Decimal.valueOf('0E5')).formatGmt('yyyy-MM-dd HH:mm:ss.SSS'));
System.debug((start - Decimal.valueOf('-1.5E1')).formatGmt('yyyy-MM-dd HH:mm:ss.SSS'));
Datetime moved = start;
moved += ten;
System.debug(moved.formatGmt('yyyy-MM-dd HH:mm:ss'));
