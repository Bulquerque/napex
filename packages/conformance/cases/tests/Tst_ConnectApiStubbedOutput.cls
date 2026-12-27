// Whether Test.createStub can stub a class whose method returns an output.
@IsTest
private class Tst_ConnectApiStubbedOutput {
class Stub implements System.StubProvider {
    public Object handleMethodCall(Object target, String name, Type returnType, List<Type> paramTypes, List<String> paramNames, List<Object> args) {
        if (args[0] == 'null') {
            return null;
        }
        ConnectApi.NamedCredential made = new ConnectApi.NamedCredential();
        made.developerName = (String) args[0];
        return made;
    }
}

    @IsTest
    static void stubReturnsOutput() {
        List<String> out = new List<String>();
        Sb_ConnectApiWrapper w = (Sb_ConnectApiWrapper) Test.createStub(Sb_ConnectApiWrapper.class, new Stub());
        ConnectApi.NamedCredential made = w.fetch('Sb_Nope');
        out.add(made.developerName);
        out.add('' + w.fetch('null'));
        System.assertEquals('', String.join(out, '\n'));
    }
}
