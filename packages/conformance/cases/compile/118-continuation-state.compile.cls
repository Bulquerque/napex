// Continuation: which properties Apex may read and write (issue 215).
public class Sb_ContinuationStateWrite {
    public void run() {
        Continuation c = new Continuation(60);
        c.state = 'x';
    }
}
// next class
public class Sb_ContinuationStateRead {
    public void run() {
        Continuation c = new Continuation(60);
        Object held = c.state;
    }
}
// next class
// apiVersion: 60.0
public class Sb_ContinuationStateWrite60 {
    public void run() {
        Continuation c = new Continuation(60);
        c.state = 'x';
    }
}
// next class
// apiVersion: 34.0
public class Sb_ContinuationStateWrite34 {
    public void run() {
        Continuation c = new Continuation(60);
        c.state = 'x';
    }
}
// next class
public class Sb_ContinuationOthers {
    public void run() {
        Continuation c = new Continuation(60);
        c.timeout = c.timeout;
        c.continuationMethod = c.continuationMethod;
    }
}
