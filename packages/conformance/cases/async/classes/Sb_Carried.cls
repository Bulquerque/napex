public class Sb_Carried {
    public static void fail(Exception e) {
        throw e;
    }

    public static Map<String, Exception> make() {
        Map<String, Exception> made = new Map<String, Exception>();
        Sb_CarriedException fresh = new Sb_CarriedException('fresh');
        fresh.code = 8;
        fresh.note = 'changed';
        made.put('custom new', fresh);
        try {
            try {
                Integer x = 1 / 0;
            } catch (Exception below) {
                throw new Sb_CarriedException('outer', below);
            }
        } catch (Exception e) {
            made.put('custom thrown', e);
        }
        made.put('dml new', new DmlException('never thrown'));
        try {
            fail(new DmlException('by hand'));
        } catch (Exception e) {
            made.put('dml thrown', e);
        }
        try {
            insert new List<Account>{ new Account(Name = 'Sb_Carried ok'), new Account() };
        } catch (Exception e) {
            made.put('dml raised', e);
        }
        try {
            List<Account> saved = new List<Account>{ new Account(Name = 'Sb_Carried ok'), new Account(Name = 'Sb_Carried ok'), new Account(Name = 'Sb_Carried ok') };
            insert saved;
            saved[0].Name = null;
            saved[2].Name = null;
            update saved;
        } catch (Exception e) {
            made.put('dml updated', e);
        }
        made.put('math new', new MathException());
        try {
            Integer x = 1 / 0;
        } catch (Exception e) {
            made.put('math raised', e);
        }
        try {
            Account a = [SELECT Id FROM Account WHERE Name = 'Sb_Carried none'];
        } catch (Exception e) {
            made.put('query raised', e);
        }
        Sb_CarriedException caused = new Sb_CarriedException();
        caused.initCause(new ListException('under'));
        made.put('custom caused', caused);
        return made;
    }

    public static String describe(Exception e) {
        List<String> lines = new List<String>();
        lines.add('type ' + e.getTypeName());
        lines.add('message ' + e.getMessage());
        try {
            lines.add('line ' + e.getLineNumber());
        } catch (Exception x) {
            lines.add('line ' + x.getTypeName() + ' ' + x.getMessage());
        }
        lines.add('stack ' + e.getStackTraceString().replaceAll('\\nAnonymousBlock: line \\d+, column 1', ''));
        lines.add('string ' + String.valueOf(e).replaceAll('\\n', ' '));
        if (e instanceof Sb_CarriedException) {
            Sb_CarriedException own = (Sb_CarriedException) e;
            lines.add('code ' + own.code + ' note ' + own.note);
        }
        if (e instanceof DmlException && (e.getMessage().startsWith('Insert failed') || e.getMessage().startsWith('Update failed'))) {
            try {
                lines.add('rows ' + e.getNumDml());
                for (Integer i = 0; i < e.getNumDml(); i++) {
                    lines.add('row ' + e.getDmlIndex(i) + ' ' + (e.getDmlId(i) == null ? 'no id' : 'id') + ' ' + e.getDmlStatusCode(i) + ' ' + e.getDmlType(i) + ' ' + e.getDmlFieldNames(i) + ' ' + e.getDmlMessage(i));
                }
            } catch (Exception x) {
                lines.add('rows ' + x.getTypeName() + ' ' + x.getMessage());
            }
        }
        if (e.getCause() != null) {
            lines.add('cause {' + describe(e.getCause()) + '}');
        }
        return String.join(lines, '\n');
    }
}
