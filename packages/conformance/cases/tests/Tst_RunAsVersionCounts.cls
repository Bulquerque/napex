// What System.runAs(Version) does, and counts, in code of no package.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_RunAsVersionCounts {
    static List<String> out = new List<String>();

    static void note(String label) {
        out.add(label + ' ' + Limits.getDmlStatements() + '/' + Limits.getDmlRows());
    }

    @IsTest
    static void version() {
        note('before');
        try {
            System.runAs(new Version(1, 0)) {
                note('inside');
            }
        } catch (Exception e) {
            note(e.getTypeName() + ' ' + e.getMessage());
        }
        note('after');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void changesNothing() {
        String me = UserInfo.getUserId();
        System.runAs(new Version(2, 5, 1)) {
            note('same user ' + (UserInfo.getUserId() == me));
            insert new Account(Name = 'a');
            note('inserted');
            try {
                insert new PermissionSet(Name = 'Sb_Version_Counts', Label = 'Sb Version Counts');
                note('mixed ok');
            } catch (DmlException e) {
                note(e.getDmlStatusCode(0));
            }
        }
        note('after');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void nested() {
        System.runAs(new User(Id = UserInfo.getUserId())) {
            System.runAs(new Version(1, 0)) {
                note('inside');
            }
        }
        note('after');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void thrownInside() {
        try {
            System.runAs(new Version(1, 0)) {
                Integer.valueOf('x');
            }
        } catch (Exception e) {
            note(e.getTypeName());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void nullVersion() {
        Version v;
        try {
            System.runAs(v) {
                note('ran');
            }
        } catch (Exception e) {
            note(e.getTypeName() + ' ' + e.getMessage());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void atTheLimit() {
        for (Integer i = 0; i < 150; i++) insert new Account(Name = 'a' + i);
        System.runAs(new Version(1, 0)) {
            note('inside');
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void mixedWithoutTheBlock() {
        insert new Account(Name = 'a');
        try {
            insert new PermissionSet(Name = 'Sb_Version_Counts', Label = 'Sb Version Counts');
            note('mixed ok');
        } catch (DmlException e) {
            note(e.getDmlStatusCode(0));
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void mixedAfterTheBlock() {
        System.runAs(new Version(1, 0)) {
            insert new PermissionSet(Name = 'Sb_Version_Counts', Label = 'Sb Version Counts');
        }
        try {
            insert new Account(Name = 'a');
            note('mixed ok');
        } catch (DmlException e) {
            note(e.getDmlStatusCode(0));
        }
        Assert.fail(String.join(out, ' | '));
    }
}
