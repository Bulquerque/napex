// A describe result's properties: a name it lacks, an assignment and a wrong type.
public class Sb_DpUnknown {
    public static void run(Schema.DescribeFieldResult d) {
        Object x = d.nope;
    }
}
// next class
public class Sb_DpWithPrefix {
    public static void run(Schema.DescribeFieldResult d) {
        Object x = d.isCustom;
    }
}
// next class
public class Sb_DpAssignField {
    public static void run(Schema.DescribeFieldResult d) {
        d.label = 'x';
    }
}
// next class
public class Sb_DpAssignObject {
    public static void run(Schema.DescribeSObjectResult d) {
        d.label = 'x';
    }
}
// next class
public class Sb_DpAssignSet {
    public static void run(Schema.FieldSet d) {
        d.label = 'x';
    }
}
// next class
public class Sb_DpUnknownObject {
    public static void run(Schema.DescribeSObjectResult d) {
        Object x = d.nope;
    }
}
// next class
public class Sb_DpUnknownSet {
    public static void run(Schema.FieldSet d) {
        Object x = d.nope;
    }
}
// next class
public class Sb_DpWrongType {
    public static void run(Schema.DescribeFieldResult d) {
        Integer x = d.label;
    }
}
// next class
public class Sb_DpTyped {
    public static void run(Schema.DescribeFieldResult d) {
        List<Schema.PicklistEntry> x = d.picklistValues;
    }
}
// next class
public class Sb_DpEveryField {
    public static void run(Schema.DescribeFieldResult d) {
        Boolean p0 = d.aggregatable;
        Boolean p1 = d.aiPredictionField;
        Integer p2 = d.byteLength;
        String p3 = d.calculatedFormula;
        Schema.SObjectField p4 = d.controller;
        Boolean p5 = d.dataTranslationEnabled;
        Boolean p6 = d.dependentPicklist;
        Integer p7 = d.digits;
        Boolean p8 = d.displayLocationInDecimal;
        Schema.FilteredLookupInfo p9 = d.filteredLookupInfo;
        Boolean p10 = d.formulaTreatNullNumberAsZero;
        Boolean p11 = d.highScaleNumber;
        Boolean p12 = d.htmlFormatted;
        String p13 = d.mask;
        String p14 = d.maskType;
        Boolean p15 = d.namePointing;
        Boolean p16 = d.queryByDistance;
        String p17 = d.referenceTargetField;
        Boolean p18 = d.restrictedDelete;
        Boolean p19 = d.searchPrefilterable;
        Schema.SObjectType p20 = d.sobjectType;
        Boolean p21 = d.writeRequiresMasterRead;
    }
}
// next class
public class Sb_DpEveryObject {
    public static void run(Schema.DescribeSObjectResult d) {
        String p0 = d.associateEntityType;
        String p1 = d.associateParentEntity;
        Boolean p2 = d.dataTranslationEnabled;
        String p3 = d.defaultImplementation;
        Boolean p4 = d.hasSubtypes;
        String p5 = d.implementedBy;
        String p6 = d.implementsInterfaces;
        Boolean p7 = d.isInterface;
        Boolean p8 = d.isSubtype;
        Boolean p9 = d.mruEnabled;
        Schema.SObjectDescribeOptions p10 = d.sobjectDescribeOption;
    }
}
// next class
public class Sb_DpEveryChild {
    public static void run(Schema.ChildRelationship d) {
        List<String> p0 = d.junctionIdListNames;
        List<Schema.SObjectType> p1 = d.junctionReferenceTo;
    }
}
// next class
public class Sb_DpUnknownRecordType {
    public static void run(Schema.RecordTypeInfo d) {
        Object x = d.nope;
    }
}
// next class
public class Sb_DpUnknownEntry {
    public static void run(Schema.PicklistEntry d) {
        Object x = d.nope;
    }
}
// next class
public class Sb_DpUnknownChild {
    public static void run(Schema.ChildRelationship d) {
        Object x = d.nope;
    }
}
// next class
public class Sb_DpUnknownMember {
    public static void run(Schema.FieldSetMember d) {
        Object x = d.nope;
    }
}
