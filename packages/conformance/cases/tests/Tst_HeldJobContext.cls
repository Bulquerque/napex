// An async job that holds a FinalizerContext or a QueueableContext, and the JSON of each.
@IsTest
private class Tst_HeldJobContext {
    static void note(String tag, List<String> lines) {
        insert new Account(Name = tag, Description = String.join(lines, '\n'));
    }

    static String report() {
        List<String> out = new List<String>();
        for (Account a : [SELECT Name, Description FROM Account ORDER BY Name]) out.add(a.Name + ': ' + a.Description);
        return String.join(out, '\n');
    }

    static String mask(String text, Id jobId, String requestId) {
        if (text == null) return null;
        return text.replace(String.valueOf(jobId), '<job>').replace(requestId, '<request>');
    }

    class FailedException extends Exception {
        public Integer code = 7;
    }

    class Box {
        FinalizerContext ctx;
        Box(FinalizerContext ctx) { this.ctx = ctx; }
    }

    class Parent implements Queueable {
        String mode;
        Parent(String mode) { this.mode = mode; }
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(new Fin(mode, ctx));
            if (mode == 'custom') throw new FailedException('boom', new MathException('deep'));
            if (mode == 'system') { Integer x = 1 / 0; }
        }
    }

    class Fin implements Finalizer {
        String mode;
        QueueableContext parent;
        Fin(String mode, QueueableContext parent) { this.mode = mode; this.parent = parent; }
        public void execute(FinalizerContext ctx) {
            try {
                Id next = System.enqueueJob(new Holder(ctx, parent));
                note('1 finalizer', new List<String>{ 'accepted ' + (next != null) });
            } catch (Exception e) {
                note('1 finalizer', new List<String>{ e.getTypeName() + ' ' + e.getMessage() });
            }
        }
    }

    class Holder implements Queueable {
        FinalizerContext held;
        QueueableContext parent;
        Box box;
        List<FinalizerContext> listed;
        String jobId;
        String requestId;
        String stack;
        Holder(FinalizerContext held, QueueableContext parent) {
            this.held = held;
            this.parent = parent;
            this.box = new Box(held);
            this.listed = new List<FinalizerContext>{ held, held };
            this.jobId = held.getAsyncApexJobId();
            this.requestId = held.getRequestId();
            this.stack = held.getException() == null ? null : held.getException().getStackTraceString();
        }
        public void execute(QueueableContext ctx) {
            List<String> lines = new List<String>();
            try {
                lines.add('result ' + held.getResult());
                Exception e = held.getException();
                if (e == null) {
                    lines.add('exception null');
                } else {
                    lines.add('type ' + e.getTypeName());
                    lines.add('message ' + e.getMessage());
                    lines.add('line ' + e.getLineNumber());
                    lines.add('same stack ' + (e.getStackTraceString() == stack));
                    lines.add('cause ' + (e.getCause() == null ? 'null' : e.getCause().getTypeName() + ' ' + e.getCause().getMessage()));
                    if (e instanceof FailedException) lines.add('code ' + ((FailedException) e).code);
                }
                lines.add('same job ' + (held.getAsyncApexJobId() == jobId));
                lines.add('new job ' + (held.getAsyncApexJobId() == ctx.getJobId()));
                lines.add('same request ' + (held.getRequestId() == requestId));
                lines.add('parent is held job ' + (parent.getJobId() == jobId));
                lines.add('boxed ' + box.ctx.getResult() + ' ' + (box.ctx == held));
                lines.add('listed ' + listed[0].getResult() + ' ' + (listed[0] == listed[1]) + ' ' + (listed[0] == held));
            } catch (Exception thrown) {
                lines.add(thrown.getTypeName() + ' ' + thrown.getMessage());
            }
            note('2 holder', lines);
        }
    }

    static void chain(String mode) {
        Test.startTest();
        System.enqueueJob(new Parent(mode));
        try {
            Test.stopTest();
        } catch (Exception e) {
            note('3 stopTest', new List<String>{ e.getTypeName() + ' ' + e.getMessage() });
        }
        System.assertEquals('', report());
    }

    @IsTest static void heldAfterSuccess() { chain('ok'); }
    @IsTest static void heldAfterACustomException() { chain('custom'); }
    @IsTest static void heldAfterASystemException() { chain('system'); }

    class JsonParent implements Queueable {
        Boolean fails;
        JsonParent(Boolean fails) { this.fails = fails; }
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(new JsonFin(ctx));
            if (fails) throw new FailedException('boom');
        }
    }

    class JsonFin implements Finalizer {
        QueueableContext parent;
        JsonFin(QueueableContext parent) { this.parent = parent; }
        public void execute(FinalizerContext ctx) {
            List<String> lines = new List<String>();
            Id jobId = ctx.getAsyncApexJobId();
            String requestId = ctx.getRequestId();
            try {
                lines.add('context ' + mask(JSON.serialize(ctx), jobId, requestId));
            } catch (Exception e) {
                lines.add('context ' + e.getTypeName() + ' ' + mask(e.getMessage(), jobId, requestId));
            }
            try {
                lines.add('queueable ' + mask(JSON.serialize(parent), jobId, requestId));
            } catch (Exception e) {
                lines.add('queueable ' + e.getTypeName() + ' ' + mask(e.getMessage(), jobId, requestId));
            }
            try {
                lines.add('box ' + mask(JSON.serialize(new Box(ctx)), jobId, requestId));
            } catch (Exception e) {
                lines.add('box ' + e.getTypeName() + ' ' + mask(e.getMessage(), jobId, requestId));
            }
            try {
                Object back = JSON.deserialize('{}', FinalizerContext.class);
                lines.add('read ' + (back != null));
            } catch (Exception e) {
                lines.add('read ' + e.getTypeName() + ' ' + e.getMessage());
            }
            note('1 json', lines);
        }
    }

    static void asJson(Boolean fails) {
        Test.startTest();
        System.enqueueJob(new JsonParent(fails));
        try {
            Test.stopTest();
        } catch (Exception e) {
            note('2 stopTest', new List<String>{ e.getTypeName() });
        }
        System.assertEquals('', report());
    }

    @IsTest static void jsonAfterSuccess() { asJson(false); }
    @IsTest static void jsonAfterAnException() { asJson(true); }
}
