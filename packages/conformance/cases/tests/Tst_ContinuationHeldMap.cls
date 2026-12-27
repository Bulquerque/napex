// Whether a map that getRequests() gave shows requests added later, and whether each call gives the same map.
@IsTest
private class Tst_ContinuationHeldMap {
    @IsTest
    static void held() {
        List<String> out = new List<String>();
        Continuation c = new Continuation(60);
        Map<String, HttpRequest> held = c.getRequests();
        out.add('empty ' + held.size());
        HttpRequest first = new HttpRequest();
        first.setEndpoint('callout:Sb_Any/one');
        String label = c.addHttpRequest(first);
        out.add('held after add ' + held.size() + ' ' + held.containsKey(label));
        Map<String, HttpRequest> again = c.getRequests();
        out.add('again ' + again.size());
        out.add('same ' + (again === held) + ' ' + (c.getRequests() === again));
        HttpRequest second = new HttpRequest();
        second.setEndpoint('callout:Sb_Any/two');
        c.addHttpRequest(second);
        out.add('later ' + held.size() + ' ' + again.size() + ' ' + c.getRequests().size());
        System.assert(false, String.join(out, '\n'));
    }
}
