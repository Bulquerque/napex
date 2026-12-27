// An instance method of a value type, a collection, SObject or an exception called through the type's name.
public class Sb_ItStringLength {
    void run() {
        String.length();
    }
}
// next class
public class Sb_ItStringLengthCased {
    void run() {
        sTRING.LENGTH();
    }
}
// next class
public class Sb_ItStringQualified {
    void run() {
        System.String.length();
    }
}
// next class
public class Sb_ItDateYear {
    void run() {
        Date.year();
    }
}
// next class
public class Sb_ItStringLeft {
    void run() {
        String.left(2);
    }
}
// next class
public class Sb_ItStringLeftNull {
    void run() {
        String.left(null);
    }
}
// next class
public class Sb_ItStringSubstring {
    void run() {
        String.substring(1, 2);
    }
}
// next class
public class Sb_ItStringSplit {
    void run() {
        String.split(',');
    }
}
// next class
public class Sb_ItDatetimeTime {
    void run() {
        Datetime.getTime();
    }
}
// next class
public class Sb_ItDatetimeAddDays {
    void run() {
        Datetime.addDays(1);
    }
}
// next class
public class Sb_ItTimeHour {
    void run() {
        Time.hour();
    }
}
// next class
public class Sb_ItDecimalScale {
    void run() {
        Decimal.scale();
    }
}
// next class
public class Sb_ItDecimalSetScale {
    void run() {
        Decimal.setScale(2);
    }
}
// next class
public class Sb_ItIntegerFormat {
    void run() {
        Integer.format();
    }
}
// next class
public class Sb_ItLongIntValue {
    void run() {
        Long.intValue();
    }
}
// next class
public class Sb_ItDoubleRound {
    void run() {
        Double.round();
    }
}
// next class
public class Sb_ItBooleanToString {
    void run() {
        Boolean.toString();
    }
}
// next class
public class Sb_ItBlobSize {
    void run() {
        Blob.size();
    }
}
// next class
public class Sb_ItListSize {
    void run() {
        List.size();
    }
}
// next class
public class Sb_ItListGet {
    void run() {
        List.get(0);
    }
}
// next class
public class Sb_ItListAdd {
    void run() {
        List.add(1);
    }
}
// next class
public class Sb_ItSetContains {
    void run() {
        Set.contains(1);
    }
}
// next class
public class Sb_ItMapKeySet {
    void run() {
        Map.keySet();
    }
}
// next class
public class Sb_ItMapGet {
    void run() {
        Map.get('a');
    }
}
// next class
public class Sb_ItSObjectGet {
    void run() {
        SObject.get('Name');
    }
}
// next class
public class Sb_ItSObjectType {
    void run() {
        SObject.getSObjectType();
    }
}
// next class
public class Sb_ItSObjectClone {
    void run() {
        SObject.clone();
    }
}
// next class
public class Sb_ItExceptionMessage {
    void run() {
        Exception.getMessage();
    }
}
// next class
public class Sb_ItDmlExceptionNum {
    void run() {
        DmlException.getNumDml();
    }
}
// next class
public class Sb_ItStringToString {
    void run() {
        String.toString();
    }
}
// next class
public class Sb_ItStringEquals {
    void run() {
        String.equals('a');
    }
}
// next class
public class Sb_ItDateHashCode {
    void run() {
        Date.hashCode();
    }
}
// next class
public class Sb_ItStringAddError {
    void run() {
        String.addError('a');
    }
}
// next class
public class Sb_ItDmlExceptionMessage {
    void run() {
        DmlException.getMessage();
    }
}
// next class
public class Sb_ItQueryExceptionMessage {
    void run() {
        QueryException.getMessage();
    }
}
// next class
public class Sb_ItQualifiedDml {
    void run() {
        System.DmlException.getNumDml();
    }
}
// next class
public class Sb_ItNullPointerType {
    void run() {
        NullPointerException.getTypeName();
    }
}
// next class
public class Sb_ItQualifiedBase {
    void run() {
        System.Exception.getMessage();
    }
}
// next class
public class Sb_ItIdType {
    void run() {
        Id.getSObjectType();
    }
}
// next class
public class Sb_ItIdTo15 {
    void run() {
        Id.to15();
    }
}
// next class
public class Sb_ItListIsEmpty {
    void run() {
        List.isEmpty();
    }
}
// next class
public class Sb_ItListClone {
    void run() {
        List.clone();
    }
}
// next class
public class Sb_ItListIterator {
    void run() {
        List.iterator();
    }
}
// next class
public class Sb_ItListAddAll {
    void run() {
        List.addAll(new List<Integer>());
    }
}
// next class
public class Sb_ItListSort {
    void run() {
        List.sort();
    }
}
// next class
public class Sb_ItSetSize {
    void run() {
        Set.size();
    }
}
// next class
public class Sb_ItSetClone {
    void run() {
        Set.clone();
    }
}
// next class
public class Sb_ItSetAddAll {
    void run() {
        Set.addAll(new List<Integer>());
    }
}
// next class
public class Sb_ItMapValues {
    void run() {
        Map.values();
    }
}
// next class
public class Sb_ItMapClone {
    void run() {
        Map.clone();
    }
}
// next class
public class Sb_ItMapPut {
    void run() {
        Map.put('a', 1);
    }
}
// next class
public class Sb_ItStringIndexOfNull {
    void run() {
        String.indexOf(null);
    }
}
// next class
public class Sb_ItStringSubstringOne {
    void run() {
        String.substring(1);
    }
}
// next class
public class Sb_ItDecimalSetScaleMode {
    void run() {
        Decimal.setScale(2, RoundingMode.UP);
    }
}
// next class
public class Sb_ItUuidToString {
    void run() {
        UUID.toString();
    }
}
