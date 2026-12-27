// Which characters String.format's pattern language skips as blanks, and the number, date and choice styles it takes.
void show(String label, String pattern) {
    try {
        System.debug(label + ' [' + String.format(pattern, new List<Object>{ 'X' }) + ']');
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage().replace('\f', '<FF>').replace('\u000B', '<VT>').replace('\u0085', '<NEL>').replace('\u200E', '<LRM>').replace('\u200F', '<RLM>').replace('\u2028', '<LS>').replace('\u2029', '<PS>').replace('\u00a0', '<NBSP>').replace('\u001C', '<FS>'));
    }
}
Map<String, String> blanks = new Map<String, String>{
    'ff' => '\f', 'vt' => '\u000B', 'nel' => '\u0085', 'lrm' => '\u200E', 'rlm' => '\u200F', 'ls' => '\u2028', 'ps' => '\u2029',
    'nbsp' => '\u00a0', 'fs' => '\u001C', 'ogham' => '\u1680', 'emspace' => '\u2003', 'ideographic' => '\u3000', 'bom' => '\uFEFF'
};
for (String name : blanks.keySet()) {
    String b = blanks.get(name);
    show(name + ' around', '{' + b + '0' + b + '}');
    show(name + ' before type', '{0,' + b + 'number' + b + '}');
    show(name + ' in style', '{0,number,' + b + 'integer' + b + '}');
    show(name + ' in choice', '{0,choice,' + b + '0#a}');
}
for (String style : new List<String>{ 'INTEGER', 'Currency', 'PERCENT', ',', ',,', '#,', '0,', ',0', ',#', '#,,#', '.', '0.', '.0', '.#', '#.', ',.', '0,.0', '#0', '00.00##' }) {
    show('number ' + style, '{0,number,' + style + '}');
}
for (String style : new List<String>{ 'Short', 'MEDIUM', 'Long', 'FULL', 'y', 'MMMMMMMM', '-', ':', ' ', 'dd-MM-yyyy HH:mm', 'mmmmmmm' }) {
    show('date ' + style, '{0,date,' + style + '}');
    show('time ' + style, '{0,time,' + style + '}');
}
for (String style : new List<String>{ '2#a|1#b', '1#a|1#b', '0#a|', '0#', '0#a||1#b', '|0#a', '0#a|b', '0 #a', ' 0#a', '0<a', '007#a', '99999999999999999999#a', '0#a#b', '0#a<b', '0#{1}', '0#{00}', '0#{01,number}', '0#{2147483648}', '0#{1,number}' }) {
    show('choice ' + style, '{0,choice,' + style + '}');
}
