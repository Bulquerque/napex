public class Sb_EqBatch implements Database.Batchable<SObject>, Database.Stateful {
    public static Database.SaveResult keptResult;
    AccessLevel built = AccessLevel.USER_MODE;
    AccessLevel level;
    AccessLevel twin;
    AccessLevel later;
    Database.SaveResult result;
    Database.SaveResult same;
    List<Object> held;

    public Iterable<SObject> start(Database.BatchableContext context) {
        level = AccessLevel.USER_MODE;
        twin = level;
        result = Database.insert(new Account(), false);
        same = result;
        keptResult = result;
        held = new List<Object>{ level, result };
        note('start');
        later = AccessLevel.USER_MODE;
        return new List<SObject>{ new Account(Name = 'Sbeq scope') };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        note('execute');
        later = AccessLevel.SYSTEM_MODE;
    }

    public void finish(Database.BatchableContext context) {
        note('finish');
    }

    private void note(String step) {
        List<String> lines = new List<String>{
            'level ' + (level == AccessLevel.USER_MODE) + ' ' + (level === AccessLevel.USER_MODE) + ' ' + (level != AccessLevel.USER_MODE) + ' ' + level.equals(AccessLevel.USER_MODE),
            'built ' + (built == AccessLevel.USER_MODE) + ' twin ' + (level == twin) + ' ' + (level === twin) + ' ' + (level == built) + ' held ' + (held[0] == level),
            'later ' + later + ' ' + (later == AccessLevel.USER_MODE) + ' ' + (later == AccessLevel.SYSTEM_MODE),
            'text ' + level,
            'result ' + (result == same) + ' ' + (result === same) + ' static ' + (keptResult == null ? 'null' : String.valueOf(result == keptResult)) + ' held ' + (held[1] == result),
            'result text ' + result
        };
        insert new Account(Name = 'Sbeq ' + step, Description = String.join(lines, ' / '));
    }
}
