// What texts that start with zeros make as Ids, by the API version of the class that runs it.
@IsTest
private class Tst_ZeroLedIdsByVersion {
    @IsTest static void api51() { System.assert(false, 'R: ' + Sb_ZeroIds51.observe()); }
    @IsTest static void api67() { System.assert(false, 'R: ' + Sb_ZeroIds67.observe()); }
}
