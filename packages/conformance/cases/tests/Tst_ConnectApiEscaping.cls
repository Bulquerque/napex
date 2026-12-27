// Which characters JSON.serialize, toString and a property read change in the text of an output.
@IsTest
private class Tst_ConnectApiEscaping {
    static final List<String> TEXTS = new List<String>{ '"', '\'', '<', '>', '&', '&amp;', '\\', '/', '\n', '\t', 'é€', 'https://example.com/a?b=1&c=2' };

    @IsTest
    static void serialized() {
        List<String> out = new List<String>();
        for (String text : TEXTS) {
            ConnectApi.CredentialValue v = new ConnectApi.CredentialValue();
            v.value = text;
            out.add(JSON.serialize(v));
        }
        System.assertEquals('', String.join(out, ' ## '));
    }

    @IsTest
    static void readAndPrinted() {
        List<String> out = new List<String>();
        for (String text : TEXTS) {
            ConnectApi.CredentialValue v = new ConnectApi.CredentialValue();
            v.value = text;
            out.add(v.value + ' ' + (v.value == text) + ' ' + String.valueOf(v).substringAfter('value='));
        }
        System.assertEquals('', String.join(out, ' ## '));
    }

    @IsTest
    static void keysAndOtherShapes() {
        List<String> out = new List<String>();
        ConnectApi.CredentialValue v = new ConnectApi.CredentialValue();
        v.value = '<';
        ConnectApi.Credential c = new ConnectApi.Credential();
        c.credentials = new Map<String, ConnectApi.CredentialValue>{ 'a<b' => v };
        out.add(JSON.serialize(c));
        out.add(JSON.serializePretty(v));
        out.add(JSON.serialize(new List<Object>{ v, '<' }));
        out.add(JSON.serialize(new Map<String, Object>{ '<' => v }));
        System.assertEquals('', String.join(out, ' ## '));
    }
}
