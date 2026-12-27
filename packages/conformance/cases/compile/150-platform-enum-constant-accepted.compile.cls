// Uses of a constant of a platform enum that the org takes.
public class Sb_EaUses {
    static String take(Object o) { return 'o'; }
    static String take(LoggingLevel l) { return 'l'; }
    static String text(String s) { return 's'; }
    static String text(LoggingLevel l) { return 'l'; }
    static void either(System.LoggingLevel l, Dom.XmlNodeType t, Schema.DisplayType d) {}
    public static void run(LoggingLevel level) {
        LoggingLevel a = LoggingLevel.WARN;
        System.LoggingLevel b = System.LoggingLevel.WARN;
        LoggingLevel c = System.LoggingLevel.WARN;
        Object o = LoggingLevel.WARN;
        Dom.XmlNodeType t = Dom.XmlNodeType.TEXT;
        Schema.DisplayType d = Schema.DisplayType.STRING;
        Schema.DisplayType e = DisplayType.STRING;
        either(LoggingLevel.WARN, Dom.XmlNodeType.TEXT, DisplayType.STRING);
        System.debug(LoggingLevel.WARN, 'x');
        System.debug(System.LoggingLevel.WARN);
        String s = take(LoggingLevel.WARN) + text(LoggingLevel.WARN);
        String n = LoggingLevel.WARN.name() + System.LoggingLevel.WARN.toString() + LoggingLevel.WARN;
        Integer i = LoggingLevel.WARN.ordinal() + LoggingLevel.WARN.hashCode() + Dom.XmlNodeType.TEXT.ordinal();
        Boolean q = LoggingLevel.WARN.equals('WARN') && level == LoggingLevel.WARN && LoggingLevel.WARN != null && a === LoggingLevel.WARN;
        List<LoggingLevel> l = new List<LoggingLevel>{ LoggingLevel.WARN, level };
        Set<LoggingLevel> set1 = new Set<LoggingLevel>{ LoggingLevel.WARN };
        Map<LoggingLevel, String> m = new Map<LoggingLevel, String>{ LoggingLevel.WARN => 'w' };
        String w = m.get(LoggingLevel.WARN);
        Boolean r = o == LoggingLevel.WARN && t == Dom.XmlNodeType.TEXT && d == Schema.DisplayType.STRING && e != DisplayType.ID;
        Schema.DescribeFieldResult field = Account.Name.getDescribe();
        Boolean u = field.getType() == Schema.DisplayType.STRING && field.getSoapType() != SoapType.ID;
        JSONParser parser = JSON.createParser('{}');
        Boolean v = parser.nextToken() == System.JSONToken.START_OBJECT && parser.getCurrentToken() != JSONToken.END_OBJECT;
        ApexPages.Message message = new ApexPages.Message(ApexPages.Severity.ERROR, 'x');
        Boolean x = message.getSeverity() == ApexPages.Severity.ERROR;
        System.assertEquals(LoggingLevel.WARN, level);
        Assert.areEqual(LoggingLevel.WARN, level);
        String y = String.valueOf(LoggingLevel.WARN) + JSON.serialize(LoggingLevel.WARN);
        LoggingLevel z = LoggingLevel.valueOf('WARN');
        Integer k = LoggingLevel.values().indexOf(LoggingLevel.WARN);
        LoggingLevel f = level == null ? LoggingLevel.WARN : level;
        LoggingLevel g = level ?? LoggingLevel.WARN;
        Integer j = l.indexOf(LoggingLevel.WARN);
        switch on LoggingLevel.WARN {
            when WARN {}
            when else {}
        }
    }
}
