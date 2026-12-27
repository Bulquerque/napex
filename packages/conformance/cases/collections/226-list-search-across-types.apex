// List.contains and List.indexOf over a List<Object> whose elements have other types than the value searched for: scalars, collections, sObjects, tokens and objects with and without their own equals.
class Plain {}
class Sided {
    String k;
    Boolean agrees;
    Sided(String k, Boolean agrees) {
        this.k = k;
        this.agrees = agrees;
    }
    public Boolean equals(Object other) {
        System.debug('equals on ' + k);
        return agrees;
    }
    public Integer hashCode() {
        return 1;
    }
}
Id accountId = '001000000000001AAA';
Map<String, Object> values = new Map<String, Object>{
    'integer' => 5,
    'long' => 5L,
    'decimal' => 5.0,
    'double' => Double.valueOf('5'),
    'string' => '5',
    'boolean' => true,
    'id' => accountId,
    'idText' => '001000000000001AAA',
    'date' => Date.newInstance(2020, 1, 1),
    'datetime' => Datetime.newInstanceGmt(2020, 1, 1, 0, 0, 0),
    'time' => Time.newInstance(0, 0, 0, 0),
    'blob' => Blob.valueOf('5'),
    'strings' => new List<String>{ '5' },
    'objects' => new List<Object>{ '5' },
    'set' => new Set<String>{ '5' },
    'map' => new Map<String, String>{ '5' => '5' },
    'sobject' => new Account(Name = '5'),
    'token' => Account.SObjectType,
    'plain' => new Plain(),
    'yes' => new Sided('yes', true),
    'no' => new Sided('no', false)
};
List<String> names = new List<String>{ 'integer', 'long', 'decimal', 'double', 'string', 'boolean', 'id', 'idText', 'date', 'datetime', 'time', 'blob', 'strings', 'objects', 'set', 'map', 'sobject', 'token', 'plain', 'yes', 'no' };
for (String element : names) {
    List<String> found = new List<String>();
    for (String searched : names) {
        try {
            if (new List<Object>{ values.get(element) }.contains(values.get(searched))) found.add(searched);
        } catch (Exception e) {
            found.add(searched + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }
    System.debug(element + ' holds ' + String.join(found, ','));
}
System.debug(new List<Object>{ 5, 'a', new List<String>{ '1', 'b' } }.indexOf(new List<String>{ '1', 'b' }));
