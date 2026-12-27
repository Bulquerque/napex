// What a text that is no Id beside an Id gives, by the API version of the class that compares them.
@IsTest
private class Tst_IdTextComparisonByVersion {
    @IsTest static void api31() { System.assert(false, 'R: ' + Sb_IdText31.observe()); }
    @IsTest static void api67() { System.assert(false, 'R: ' + Sb_IdText67.observe()); }
}
