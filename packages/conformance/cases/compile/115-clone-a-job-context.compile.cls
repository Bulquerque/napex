// Whether a FinalizerContext or a QueueableContext has a clone method.
public class Sb_CompileCase {
    static Object run(FinalizerContext ctx) {
        return ctx.clone();
    }
}
// next class
public class Sb_CompileCase2 {
    static Object run(QueueableContext ctx) {
        return ctx.clone();
    }
}
