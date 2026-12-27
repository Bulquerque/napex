@IsTest
private class Tst_TypeForName {
    private class Hidden {}
    public class Shown {}
    @IsTest
    static void ownHiddenInside() {
        Assert.fail('one ' + Type.forName('Tst_TypeForName.Hidden') + ', empty ' + Type.forName('', 'Tst_TypeForName.Hidden') + ', null ' + Type.forName(null, 'Tst_TypeForName.Hidden'));
    }
    @IsTest
    static void ownHiddenElsewhere() {
        Assert.fail(Sb_TtLooker.look('Tst_TypeForName.Hidden'));
    }
    @IsTest
    static void ownHiddenMade() {
        Assert.fail(Sb_TtLooker.make('Tst_TypeForName.Hidden'));
    }
    @IsTest
    static void ownShownInside() {
        Assert.fail('one ' + Type.forName('Tst_TypeForName.Shown') + ', empty ' + Type.forName('', 'Tst_TypeForName.Shown') + ', null ' + Type.forName(null, 'Tst_TypeForName.Shown'));
    }
    @IsTest
    static void ownShownElsewhere() {
        Assert.fail(Sb_TtLooker.look('Tst_TypeForName.Shown'));
    }
    @IsTest
    static void ownShownMade() {
        Assert.fail(Sb_TtLooker.make('Tst_TypeForName.Shown'));
    }
    @IsTest
    static void plainHiddenInside() {
        Assert.fail(Sb_TtHolder.look('Sb_TtHolder.Hidden'));
    }
    @IsTest
    static void plainHiddenElsewhere() {
        Assert.fail(Sb_TtLooker.look('Sb_TtHolder.Hidden'));
    }
    @IsTest
    static void plainHiddenMade() {
        Assert.fail(Sb_TtLooker.make('Sb_TtHolder.Hidden'));
    }
    @IsTest
    static void plainShownInside() {
        Assert.fail(Sb_TtHolder.look('Sb_TtHolder.Shown'));
    }
    @IsTest
    static void plainShownElsewhere() {
        Assert.fail(Sb_TtLooker.look('Sb_TtHolder.Shown'));
    }
    @IsTest
    static void plainShownMade() {
        Assert.fail(Sb_TtLooker.make('Sb_TtHolder.Shown'));
    }
}
