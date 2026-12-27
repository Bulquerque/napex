// Month names of Datetime.format in the running user's en_US: MMM, MMMM and longer runs, alone and beside a day.
for (Integer m = 1; m <= 12; m++) {
    Datetime d = Datetime.newInstanceGmt(2026, m, 5, 12, 0, 0);
    System.debug(d.formatGmt('MMM/MMMM/MMMMM/MMMMMMMM'));
    System.debug(d.formatGmt('d MMM/d. MMMM/MMM d/MMMM yyyy/dd-MMM-yy'));
}
Datetime late = Datetime.newInstanceGmt(2026, 1, 31, 23, 30, 0);
System.debug(late.format('d MMMM', 'Europe/Copenhagen'));
System.debug(late.format('d MMMM', 'America/New_York'));
System.debug(late.format('MMM'));
System.debug(late.formatGmt('\'MMM\' MMM'));
System.debug(late.formatGmt('MMMdMMMM'));
