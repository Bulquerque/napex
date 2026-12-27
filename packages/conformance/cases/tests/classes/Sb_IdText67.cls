// A class of API 67: what ==, equals and the asserts make of a text that is no Id beside an Id (case tests/Tst_IdTextComparisonByVersion).
public class Sb_IdText67 {
    public static String observe() {
        List<String> out = new List<String>();
        Id i = '001000000000001';
        Object oId = i;
        String bad = 'x';
        try { out.add('== ' + (i == bad)); } catch (Exception e) { out.add('== ' + e.getMessage()); }
        try { out.add('boxed == ' + (oId == bad)); } catch (Exception e) { out.add('boxed == ' + e.getMessage()); }
        try { out.add('equals ' + i.equals(bad)); } catch (Exception e) { out.add('equals ' + e.getMessage()); }
        try { System.assertEquals(oId, bad); out.add('assert passes'); } catch (Exception e) { out.add('assert ' + e.getMessage()); }
        try { System.assertNotEquals(oId, bad); out.add('not passes'); } catch (Exception e) { out.add('not ' + e.getMessage()); }
        return String.join(out, '|');
    }
}
