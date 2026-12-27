// A native result where a narrower type is declared: the void List.add, and those the org takes.
public class Sb_Nr_063 {
    public void run(Contact c) {
        Object o = new List<Account>{ new Account().clone() };
    }
}
// next class
public class Sb_Nr_064 {
    public void run(Contact c) {
        Account v = new Account().clone();
    }
}
// next class
public class Sb_Nr_065 {
    public Account run(Contact c) {
        return new Account().clone();
    }
}
// next class
public class Sb_Nr_081 {
    public void run(Contact c) {
        Object o = new List<Account>{ new List<String>().add('a') };
    }
}
// next class
public class Sb_Nr_082 {
    public void run(Contact c) {
        Account v = new List<String>().add('a');
    }
}
// next class
public class Sb_Nr_083 {
    public Account run(Contact c) {
        return new List<String>().add('a');
    }
}
// next class
public class Sb_Nr_084 {
    public void run(Contact c) {
        Object o = new List<String>{ new List<String>().add('a') };
    }
}
// next class
public class Sb_Nr_085 {
    public void run(Contact c) {
        String v = new List<String>().add('a');
    }
}
// next class
public class Sb_Nr_086 {
    public String run(Contact c) {
        return new List<String>().add('a');
    }
}
// next class
public class Sb_Nr_087 {
    public void run(Contact c) {
        Object o = new List<Integer>{ new List<String>().add('a') };
    }
}
// next class
public class Sb_Nr_088 {
    public void run(Contact c) {
        Integer v = new List<String>().add('a');
    }
}
// next class
public class Sb_Nr_089 {
    public Integer run(Contact c) {
        return new List<String>().add('a');
    }
}
// next class
public class Sb_Nr_090 {
    public void run(Contact c) {
        List<Account> v = Trigger.new;
    }
}
// next class
public class Sb_Nr_091 {
    public List<Account> run(Contact c) {
        return Trigger.new;
    }
}
// next class
public class Sb_Nr_092 {
    public void run(Contact c) {
        Object o = new List<List<Account>>{ Trigger.new };
    }
}
// next class
public class Sb_Nr_093 {
    public void run(Contact c) {
        List<SObject> v = Trigger.new;
    }
}
// next class
public class Sb_Nr_094 {
    public List<SObject> run(Contact c) {
        return Trigger.new;
    }
}
// next class
public class Sb_Nr_095 {
    public void run(Contact c) {
        Object o = new List<List<SObject>>{ Trigger.new };
    }
}
// next class
public class Sb_Nr_105 {
    public void run(Contact c) {
        Map<Id,SObject> v = Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_106 {
    public Map<Id,SObject> run(Contact c) {
        return Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_107 {
    public void run(Contact c) {
        Object o = new List<Map<Id,SObject>>{ Trigger.oldMap };
    }
}
