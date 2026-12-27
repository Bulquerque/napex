// A returned value of the wrong type in a getter, and returns in a trigger.
public class Sb_Rg_00 {
    public String p {
        get { return 1; }
    }
}
// next class
public class Sb_Rg_01 {
    public String p {
        get { return; }
    }
}
// next class
public class Sb_Rg_02 {
    public static Integer p {
        get { return 'a'; }
        set;
    }
}
// next class
public class Sb_Rg_03 {
    public Account p {
        get { return [SELECT Id FROM Contact LIMIT 1]; }
    }
}
// next class
trigger Sb_Rg_04 on Account (before insert) {
    return 1;
}
// next class
trigger Sb_Rg_05 on Account (before insert) {
    return;
}
