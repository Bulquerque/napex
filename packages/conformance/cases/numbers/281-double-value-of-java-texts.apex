// Double.valueOf of the texts Java reads beyond plain decimals: NaN, Infinity, the d and f suffixes, hex, and their near misses.
List<String> texts = new List<String>{
    'NaN', '+NaN', '-NaN', ' NaN ', 'nan', 'NAN', 'NaNd',
    'Infinity', '+Infinity', '-Infinity', ' -Infinity ', 'infinity', 'INFINITY', 'Inf', '-inf', 'Infinityd',
    '1d', '1D', '1f', '1F', '-1.5d', '+.5f', '1.d', '1e2d', '1d ', '1 d', '1dd', '1l', '1L', 'd', '.d',
    '0x1p3', '-0X1.8P1d', '0x.8p1', '0x1.p1', '0x10', '0x1p', '0xp1',
    '1e400', '-1e400', '1e-400', '0x1p1024',
    '1_000', '1,5', '', '   ', '.', '+', '1e', 'e1', '- 1', '++1',
    '\t1\n', String.fromCharArray(new List<Integer>{ 1, 49 }), String.fromCharArray(new List<Integer>{ 160, 49 }),
    String.fromCharArray(new List<Integer>{ 49, 8195 }), String.fromCharArray(new List<Integer>{ 1633 })
};
for (Integer i = 0; i < texts.size(); i++) {
    String s = texts[i];
    try {
        System.debug(i + ' [' + (i == 53 ? 'control' : s) + '] ' + Double.valueOf(s));
    } catch (Exception e) {
        System.debug(i + ' [' + s + '] ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
for (Object o : new List<Object>{ 'NaN', '-Infinity', '1d', 'nan' }) {
    try {
        System.debug('object ' + Double.valueOf(o));
    } catch (Exception e) {
        System.debug('object ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
