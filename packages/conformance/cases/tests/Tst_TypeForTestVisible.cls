@IsTest
private class Tst_TypeForTestVisible {
    @TestVisible
    private class Seen {}

    @IsTest
    static void ownTestVisible() {
        Assert.fail('' + Type.forName('Tst_TypeForTestVisible.Seen') + ', ' + Type.forName('Sb_TtSeen.Seen'));
    }
}
