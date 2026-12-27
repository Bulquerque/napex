@IsTest
private class Tst_MonthNamesLocale {
    // Each method ends in a failing assertion, so the recording holds every line it saw.
    // One user per method, moved through the locales, as a scratch org has few licenses.

    static void months(String language, String suffix) {
        User u = new User(
            LastName = 'Mon' + suffix,
            Alias = 'm' + suffix,
            Email = 'mon' + suffix + '@example.com',
            Username = 'mon' + suffix + '.monthnames@example.com.sbx',
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            TimeZoneSidKey = 'GMT',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = language
        );
        insert u;
        List<String> seen = new List<String>();
        for (String locale : new List<String>{ 'en_US', 'da_DK', 'de_DE', 'fr_FR', 'es', 'ja_JP', 'af_ZA' }) {
            u.LocaleSidKey = locale;
            update u;
            System.runAs(u) {
                List<String> names = new List<String>();
                for (Integer m = 1; m <= 12; m++) {
                    Datetime d = Datetime.newInstanceGmt(2026, m, 5, 12, 0, 0);
                    names.add(d.formatGmt('MMM/MMMM/d. MMMM'));
                }
                seen.add(UserInfo.getLocale() + ' ' + UserInfo.getLanguage() + ': ' + String.join(names, ','));
            }
        }
        System.assertEquals('', String.join(seen, ' | '));
    }

    @IsTest
    static void languageEnUs() {
        months('en_US', 'en');
    }

    @IsTest
    static void languageDa() {
        months('da', 'da');
    }

    @IsTest
    static void languageDe() {
        months('de', 'de');
    }

    @IsTest
    static void languageFr() {
        months('fr', 'fr');
    }

    @IsTest
    static void languageEs() {
        months('es', 'es');
    }

    @IsTest
    static void languageJa() {
        months('ja', 'ja');
    }
}
