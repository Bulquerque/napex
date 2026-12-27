// Calls that read like an instance method through a type's name and are not.
public class Sb_OkVariable {
    void run() {
        Url url = Url.getOrgDomainUrl();
        String host = url.getHost();
        Version version = new Version(1, 0);
        Integer major = version.major();
    }
}
// next class
public class Sb_OkField {
    String url = 'a';
    static Location location;
    void run() {
        Integer n = url.length();
        Decimal d = location.getLatitude();
    }
}
// next class
public class Sb_OkStatics {
    void run() {
        String s = String.valueOf(1);
        String f = String.format('a', new List<Object>());
        Integer i = Integer.valueOf('1');
        Url u = Url.getOrgDomainUrl();
        Type t = Type.forName('String');
        Datetime n = Datetime.now();
    }
}
// next class
public class Sb_OkDescribe {
    void run() {
        Schema.DescribeSObjectResult d = Account.SObjectType.getDescribe();
        Schema.DescribeSObjectResult e = SObjectType.Account;
        String n = Schema.SObjectType.Account.getName();
        String m = Account.Name.getDescribe().getName();
    }
}
// next class
public class Sb_OkOwnClass {
    public class Pattern {
        public String pattern() {
            return 'a';
        }
    }
    Pattern pattern = new Pattern();
    String run() {
        return Pattern.pattern();
    }
}
// next class
public class Sb_OkSObjectName {
    void run() {
        Schema.SObjectType t = Account.getSObjectType();
    }
}
// next class
public class Sb_OkSObjectLocation {
    void run() {
        Schema.SObjectType t = Location.getSObjectType();
    }
}
// next class
public class Sb_OkSObjectAddress {
    void run() {
        Schema.SObjectType t = Address.getSObjectType();
    }
}
// next class
public class Sb_OkListClass {
    void run() {
        List<String> names = new List<String>();
        Integer n = names.size();
    }
}
// next class
public class Sb_OkLocationValue {
    void run() {
        Location here = Location.newInstance(1, 1);
        Double d = here.getDistance(here, 'km');
    }
}
