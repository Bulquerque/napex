public virtual class Sb_ContinuationStubbed {
    public static String ran = '';

    public Object answered() {
        ran += 'answered';
        return 'real answered';
    }

    public void nothing() {
        ran += 'nothing';
    }

    @TestVisible private Object seen() {
        ran += 'seen';
        return 'real seen';
    }

    private Object hidden() {
        ran += 'hidden';
        return 'real hidden';
    }

    public static Object fixed() {
        ran += 'fixed';
        return 'real fixed';
    }
}
