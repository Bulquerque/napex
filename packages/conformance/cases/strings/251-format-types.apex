// String.format of dates, times, ids, enums, records, collections and instances, next to what String.valueOf writes.
public enum Color { RED, DARK_BLUE }
public class Named { public override String toString() { return 'named'; } }
public class Bare { public Integer n = 1000; public Decimal d = 1.50; }
void show(String label, Object o) {
    try {
        System.debug(label + ' [' + String.format('{0}', new List<Object>{ o }) + '] [' + String.valueOf(o) + ']');
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
Date d = Date.newInstance(2024, 3, 5);
Datetime dt = Datetime.newInstanceGmt(2024, 3, 5, 14, 7, 9);
Time t = Time.newInstance(14, 7, 9, 45);
show('date', d);
show('datetime', dt);
show('time', t);
show('id', (Id) '001000000000001AAA');
show('id 15', (Id) '001000000000001');
show('enum', Color.DARK_BLUE);
show('system enum', RoundingMode.HALF_UP);
show('logging level', LoggingLevel.WARN);
show('record', new Account(Name = 'Acme', NumberOfEmployees = 1000, AnnualRevenue = 1234567.50));
show('empty record', new Contact());
show('list', new List<Object>{ 1000, 1.50, 2.5d, d, null, true });
show('empty list', new List<String>());
show('set', new Set<Integer>{ 1000, 2000 });
show('map', new Map<String, Decimal>{ 'a' => 1000.50, 'b' => null });
show('list of list', new List<List<Integer>>{ new List<Integer>{ 1000 } });
show('named', new Named());
show('bare', new Bare());
show('list of named', new List<Named>{ new Named() });
show('sobject type', Account.SObjectType);
show('type', Integer.class);
show('blob', Blob.valueOf('abc'));
show('exception', new IllegalArgumentException('bad'));
