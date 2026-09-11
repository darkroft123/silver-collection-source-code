package utilities;

import Sys;
import haxe.crypto.Sha256;
import StringTools;

typedef UserEntry = {
    var id:String;
    var name:String;
    var roles:Array<String>;
    var color:Int;
}

typedef BlacklistEntry = {
    var id:String;
    var reason:String;
}

typedef DeviceBanEntry = {
    var device:String;
    var reason:String;
}

class DevList
{
    public static var users:Array<UserEntry> = [
        { id: "707402000534339675", name: "Darkroft", roles: ["Owner"], color: 0x4CE494 },
        { id: "564217314669494301", name: "Spikemaster", roles: ["Co-Owner","Charter"], color: 0xBB123B },
        { id: "723600426343071766", name: "PolloneroXD", roles: ["Modcharter","Charter","Coder"], color: 0x095499 },
        { id: "1295100847981723649", name: "Fre_caleb", roles: ["Artist"], color: 0xFF5B09 },
        { id: "1255109896983023718", name: "EldelosChurros", roles: ["Charter"], color: 0x4B4BAD },
        { id: "810470493420519454", name: "ImNotpx", roles: ["Charter"], color: 0x15FECF },
        { id: "1237895164194721793", name: "EsoRandin", roles: ["Artist","Modcharter"], color: 0x614CE4 },
        { id: "662669267673808898", name: "Franklolx", roles: ["Modcharter"], color: 0xFF0000 },
        { id: "471480942309933057", name: "LuigiKirbo", roles: ["Modcharter","Charter","Coder"], color: 0xB04BAC },
        { id: "1108785189020237954", name: "UnleashedMania", roles: ["Shaders Maker"], color: 0x00FFFF },
        { id: "1148333386138652814", name: "Esmeralda_ravioli1", roles: ["Tester"], color: 0xFF9BC3 },

        { id: "303067540496580610", name: "Llermu", roles: ["Tester"], color: 0xFF69B4 },
        { id: "815402788909482005", name: "Dizzy", roles: ["Charter"], color: 0xFFD1F7 },

        { id: "681735835439071292", name: "HadesHZ2", roles: ["Streamer","Charter"], color: 0x00FF00 },
        { id: "1322090814544809994", name: "RedPanda", roles: ["Streamer"], color: 0xFF3A1E },

        { id: "883171589540184126", name: "BloxyForever", roles: ["Charter"], color: 0xFF0000 },
        { id: "736090599425572864", name: "NubK1DD", roles: ["Tester","Charter"], color: 0x0A00E4 },
        { id: "768225743669952520", name: "Prod.krypt", roles: ["Modcharter"], color: 0x800080 },
        { id: "900935628584267786", name: "Sans Latinoamericano", roles: ["Modcharter"], color: 0xFF0808 },
        { id: "567781479267172377", name: "TROLOX", roles: ["Leaker"], color: 0x8A2BE2 },

        { id: "762497464648466482", name: "El Dorado Gamer", roles: ["PapuPro"], color: 0xFFD700 },
        { id: "1356453507397582962", name: "ksherif9", roles: ["Tester"], color: 0xFFA500 },
        { id: "464580325503401984", name: "Fenomeno", roles: ["Tester"], color: 0xFFFFFFFF },

        { id: "1143823396690473030", name: "KBMaster", roles: ["Tester"], color: 0x98FFCC },
        { id: "1130801390629965976", name: "ReiAyanamieva", roles: ["Charter","Modcharter"], color: 0x35E4E5 },
        { id: "1043838386303160380", name: "kamish_05", roles: ["Charter"], color: 0xDC143C },
        { id: "1142215899156316240", name: "eyzellc05", roles: ["Tester"], color: 0xFFF000 },
        { id: "1186743597442281566", name: "Leftis", roles: ["Charter","Modcharter"], color: 0x03B7FF },

        { id: "937885726249463928", name: "The_FabriZ", roles: ["Artist"], color: 0xEBEFFF },
        { id: "669589908146356244", name: "Francis24", roles: ["Tester"], color: 0x1111D1 },
        { id: "709788934284116008", name: "lesangop13", roles: ["Charter","Modcharter"], color: 0x9808FF },
        { id: "635186005498003456", name: "0ofyDoofy", roles: ["Charter"], color: 0xFF1BDC },
        { id: "1255169843288739943", name: "Eberzin", roles: ["Charter"], color: 0x5B209A },
        { id: "1408147009159958570", name: "MarioPG", roles: ["Charter","Modcharter"], color: 0x8B0000 },
        { id: "410536336643325953", name: "Sogetto", roles: ["Artist"], color: 0xEBEFFF }
    ];

