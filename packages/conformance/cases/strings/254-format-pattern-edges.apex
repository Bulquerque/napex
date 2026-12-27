// MessageFormat's parse: quoting before a closing brace, blanks, nested braces, where an error points and which comes first.
void show(String pattern, List<Object> args) {
    try {
        System.debug(pattern + ' [' + String.format(pattern, args) + ']');
    } catch (Exception e) {
        System.debug(pattern + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
for (String pattern : new List<String>{ '\'}\'', '\'} {0}', 'a \'}{0}\' {0}', '\'}\'\'}\' {0}', 'x\'\'}', '\'#\' {0}', '\'|\' {0}', '{\n0\n}', '{\t0\t}', '{\u00a00}', '{0\u00a0}', '{0 0}', '{0x}', '{x0}', '{_}', '{ }', '{,}', '{ ,number}', '{0;}', '{0:}', '{32767}', 'abcdefghijklmnopqrstuvwxyz {00} abcdefghijklmnopqrstuvwxyz', '{00} abcdefghijklmnopqrs', '{00} abcdefghijklmnopqrst', 'abcdefghijklmnopqrstuvwxyz {0', '{0} abcdefghijklmnopqrstuvwxyz {', '{0,abcdefghijklmnopqrstuvwxyz}', '{0,foo,bar}', '{0,foo}{', '{0,number} {', '{00} {', '{ {00}', '{a} {', '{a} {00}', '{0,foo} {00}', '{0,number} {0,foo}', '{0,date} {0,number}', '{1,foo}', '{1,number}', '{1,number} {0}', '{1,date,short}', '{1,choice,0#a}', '{1,choice}', '{0, foo }', '{0,  Number  }', '{0, DATE ,short}', '{0,Time}', '{0,date,medium}', '{0,date,long}', '{0,date,full}', '{0,date, SHORT }', '{0,time,short}', '{0,time,HH:mm}', '{0,date,dd MMM yyyy}', '{0,number,#}', '{0,number,0}', '{0,number,0.00}', '{0,number,#,##0.##}', '{0,number, integer }', '{0,number,{x}', '{0,choice,0#a|1#b}', '{0,choice,}', '{0,choice,0#{0,number}}', '{0,spellout}', '{0,ordinal}', '{0,duration}', '{0,Foo}', '{a} {0,foo}', '{a} {0,number}', '{00} abcdefghijklmnopqrstu' }) {
    show(pattern, new List<Object>{ 'X' });
}
show('{0}{1}{2}', new List<Object>{ 'a{1}', '\'', '{' });
public class Loud {
    public override String toString() {
        System.debug('toString ran');
        return 'loud';
    }
}
show('{', new List<Object>{ new Loud() });
show('{0,number}', new List<Object>{ new Loud() });
show('{0,date}', new List<Object>{ new Loud() });
show('{0,choice,0#a}', new List<Object>{ new Loud() });
System.debug('carriage returns [' + String.format('{\r0\r}', new List<Object>{ 'X' }) + ']');
