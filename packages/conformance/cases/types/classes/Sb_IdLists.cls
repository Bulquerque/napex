public class Sb_IdLists {
    public class Req {
        @InvocableVariable public List<Id> ids;
        @InvocableVariable public List<String> texts;
    }
    public class Res {
        @InvocableVariable public String seen;
        @InvocableVariable public List<Id> idsOut;
        @InvocableVariable public List<String> textsOut;
    }

    @InvocableMethod(label='Sb Id Lists')
    public static List<Res> run(List<Req> reqs) {
        List<Res> out = new List<Res>();
        for (Req r : reqs) {
            Res s = new Res();
            s.seen = 'ids ' + each(r.ids) + ' texts ' + each(r.texts);
            s.idsOut = r.ids;
            s.textsOut = r.texts;
            out.add(s);
        }
        return out;
    }

    public static String each(Object items) {
        if (items == null) return 'null';
        String out = '[';
        for (Object o : (List<Object>) items) out += Sb_IdTypes.k(o) + ':' + o + ' ';
        return out + ']';
    }
}