    public static var blacklist:Array<BlacklistEntry> = [
        
    ];

    public static var deviceBlacklist:Array<DeviceBanEntry> = [
       
    ];

    static var userMap:Map<String, UserEntry> = new Map();
    static var blacklistMap:Map<String, String> = new Map();
    static var deviceMap:Map<String, String> = new Map();

    static var initialized:Bool = false;

    static function init():Void
    {
        if (initialized) return;

        for (u in users)
            userMap.set(u.id, u);

        for (b in blacklist)
            blacklistMap.set(b.id, b.reason);

        for (d in deviceBlacklist)
            deviceMap.set(d.device, d.reason);

        initialized = true;
    }

    public static function getDeviceID():String
    {
        var os = Sys.systemName();
        var user = Sys.environment().get("USERNAME");
        var pc = Sys.environment().get("COMPUTERNAME");

        if (user == null) user = "unknown";
        if (pc == null) pc = "unknown";

        return Sha256.encode(os + "|" + user + "|" + pc);
    }

    public static function getByID(id:String):UserEntry
    {
        init();
        return userMap.get(id);
    }

    public static function hasRole(id:String, role:String):Bool
    {
        init();

        var u = getByID(id);
        if (u == null) return false;

        for (r in u.roles)
            if (r == role)
                return true;

        return false;
    }

    public static function isBlacklisted(id:String):Bool
    {
        init();
        return blacklistMap.exists(id);
    }

    public static function getBlacklistReason(id:String):String
    {
        init();
        return blacklistMap.get(id);
    }

    public static function isDeviceBanned():Bool
    {
        init();
        return deviceMap.exists(getDeviceID());
    }

    public static function getDeviceReason():String
    {
        init();
        return deviceMap.get(getDeviceID());
    }

    public static function isBlocked(id:String):Bool
    {
        return isBlacklisted(id) || isDeviceBanned();
    }

    public static function getBlockReason(id:String):String
    {
        var r = getBlacklistReason(id);
        if (r != null) return r;

        return getDeviceReason();
    }
    public static function getByName(name:String):UserEntry {
        init();
        
        if (name == null) return null;
        var searchName = name.toLowerCase();

        for (u in users) {
            if (u.name.toLowerCase() == searchName)
                return u;
        }

        return null;
    }

    public static function isCurrentUserDev(?checkUser:String):Bool
    {
        init();
        
        var userToTest = checkUser != null ? checkUser : utilities.Options.currentUser;

        if (userToTest != null && userToTest != "" && getByName(userToTest) != null)
            return true;
            
        #if DISCORD_ALLOWED
        if (utilities.DiscordClient.userID != null && utilities.DiscordClient.userID != "" && getByID(utilities.DiscordClient.userID) != null)
            return true;
        #end
        
        return false;
    }

    public static function isDevVersion():Bool
    {
        init();

        var appVer:String = lime.app.Application.current.meta.get('version');
        if (appVer != null && appVer.toLowerCase().indexOf("dev") != -1)
            return true;

        if (states.TitleState.version != null && states.TitleState.version.toLowerCase().indexOf("dev") != -1)
            return true;

        if (states.MainMenuState.devBuild)
            return true;

        return false;
    }
}