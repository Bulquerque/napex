// Which problem, on which line, the org reports with several wrong first values.
public class Sb_Fw_000 {
    public void run() {
        Object x = new List<String>{
            'a',
            1,
            true
        };
    }
}
// next class
public class Sb_Fw_001 {
    public void run() {
        Object x = new List<String>{
            true,
            1
        };
    }
}
// next class
public class Sb_Fw_002 {
    public void run() {
        Object x = new Set<String>{
            'a',
            1,
            true
        };
    }
}
// next class
public class Sb_Fw_003 {
    public void run() {
        Object x = new Set<String>{
            true,
            1
        };
    }
}
// next class
public class Sb_Fw_004 {
    public void run() {
        Object x = new List<String>{
            'a',
            'b',
            1
        };
    }
}
// next class
public class Sb_Fw_005 {
    public void run() {
        Object x = new Map<String, String>{
            'a' => 'b',
            'c' => 1,
            'd' => true
        };
    }
}
// next class
public class Sb_Fw_006 {
    public void run() {
        Object x = new Map<String, String>{
            1 => 2
        };
    }
}
// next class
public class Sb_Fw_007 {
    public void run() {
        Object x = new Map<String, String>{
            1
            =>
            true
        };
    }
}
// next class
public class Sb_Fw_008 {
    public void run() {
        Object x = new Map<String, String>{
            'a' => 1,
            true => 'b'
        };
    }
}
// next class
public class Sb_Fw_009 {
    public void run() {
        Object x = new Map<String, String>{
            1 => 'a',
            'b' => true
        };
    }
}
// next class
public class Sb_Fw_010 {
    public void run() {
        Object x = new List<String>{
            missing
        };
    }
}
// next class
public class Sb_Fw_011 {
    public void run() {
        Object x = new List<String>{
            1,
            missing
        };
    }
}
// next class
public class Sb_Fw_012 {
    public void run() {
        Object x = new List<String>{
            missing,
            1
        };
    }
}
// next class
public class Sb_Fw_013 {
    public void run() {
        Object x = new List<String>{
            1 + missing
        };
    }
}
// next class
public class Sb_Fw_014 {
    public void run() {
        Object x = new List<Integer>{
            'a'.nothing()
        };
    }
}
// next class
public class Sb_Fw_015 {
    public void run() {
        Object x = new List<String>{
            new List<Integer>{ 'b' }
        };
    }
}
// next class
public class Sb_Fw_016 {
    public void run() {
        Object x = new List<Integer>{
            new List<Integer>{ 'b' }
        };
    }
}
// next class
public class Sb_Fw_017 {
    public void run() {
        Object x = new Set<String>{
            1,
            missing
        };
    }
}
// next class
public class Sb_Fw_018 {
    public void run() {
        Object x = new Map<String, String>{
            'a' => 1,
            'b' => missing
        };
    }
}
// next class
public class Sb_Fw_019 {
    public void run() {
        Object x = new Map<String, String>{
            1 => missing
        };
    }
}
// next class
public class Sb_Fw_020 {
    public void run() {
        Object x = new Map<String, String>{
            missing => 1
        };
    }
}
// next class
public class Sb_Fw_021 {
    public void run() {
        Object x = new Map<String, String>{
            1 => 'a',
            missing => 'b'
        };
    }
}
// next class
public class Sb_Fw_022 {
    public void run() {
        Object x = new List<Nope>{
            1
        };
    }
}
// next class
public class Sb_Fw_023 {
    public void run() {
        Object x = new List<String>{
            new Nope()
        };
    }
}
// next class
public class Sb_Fw_024 {
    public void run() {
        List<Integer> x = new List<String>{ 1 };
    }
}
// next class
public class Sb_Fw_025 {
    public void run() {
        Integer x = new List<String>{ 1 };
    }
}
// next class
public class Sb_Fw_026 {
    public void run() {
        Object x = new List<String>{ 1 };
        missing = 1;
    }
}
// next class
public class Sb_Fw_027 {
    public void run() {
        missing = 1;
        Object x = new List<String>{ 1 };
    }
}
// next class
public class Sb_Fw_028 {
    public void run() {
        String s = 1;
        Object x = new List<String>{ 1 };
    }
}
// next class
public class Sb_Fw_029 {
    public void run() {
        Object x = new List<String>{ 1 };
        String s = 1;
    }
}
// next class
public class Sb_Fw_030 {
    public void run() {
        String s = missing;
    }
    public List<String> f = new List<String>{ 1 };
}
// next class
public class Sb_Fw_031 {
    public void run() {
        Object x = new List<String>{ 1 };
    }
    public Integer f = 'a';
}
// next class
public class Sb_Fw_032 {
    public void run() {
        Object x =
            new
            List<String>
            {
                1
            };
    }
}
// next class
public class Sb_Fw_033 {
    public void run() {
        Object x = new Map<String, String>{
            'a'
            =>
            1
        };
    }
}
// next class
public class Sb_Fw_034 {
    public void run() {
        Object x = new Map<String, String>
        {
            'a' => 'b',
            'c' =>
            1
        };
    }
}
// next class
public class Sb_Fw_035 {
    public void run() {
        Object x = new Map<String, String>{
            'a' => 'b',
            1
            => 'b'
        };
    }
}
// next class
public class Sb_Fw_036 {
    public void run() {
        Object x = new String[]
        {
            1
        };
    }
}
// next class
public class Sb_Fw_037 {
    public void run() {
        Object x = new List<List<String>>{
            new List<String>{ 'a' },
            new List<Integer>()
        };
    }
}
// next class
public class Sb_Fw_038 {
    public void run() {
        System.debug(
            new Set<String>{
                'a',
                1
            });
    }
}
