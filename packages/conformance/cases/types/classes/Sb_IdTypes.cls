// The runtime type of an Id, as a failed cast names it, for the cases and the flow Sb_IdTypes.
public class Sb_IdTypes {
    public class Req {
        @InvocableVariable public Id recordId;
        @InvocableVariable public String text;
        @InvocableVariable public Id idFromText;
        @InvocableVariable public String textFromText;
        @InvocableVariable public List<String> texts;
    }
    public class Res {
        @InvocableVariable public String seen;
        @InvocableVariable public Id idOut;
        @InvocableVariable public String textOut;
        @InvocableVariable public List<Id> idsOut;
        @InvocableVariable public String textsSeen;
    }

    public static String k(Object o) {
        if (o == null) return 'null';
        try {
            Date d = (Date) o;
            return 'Date';
        } catch (System.TypeException e) {
            return e.getMessage().substringBetween('runtime type ', ' to ');
        }
    }

    @InvocableMethod(label='Sb Id Types')
    public static List<Res> run(List<Req> reqs) {
        List<Res> out = new List<Res>();
        for (Req r : reqs) {
            Res s = new Res();
            s.seen = k(r.recordId) + ' ' + k(r.text) + ' ' + k(r.idFromText) + ' ' + k(r.textFromText);
            s.idOut = r.recordId;
            s.textOut = r.recordId;
            if (r.texts != null) {
                s.textsSeen = '';
                for (Object o : r.texts) s.textsSeen += k(o) + ' ';
                s.idsOut = new List<Id>{ r.texts[0] };
            }
            out.add(s);
        }
        return out;
    }
}
