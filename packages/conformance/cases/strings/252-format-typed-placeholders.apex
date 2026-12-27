// MessageFormat's typed placeholders: {n,number}, {n,date}, {n,time} and {n,choice}.
void show(String pattern, Object o) {
    try {
        System.debug(pattern + ' ' + o + ' [' + String.format(pattern, new List<Object>{ o }) + ']');
    } catch (Exception e) {
        System.debug(pattern + ' ' + o + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
Date d = Date.newInstance(2024, 3, 5);
Datetime dt = Datetime.newInstanceGmt(2024, 3, 5, 14, 7, 9);
for (String pattern : new List<String>{ '{0,number}', '{0,number,integer}', '{0,number,#.##}', '{0,number,percent}', '{0,number,currency}', '{0,date}', '{0,date,short}', '{0,date,yyyy-MM-dd}', '{0,time}', '{0,choice,0#none|1#one|1<many}' }) {
    show(pattern, 1234);
    show(pattern, 1234.5678);
    show(pattern, 'text');
    show(pattern, '7');
    show(pattern, null);
    show(pattern, d);
    show(pattern, dt);
    show(pattern, true);
}
System.debug('typed with no argument [' + String.format('{1,number}', new List<Object>{ 1 }) + ']');
