// A class of API 51: what assignment, Id.valueOf, an Id map key and an Id parameter make of texts that start with zeros (case tests/Tst_ZeroLedIdsByVersion).
public class Sb_ZeroIds51 {
    public static String observe() {
        List<String> out = new List<String>();
        for (String s : new List<String>{ '000000000000000', '000000000000001', '000000000000000AAA', '000000000000000000', '000000000000000001' }) {
            try { Id a = s; out.add('assign ' + s + ' ' + a + ' param ' + take(s)); } catch (Exception e) { out.add('assign ' + s + ' ' + e.getTypeName()); }
            try { out.add('valueOf ' + s + ' ' + Id.valueOf(s)); } catch (Exception e) { out.add('valueOf ' + s + ' ' + e.getTypeName() + ' ' + e.getMessage()); }
            Object boxed = s;
            out.add('instanceof ' + s + ' ' + (boxed instanceof Id));
        }
        try {
            Map<Id, String> byId = new Map<Id, String>{ '000000000000000001' => 'one', '000000000000000002' => 'two' };
            out.add('map ' + byId.size() + ' ' + byId.get('000000000000000001') + ' ' + byId.keySet());
        } catch (Exception e) { out.add('map ' + e.getTypeName() + ' ' + e.getMessage()); }
        return String.join(out, '|');
    }

    private static String take(Id value) {
        return String.valueOf(value);
    }
}
