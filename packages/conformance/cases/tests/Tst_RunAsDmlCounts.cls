// What System.runAs counts as DML statements and rows: each kind of user, nested blocks, a failed one and the limit of 150.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_RunAsDmlCounts {
    static List<String> out = new List<String>();

    static void note(String label) {
        out.add(label + ' ' + Limits.getDmlStatements() + '/' + Limits.getDmlRows());
    }

    static User unsaved(String name) {
        return new User(
            LastName = name,
            Alias = 'dmlc',
            Email = name + '@example.com',
            Username = name + '.dmlcounts@example.com.sbx',
            ProfileId = [SELECT ProfileId FROM User WHERE Id = :UserInfo.getUserId()].ProfileId,
            TimeZoneSidKey = 'Europe/Copenhagen',
            LocaleSidKey = 'da_DK',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US'
        );
    }

    static User me() {
        return new User(Id = UserInfo.getUserId());
    }

    static void statements(Integer count) {
        for (Integer i = 0; i < count; i++) Database.rollback(Database.setSavepoint());
    }

    static void inserts(Integer count) {
        for (Integer i = 0; i < count; i++) insert new Account(Name = 'a' + i);
    }

    @IsTest
    static void runningUser() {
        note('before');
        System.runAs(me()) {
            note('inside');
        }
        note('after');
        System.runAs(me()) {
        }
        note('again');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void savedUser() {
        User u = unsaved('saved');
        insert u;
        note('before');
        System.runAs(u) {
            note('inside');
            insert new Account(Name = 'in');
            note('inserted');
        }
        note('after');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void unsavedUser() {
        User u = unsaved('unsaved');
        note('before');
        System.runAs(u) {
            note('inside');
        }
        note('after');
        System.runAs(u) {
            note('second');
        }
        Assert.fail(String.join(out, ' | ') + ' | id ' + (u.Id != null));
    }

    @IsTest
    static void nested() {
        User u = unsaved('nested');
        note('before');
        System.runAs(me()) {
            note('outer');
            System.runAs(me()) {
                note('same');
                System.runAs(u) {
                    note('unsaved');
                }
                note('back');
            }
        }
        note('after');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void thrownInside() {
        try {
            System.runAs(me()) {
                Integer.valueOf('x');
            }
        } catch (Exception e) {
            note(e.getTypeName());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void unsavedUserRefused() {
        try {
            System.runAs(new User(LastName = 'refused')) {
                note('ran');
            }
        } catch (Exception e) {
            note(e.getTypeName());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void nullUser() {
        User u;
        try {
            System.runAs(u) {
                note('ran');
            }
        } catch (Exception e) {
            note(e.getTypeName());
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void freshInTestContext() {
        System.runAs(me()) {
            Test.startTest();
            note('started');
            System.runAs(me()) {
                note('inside');
            }
            Test.stopTest();
            note('stopped');
        }
        note('after');
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void lastAllowed() {
        statements(74);
        inserts(1);
        System.runAs(me()) {
            note('inside');
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void overTheLimit() {
        inserts(150);
        System.runAs(me()) {
            Assert.fail('ran');
        }
    }

    @IsTest
    static void unsavedOverTheLimitByTheBlock() {
        User u = unsaved('limitblock');
        inserts(149);
        System.runAs(u) {
            Assert.fail('ran');
        }
    }

    @IsTest
    static void unsavedOverTheLimitByTheUser() {
        User u = unsaved('limituser');
        inserts(150);
        System.runAs(u) {
            Assert.fail('ran');
        }
    }

    @IsTest
    static void unsavedAtTheLimit() {
        User u = unsaved('limitlast');
        inserts(148);
        System.runAs(u) {
            note('inside');
        }
        Assert.fail(String.join(out, ' | '));
    }

    @IsTest
    static void nullOverTheLimit() {
        User u;
        inserts(150);
        try {
            System.runAs(u) {
                note('ran');
            }
        } catch (Exception e) {
            note(e.getTypeName());
        }
        Assert.fail(String.join(out, ' | '));
    }
}
