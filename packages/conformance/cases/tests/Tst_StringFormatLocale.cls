@IsTest
private class Tst_StringFormatLocale {
    // Each method ends in a failing assertion, so the recording holds every line it saw.

    @IsTest
    static void argumentsByLocaleAndTimeZone() {
        User u = new User(
            LastName = 'Fmt',
            Alias = 'sfl',
            Email = 'sfl@example.com',
            Username = 'sfl.strfmt@example.com.sbx',
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            TimeZoneSidKey = 'Europe/Copenhagen',
            LocaleSidKey = 'da_DK',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'da'
        );
        insert u;
        List<String> seen = new List<String>();
        List<String> settings = new List<String>{ 'da_DK|Europe/Copenhagen', 'de_DE|Asia/Kolkata', 'ar_EG|America/Los_Angeles', 'bn_BD|GMT', 'en_US|Pacific/Auckland' };
        for (String setting : settings) {
            u.LocaleSidKey = setting.substringBefore('|');
            u.TimeZoneSidKey = setting.substringAfter('|');
            update u;
            System.runAs(u) {
                Date d = Date.newInstance(2024, 3, 5);
                Datetime dt = Datetime.newInstanceGmt(2024, 3, 5, 14, 7, 9);
                seen.add(setting + ' [' + String.format('{0};{1};{2};{3};{4};{5};{6}', new List<Object>{
                    1234567, -1234567.50, 1234.5d, d, dt, Time.newInstance(14, 7, 9, 45), new List<Object>{ 1000, 1.5, dt }
                }) + ']');
                seen.add(setting + ' [' + String.format('{0};{1}', new List<Object>{ new Map<String, Datetime>{ 'k' => dt }, new Opportunity(Amount = 1000.5, CloseDate = d) }) + ']');
            }
        }
        System.assertEquals('', String.join(seen, '\n'));
    }
}
