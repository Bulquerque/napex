// What anonymous Apex says for callout: before or after it sends, for a user with no access to any principal (card 175 Q91, Q93, Q94).
void call(String endpoint) {
    HttpRequest request = new HttpRequest();
    request.setEndpoint(endpoint);
    request.setMethod('GET');
    System.debug(request.getEndpoint());
    try {
        HttpResponse response = new Http().send(request);
        System.debug('sent to the host');
    } catch (Exception e) {
        System.debug(e.getMessage().containsIgnoreCase('proxy') ? e.getTypeName() + ', sent to the host' : e.getTypeName() + ' ' + e.getMessage());
    }
    System.debug(Limits.getCallouts());
}
call('callout:Sb_Missing/path');
call('callout:Sb_NamedOff/path');
call('callout:');
call('callout:/path');
call('CALLOUT:Sb_NamedFull/path');
call('callout:Sb NamedFull/path');
call('callout:Sb_NamedFull');
call('callout:Sb_NamedFull?q=1');
call('callout:Sb_NamedFull/a b');
call('callout:Sb_NamedFull/path?q=1');
call('callout:sb_namedfull/path');
call('callout:Sb_NamedBare/path');
call('callout:Sb_NamedLegacy/path');
HttpRequest merged = new HttpRequest();
merged.setEndpoint('callout:Sb_NamedBare/path');
merged.setMethod('POST');
merged.setHeader('X-Sb-Password', '{!$Credential.Password}');
try {
    new Http().send(merged);
    System.debug('sent to the host');
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
System.debug(Limits.getCallouts());
for (String endpoint : new List<String>{ 'callout:Sb_Missing/soap', 'callout:Sb_NamedFull/soap' }) {
    Sb_CoSoap.Stub stub = new Sb_CoSoap.Stub();
    stub.endpoint_x = endpoint;
    try {
        WebServiceCallout.invoke(stub, new Sb_CoSoap.Req(), new Map<String, Sb_CoSoap.Resp>(), new String[]{ stub.endpoint_x, 'sa', 'rq', 'rqns', 'ns', 'rn', 'Sb_CoSoap.Resp' });
        System.debug('sent to the host');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ' ' + e.getMessage());
    }
    System.debug(Limits.getCallouts());
}
