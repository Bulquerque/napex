public class Sb_CopyValues {
    public AccessLevel user = AccessLevel.USER_MODE;
    public AccessLevel system_x = AccessLevel.SYSTEM_MODE;
    public AccessLevel nothing;
    public Database.SaveResult ok;
    public Database.SaveResult failed;
    public Database.SaveResult parsed;
    public Database.SaveResult none;
    public List<Object> held;
    public Map<String, Object> named;
    public List<List<Database.SaveResult>> nested;

    public Sb_CopyValues() {
        ok = Database.insert(new Account(Name = 'Sb_Copy row'), false);
        failed = Database.insert(new Account(), false);
        parsed = (Database.SaveResult) JSON.deserialize('{"success":false,"errors":[{"statusCode":"ALREADY_IN_PROCESS","message":"made up","fields":["Name"]}]}', Database.SaveResult.class);
        held = new List<Object>{ user, system_x, ok, failed, null };
        named = new Map<String, Object>{ 'user' => user, 'ok' => ok, 'failed' => failed, 'none' => null };
        nested = new List<List<Database.SaveResult>>{ new List<Database.SaveResult>{ ok, failed }, new List<Database.SaveResult>() };
    }

    public List<String> show() {
        List<String> lines = new List<String>();
        lines.add('user ' + user);
        lines.add('system ' + system_x);
        lines.add('nothing ' + nothing);
        lines.add('user==USER_MODE ' + (user == AccessLevel.USER_MODE));
        lines.add('user===USER_MODE ' + (user === AccessLevel.USER_MODE));
        lines.add('user.equals(USER_MODE) ' + user.equals(AccessLevel.USER_MODE));
        lines.add('system==SYSTEM_MODE ' + (system_x == AccessLevel.SYSTEM_MODE));
        lines.add('user==system ' + (user == system_x));
        lines.add('held user ' + (held[0] === user) + ' ' + (named.get('user') === user) + ' ' + (held[1] === system_x));
        lines.add('user count ' + Database.countQuery('SELECT COUNT() FROM Account WHERE Name = \'Sb_CopyNone\'', user));
        lines.add('ok ' + ok.isSuccess() + ' ' + (ok.getId() != null) + ' ' + ok.getErrors());
        lines.add('ok string ' + mask(String.valueOf(ok)));
        lines.add('ok json ' + mask(JSON.serialize(ok)));
        lines.add('failed ' + failed.isSuccess() + ' ' + failed.getId() + ' ' + failed.getErrors().size());
        lines.add('failed string ' + failed);
        lines.add('failed json ' + JSON.serialize(failed));
        for (Database.Error e : failed.getErrors()) {
            lines.add('failed error ' + e.getStatusCode() + ' ' + e.getMessage() + ' ' + e.getFields());
        }
        lines.add('parsed ' + parsed.isSuccess() + ' ' + parsed.getId() + ' ' + JSON.serialize(parsed));
        lines.add('none ' + none);
        lines.add('held ' + held.size() + ' ' + (held[2] === ok) + ' ' + (held[3] === failed) + ' ' + held[4]);
        lines.add('named ' + named.size() + ' ' + (named.get('ok') === ok) + ' ' + (named.get('failed') === failed) + ' ' + named.get('none'));
        lines.add('ok==ok ' + (held[2] == ok) + ' failed==failed ' + (named.get('failed') == failed));
        lines.add('nested ' + nested.size() + ' ' + (nested[0][0] === ok) + ' ' + nested[0][1].isSuccess() + ' ' + nested[1].size());
        return lines;
    }

    private String mask(String text) {
        return ok.getId() == null ? text : text.replaceAll('001[A-Za-z0-9]{15}', '<id>');
    }
}
