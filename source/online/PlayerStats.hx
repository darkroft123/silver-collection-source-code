package online;

using StringTools;

/**
 * Persistent versus record (wins / win streak) stored per user on the
 * shared GameJolt data store, inspired by the FNF Roblox multiplayer lobbies.
 *
 * Key format: DarksCollection_Stats_<lowercase username>
 * Value format: "<wins>:<streak>" (url-encoded in transit)
 *
 * Each client only ever writes its OWN key at the end of a song, so two
 * matches finishing at the same time can never clobber each other.
 */
class PlayerStats
{
    public static inline var PREFIX:String = "DarksCollection_Stats_";

    public var wins:Int = 0;
    public var streak:Int = 0;

    public function new() {}

    public static function keyFor(user:String):String
    {
        return PREFIX + user.toLowerCase();
    }

    public static function parse(raw:String):PlayerStats
    {
        var s:PlayerStats = new PlayerStats();
        if (raw == null || raw == "") return s;

        var parts = raw.split(":");
        if (parts.length >= 2)
        {
            var w = Std.parseInt(parts[0]);
            var st = Std.parseInt(parts[1]);
            if (w != null && w >= 0) s.wins = w;
            if (st != null && st >= 0) s.streak = st;
        }
        return s;
    }

    public function encode():String
    {
        return wins + ":" + streak;
    }

    public static function fetch(user:String, cb:PlayerStats->Void):Void
    {
        if (user == null || user == "")
        {
            cb(null);
            return;
        }

        Multiplayer.fetchData(keyFor(user), function(map:Map<String,String>)
        {
            if (map != null && map.get('success') == 'true' && map.exists('data'))
                cb(parse(StringTools.urlDecode(map.get('data'))));
            else
                cb(null);
        });
    }

    public static function save(user:String, stats:PlayerStats):Void
    {
        if (user == null || user == "" || stats == null) return;
        Multiplayer.setData(keyFor(user), StringTools.urlEncode(stats.encode()), null);
    }

    /**
     * Called by BOTH players when a multiplayer song ends.
     * Win: wins+1, streak+1. Loss: streak resets. Tie: nothing changes.
     */
    public static function applyMatchResult(user:String, won:Bool, tie:Bool):Void
    {
        if (user == null || user == "" || tie) return;

        fetch(user, function(stats:PlayerStats)
        {
            if (stats == null) stats = new PlayerStats();

            if (won)
            {
                stats.wins++;
                stats.streak++;
            }
            else
            {
                stats.streak = 0;
            }

            save(user, stats);
            trace("PlayerStats updated for " + user + ": wins=" + stats.wins + " streak=" + stats.streak);
        });
    }
}
