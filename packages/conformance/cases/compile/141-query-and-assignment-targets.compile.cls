// Which declared types take a query or a count, and assignments of an SObject, a list of another element type and a void call.
public class QueryToObject {
    Object a = [SELECT Id FROM Account LIMIT 1];
}
// next class
public class QueryToBoolean {
    Boolean a = [SELECT Id FROM Account LIMIT 1];
}
// next class
public class QueryToId {
    Id a = [SELECT Id FROM Account LIMIT 1];
}
// next class
public class QueryToObjectList {
    List<Object> a = [SELECT Id FROM Account];
}
// next class
public class QueryToSet {
    Set<Account> a = [SELECT Id FROM Account];
}
// next class
public class CountToWiderNumbers {
    Long a = [SELECT COUNT() FROM Account];
    Decimal b = [SELECT COUNT() FROM Account];
    Object c = [SELECT COUNT() FROM Account];
}
// next class
public class CountToRecord {
    Account a = [SELECT COUNT() FROM Account];
}
// next class
public class LocalSObjectToAccount {
    void run() {
        SObject s = new Account();
        Account a = s;
    }
}
// next class
public class FieldSObjectToAccount {
    SObject s = new Account();
    Account a = s;
}
// next class
public class FieldListArguments {
    List<String> a = new List<Integer>();
}
// next class
public class FieldVoidValue {
    String a = System.debug('x');
}
