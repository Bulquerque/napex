// The members of EventBus.TriggerContext for a resume checkpoint, and a property Apex may not have.
public class Sb_TriggerContextCheckpoint {
    void run() {
        EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
        c.setResumeCheckpoint('1');
        String s = c.getResumeCheckpoint();
    }
}
// next class
public class Sb_TriggerContextProperty {
    void run() {
        String s = EventBus.TriggerContext.currentContext().resumeCheckpoint;
    }
}
// next class
public class Sb_InvalidReplayIdNames {
    void run() {
        try {
            EventBus.TriggerContext.currentContext().setResumeCheckpoint('1');
        } catch (EventBus.InvalidReplayIdException e) {
            Exception base = e;
        }
    }
}
// next class
public class Sb_InvalidReplayIdUnqualified {
    void run() {
        InvalidReplayIdException e;
    }
}
// next class
public class Sb_InvalidReplayIdNew {
    void run() {
        Exception e = new EventBus.InvalidReplayIdException('x');
    }
}
