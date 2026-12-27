// Location.getDistance has a static and an instance form.
public class Sb_BtStatic {
    void run() {
        Location here = Location.newInstance(1, 1);
        Double d = Location.getDistance(here, here, 'km');
    }
}
// next class
public class Sb_BtInstanceThroughName {
    void run() {
        Location here = Location.newInstance(1, 1);
        Location.getDistance(here, 'km');
    }
}
// next class
public class Sb_BtInstanceThroughQualified {
    void run() {
        Location here = Location.newInstance(1, 1);
        System.Location.getDistance(here, 'km');
    }
}
// next class
public class Sb_BtStaticThroughValue {
    void run() {
        Location here = Location.newInstance(1, 1);
        here.getDistance(here, here, 'km');
    }
}
// next class
public class Sb_BtNoArguments {
    void run() {
        Location here = Location.newInstance(1, 1);
        Location.getDistance();
    }
}
// next class
public class Sb_BtOneArgument {
    void run() {
        Location here = Location.newInstance(1, 1);
        Location.getDistance(here);
    }
}
// next class
public class Sb_BtFourArguments {
    void run() {
        Location here = Location.newInstance(1, 1);
        Location.getDistance(here, here, 'km', 1);
    }
}
// next class
public class Sb_BtTwoWrongTypes {
    void run() {
        Location here = Location.newInstance(1, 1);
        Location.getDistance('a', 'b');
    }
}
// next class
public class Sb_BtThreeWrongTypes {
    void run() {
        Location here = Location.newInstance(1, 1);
        Location.getDistance(1, 2, 3);
    }
}
