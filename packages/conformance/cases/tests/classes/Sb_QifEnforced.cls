public class Sb_QifEnforced {
    public static List<SObject> accounts() {
        return [SELECT AnnualRevenue, Name, AccountNumber FROM Account WITH SECURITY_ENFORCED];
    }

    public static List<SObject> run(String soql) {
        return Database.query(soql);
    }
}
