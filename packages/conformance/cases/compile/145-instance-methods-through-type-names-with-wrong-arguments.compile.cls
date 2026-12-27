// An instance method called through a type's name with arguments none of its forms takes.
public class Sb_WaLengthOne {
    void run() {
        String.length(1);
    }
}
// next class
public class Sb_WaLeftNone {
    void run() {
        String.left();
    }
}
// next class
public class Sb_WaLeftText {
    void run() {
        String.left('a');
    }
}
// next class
public class Sb_WaLeftThree {
    void run() {
        String.left(1, 2, 3);
    }
}
// next class
public class Sb_WaYearOne {
    void run() {
        Date.year(1);
    }
}
// next class
public class Sb_WaAddDaysText {
    void run() {
        Date.addDays('a');
    }
}
// next class
public class Sb_WaListSizeOne {
    void run() {
        List.size(1);
    }
}
// next class
public class Sb_WaListGetText {
    void run() {
        List.get('a');
    }
}
// next class
public class Sb_WaSetBodyInteger {
    void run() {
        HttpRequest.setBody(1);
    }
}
// next class
public class Sb_WaBodyOne {
    void run() {
        HttpRequest.getBody(1);
    }
}
// next class
public class Sb_WaPutNone {
    void run() {
        Map.put();
    }
}
// next class
public class Sb_WaUnknown {
    void run() {
        String.noSuchMethod();
    }
}
