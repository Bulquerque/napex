// Which assignments to a field the schema marks neither createable nor updateable compile in a class, one class each.
public class Sb_AssignLogFile {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.LogFile = Blob.valueOf('abc');
    }
}
// next class
public class Sb_CtorLogFile {
    public static void run() {
        EventLogFile r = new EventLogFile(LogFile = Blob.valueOf('abc'));
    }
}
// next class
public class Sb_AssignLogDate {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.LogDate = Datetime.now();
    }
}
// next class
public class Sb_CtorLogDate {
    public static void run() {
        EventLogFile r = new EventLogFile(LogDate = Datetime.now());
    }
}
// next class
public class Sb_AssignEventType {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.EventType = 'Login';
    }
}
// next class
public class Sb_CtorEventType {
    public static void run() {
        EventLogFile r = new EventLogFile(EventType = 'Login');
    }
}
// next class
public class Sb_AssignRaw {
    public static void run() {
        EmailCapture r = new EmailCapture();
        r.RawMessage = Blob.valueOf('abc');
    }
}
// next class
public class Sb_CtorRaw {
    public static void run() {
        EmailCapture r = new EmailCapture(RawMessage = Blob.valueOf('abc'));
    }
}
// next class
public class Sb_AssignCreated {
    public static void run() {
        Account r = new Account();
        r.CreatedDate = Datetime.now();
    }
}
// next class
public class Sb_CtorCreated {
    public static void run() {
        Account r = new Account(CreatedDate = Datetime.now());
    }
}
// next class
// apiVersion: 55.0
public class Sb_AssignLogFileOld {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.LogFile = Blob.valueOf('abc');
    }
}
// next class
public class Sb_AssignLength {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.LogFileLength = 5;
    }
}
// next class
public class Sb_AssignContentType {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.LogFileContentType = 'a';
    }
}
// next class
public class Sb_AssignVersion {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.ApiVersion = 5;
    }
}
// next class
public class Sb_AssignSequence {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.Sequence = 5;
    }
}
// next class
public class Sb_AssignNames {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.LogFileFieldNames = 'a';
    }
}
// next class
public class Sb_AssignDeleted {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.IsDeleted = true;
    }
}
// next class
public class Sb_AssignCreatedAt {
    public static void run() {
        EventLogFile r = new EventLogFile();
        r.CreatedDate = Datetime.now();
    }
}
