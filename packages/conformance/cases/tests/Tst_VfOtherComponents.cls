@IsTest
private class Tst_VfOtherComponents {
    static void show(List<Object> values) {
        System.assertEquals('', String.join(values, '; ') + '.');
    }

    @IsTest
    static void pageBlockUnset() {
        Component.Apex.PageBlock block = new Component.Apex.PageBlock();
        show(new List<Object>{ block.title, block.mode, block.helpTitle, block.tabStyle, block.id, block.rendered, block.childComponents.size() });
    }

    @IsTest
    static void pageBlockSet() {
        Component.Apex.PageBlock block = new Component.Apex.PageBlock(title = 'T', mode = 'edit', helpTitle = 'h', tabStyle = 'Account', id = 'pb', rendered = false);
        block.expressions.title = '{!t}';
        block.childComponents.add(new Component.Apex.OutputPanel());
        show(new List<Object>{ block.title, block.mode, block.helpTitle, block.tabStyle, block.id, block.rendered, block.childComponents.size(), block.expressions.title, block.expressions.mode });
    }

    @IsTest
    static void pageBlockTypes() {
        Object block = new Component.apex.pageblock();
        ApexPages.Component base = (ApexPages.Component) block;
        show(new List<Object>{ block instanceof Component.Apex.PageBlock, block instanceof Component.apex.pageblock, block instanceof ApexPages.Component, block instanceof Component.Apex.OutputPanel, base.childComponents.size() });
    }

    @IsTest
    static void customWithoutNamespaceUnset() {
        Component.Sb_Field field = new Component.Sb_Field();
        show(new List<Object>{ field.field, field.record, field.appearRequired, field.label, field.id, field.rendered, field.childComponents.size(), field.expressions.record });
    }

    @IsTest
    static void customWithObjectAttribute() {
        Object text = new Component.Sb_Holder(title = 'a', values = 'Account');
        Component.Sb_Holder holder = new Component.Sb_Holder(values = new Map<String, Object>{ 'Account' => null });
        ApexPages.Component base = (ApexPages.Component) text;
        show(new List<Object>{ ((Component.Sb_Holder) text).values, ((Component.Sb_Holder) text).title, holder.title, holder.values, base.childComponents.size() });
    }

    @IsTest
    static void customTypes() {
        Object bare = new Component.Sb_Holder();
        Object qualified = new Component.c.Sb_Holder();
        show(new List<Object>{ bare instanceof Component.Sb_Holder, bare instanceof Component.c.Sb_Holder, qualified instanceof Component.Sb_Holder, bare instanceof ApexPages.Component, bare instanceof Component.Sb_Field });
    }

    @IsTest
    static void interviewUnset() {
        Component.Flow.Interview interview = new Component.Flow.Interview();
        Object held = interview;
        show(new List<Object>{ interview.name, interview.id, interview.rendered, interview.childComponents.size(), held instanceof ApexPages.Component, held instanceof Component.Flow.Interview });
    }

    @IsTest
    static void interviewNamed() {
        Component.Flow.Interview interview = new Component.Flow.Interview();
        interview.name = 'Sb_Bare_Formula';
        List<Object> out = new List<Object>{ interview.name };
        interview.name = 'Sb_NoSuchFlow';
        out.add(interview.name);
        out.add(new Component.Flow.Interview(name = 'Sb_NoSuchFlow', id = 'i1', rendered = false).name);
        show(out);
    }

    static String refusalOf(String name, Boolean inConstructor) {
        try {
            if (inConstructor) {
                return 'kept ' + new Component.Flow.Interview(name = name).name;
            }
            Component.Flow.Interview interview = new Component.Flow.Interview();
            interview.name = name;
            return 'kept ' + interview.name;
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    @IsTest
    static void interviewRefusedNames() {
        show(new List<Object>{ refusalOf(null, false), refusalOf('', false), refusalOf(' ', false), refusalOf(null, true), refusalOf('', true) });
    }

    @IsTest
    static void interviewNullNameUncaught() {
        Component.Flow.Interview interview = new Component.Flow.Interview();
        interview.name = null;
    }

    @IsTest
    static void interviewCast() {
        Object held = new Component.Flow.Interview();
        ApexPages.Component base = (ApexPages.Component) held;
        base.childComponents.add(new Component.Apex.PageBlock());
        show(new List<Object>{ base.childComponents.size(), base instanceof Component.Flow.Interview });
    }
}
