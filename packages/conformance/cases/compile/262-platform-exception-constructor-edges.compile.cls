// Null, another type and name=value pairs given to platform exceptions whose constructors are limited or hidden.
public class Sb_N_CA_Base {
    public static void run() {
        Object made = new ConnectApi.ConnectApiException(null);
    }
}
// next class
public class Sb_N_CA_NotFound {
    public static void run() {
        Object made = new ConnectApi.NotFoundException(null);
    }
}
// next class
public class Sb_N_CA_Rate {
    public static void run() {
        Object made = new ConnectApi.RateLimitException(null);
    }
}
// next class
public class Sb_I_CA_Base {
    public static void run() {
        Object made = new ConnectApi.ConnectApiException(1);
    }
}
// next class
public class Sb_P_Math {
    public static void run() {
        Object made = new MathException(message = 'x');
    }
}
// next class
public class Sb_P_NoData {
    public static void run() {
        Object made = new NoDataFoundException(message = 'x');
    }
}
// next class
public class Sb_TN_NoData {
    public static void run() {
        Object made = new NoDataFoundException(null, null);
    }
}
// next class
public class Sb_TN_Zip {
    public static void run() {
        Object made = new Compression.ZipException(null, null);
    }
}
// next class
public class Sb_TN_AuraHandled {
    public static void run() {
        Object made = new AuraHandledException((String) null);
    }
}
