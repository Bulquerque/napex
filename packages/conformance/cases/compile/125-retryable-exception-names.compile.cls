// The names EventBus.RetryableException is written by, and what a class may do with it.
public class Sb_ReUnqualified {
    public static void run() {
        throw new RetryableException('x');
    }
}
// next class
public class Sb_ReSystem {
    public static void run() {
        throw new System.RetryableException('x');
    }
}
// next class
public class Sb_ReSubclass {
    public class ReException extends EventBus.RetryableException {}
}
// next class
public class Sb_ReSetRetries {
    public static void run() {
        EventBus.TriggerContext.currentContext().retries = 1;
    }
}
// next class
public class Sb_ReLowerCase {
    public static void run() {
        throw new eventbus.retryableexception('x');
    }
}
