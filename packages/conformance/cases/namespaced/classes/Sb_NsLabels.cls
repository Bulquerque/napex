public class Sb_NsLabels {
    public static void show() {
        for (String ns : new List<String>{ '', null, 'maxm', 'MAXM', 'c', 'other' }) {
            try { System.debug(ns + ' [' + System.Label.get(ns, 'Sb_NsHello') + ']'); } catch (Exception e) { System.debug(ns + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
        }
        try { System.debug(Label.translationExists(null, 'Sb_NsHello', 'en_US')); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
        try { System.debug(Label.get('maxm', 'Sb_NsNope')); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
        try { System.debug(Label.get('', 'maxm__Sb_NsHello')); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
    }
}
