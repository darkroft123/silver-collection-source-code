package utilities;

import hxgamejolt.GameJolt;
import haxe.Json;
import haxe.Http;
import haxe.crypto.Md5;
import sys.thread.Thread;

class GameJoltUtil
{
    public static var loggedIn:Bool = false;

    public static final scoreboards:Map<String, Int> = [
        "above and beyond|16k" => 1099017,
        "above and beyond|8k" => 1099018,
        "above and beyond|8k god" => 1099019,
        "ak and wr fd|double god" => 1099020,
        "ak and wr fd|god" => 1099021,
        "alarmiing|corrupted" => 1099022,
        "alter ego ps|4k" => 1099023,
        "alter ego vip|voiid" => 1099024,
        "andromeda devourer|9k" => 1099025,
        "andromeda devourer|9k god" => 1099026,
        "andromeda devourer|canon" => 1099027,
        "andromeda devourer|god" => 1099029,
        "andromeda devourer|infinite" => 1099030,
        "andromeda devourer|infinite 10k" => 1099032,
        "aniihilation|corrupted" => 1099033,
        "ayuda no puedo parar de escuchar esta parte|10k" => 1099043,
        "ayuda no puedo parar de escuchar esta parte|11k" => 1099044,
        "ayuda no puedo parar de escuchar esta parte|12k" => 1099045,
        "ayuda no puedo parar de escuchar esta parte|13k" => 1099046,
        "ayuda no puedo parar de escuchar esta parte|14k" => 1099047,
        "ayuda no puedo parar de escuchar esta parte|15k" => 1099048,
        "ayuda no puedo parar de escuchar esta parte|16k" => 1099049,
        "ayuda no puedo parar de escuchar esta parte|17k" => 1099050,
        "ayuda no puedo parar de escuchar esta parte|18k" => 1099051,
        "ayuda no puedo parar de escuchar esta parte|19k" => 1099052,
        "ayuda no puedo parar de escuchar esta parte|1k" => 1099034,
        "ayuda no puedo parar de escuchar esta parte|20k" => 1099053,
        "ayuda no puedo parar de escuchar esta parte|21k" => 1099054,
        "ayuda no puedo parar de escuchar esta parte|2k" => 1099035,
        "ayuda no puedo parar de escuchar esta parte|3k" => 1099036,
        "ayuda no puedo parar de escuchar esta parte|4k" => 1099037,
        "ayuda no puedo parar de escuchar esta parte|5k" => 1099038,
        "ayuda no puedo parar de escuchar esta parte|6k" => 1099039,
        "ayuda no puedo parar de escuchar esta parte|7k" => 1099040,
        "ayuda no puedo parar de escuchar esta parte|8k" => 1099041,
        "ayuda no puedo parar de escuchar esta parte|9k" => 1099042,
        "banger|paper" => 1099055,
        "boxing match|b-side" => 1099056,
        "bruiiser|hard" => 1099057,
        "brutaliity|corrupted" => 1099058,
        "burnout vip|voiid" => 1099059,
        "calamiity|corrupted" => 1099060,
        "champion's match|standard" => 1099061,
        "cheater suffering|canon" => 1099062,
        "cleverness|sported out" => 1099063,
        "clouds|paper" => 1099064,
        "colsfoot catastrophe|12k" => 1099065,
        "colsfoot catastrophe|13k" => 1099066,
        "colsfoot catastrophe|7k" => 1099067,
        "colsfoot catastrophe|canon" => 1099068,
        "conundrum|canon" => 1099069,
        "d3fect|corrupted" => 1099070,
        "d3fect|hard" => 1099071,
        "dance party|hard" => 1099072,
        "defamation of reality|9k" => 1099073,
        "diilc|corrupted" => 1099074,
        "divine paradox|double god 9k" => 1099075,
        "divine paradox|god 9k" => 1099076,
        "downstrike|standard" => 1099077,
        "ds final destination|god" => 1099078,
        "edgelord|voiid" => 1099080,
        "edgy|paper" => 1099081,
        "epilepsii|corrupted" => 1099084,
        "eterniity|corrupted" => 1099085,
        "evolved destination end mix|double infinite" => 1099086,
        "evolved destination end mix|wtf" => 1099087,
        "fight it up|9k" => 1099089,
        "fight it up|god" => 1099090,
        "final boss|rev" => 1099091,
        "final boss|rev 4k" => 1099092,
        "final boss|standard" => 1099093,
        "final destination moai|swole" => 1099094,
        "final destination ps|9k" => 1099095,
        "final destination ps|god" => 1099096,
        "final destination ps|nogod" => 1099097,
        "final destination vip|4k" => 1099098,
        "final destination vip|cosmic" => 1099099,
        "final destination|god" => 1099100,
        "final destination|god 2.0" => 1099101,
        "final destination|hard" => 1099102,
        "final destination|newgod" => 1099103,
        "final destination|newgod 4k" => 1099104,
        "final fist|resort" => 1099105,
        "final mashup destination|9k" => 1099106,
        "final round|canon" => 1099107,
        "final round|paper" => 1099108,
        "final stand remix|4k" => 1099109,
        "final timeout|double god 8k" => 1099110,
        "final timeout|god 8k" => 1099111,
        "frenetic|hard" => 1099112,
        "fs rejected|food styles" => 1099113,
        "fushiginachikara|canon" => 1099114,
        "galactic conqueror|12k" => 1099115,
        "galactic conqueror|9k" => 1099116,
        "galaxy demons|10k" => 1099117,
        "galaxy demons|canon" => 1099118,
        "game over|6k" => 1099119,
        "gameboy|resort" => 1099121,
        "gba|resort" => 1099120,
        "goat status|standard" => 1099122,
        "god fury|canon" => 1099123,
        "godified destruction double god|god" => 1099124,
        "godified destruction double god|standard" => 1099125,
        "green fn|standard" => 1099126,
        "gunpowder|voiid" => 1099127,
        "halftime|standard" => 1099128,
        "harsh reality|canon" => 1099129,
        "hatarii vip|corrupted" => 1099130,
        "hatarii|corrupted" => 1099131,
        "haven|standard" => 1099132,
        "haven|velma" => 1099133,
        "haxchi|corrupted" => 1099134,
        "headache|hard" => 1099135,
        "hell usurper|12k" => 1099136,
        "hell usurper|9k" => 1099137,
        "hell usurper|9k god" => 1099138,
        "hotwiire|corrupted" => 1099139,
        "hyper destination 3|9k" => 1099140,
        "hyper destination 3|god" => 1099141,
        "hyper destination x|canon" => 1099143,
        "im gonna cry bro|sob" => 1099144,
        "immortaly hatred|9k" => 1099145,
        "irreverence|standard" => 1099146,
        "kendo|resort" => 1099147,
        "king hit ps|4k" => 1099148,
        "king hit vip|voiid" => 1099149,
        "last resort|corrupted" => 1099150,
        "last round|standard" => 1099151,
        "lay up!|standard" => 1099152,
        "limitless remake|standard" => 1099153,
        "masterii|corrupted" => 1099154,
        "mat|paper" => 1099155,
        "matt bounce|corrupted" => 1099156,
        "mattpurgation|voiid unfair" => 1099157,
        "menace|standard" => 1099158,
        "mighty gods|16k" => 1099159,
        "mighty gods|9k" => 1099160,
        "mighty gods|double god" => 1099161,
        "mighty gods|god" => 1099162,
        "multiverse destination|double godly" => 1099163,
        "multiverse destination|godly" => 1099164,
        "mystery terrors|standard" => 1099165,
        "new horizon|cosmic" => 1099166,
        "new horizon|mania" => 1099167,
        "old enemies|voiid" => 1099168,
        "one chance|canon" => 1099169,
        "pandemonium|voiid" => 1099170,
        "parasitic|resort" => 1099171,
        "ph boxing match|standard" => 1099172,
        "ph final destination|4k" => 1099173,
        "ph final destination|god" => 1099174,
        "ph final destination|god 4k" => 1099175,
        "ph final destination|standard" => 1099176,
        "ph final destination|unstable" => 1099177,
        "ph shooting power|standard" => 1099178,
        "power connection|standard" => 1099179,
        "priimunus|corrupted" => 1099180,
        "proto|resort" => 1099181,
        "purgatory imposible|triple god" => 1099182,
        "purgatory imposible|triple god no modchart" => 1099183,
        "purge|2025" => 1099184,
        "radical showdown|9k" => 1099185,
        "rage|voiid" => 1099186,
        "rapture|corrupted" => 1099187,
        "reborn vip|corrupted" => 1099188,
        "reconciled|hard" => 1099189,
        "rejected ps|unt0ld" => 1099190,
        "rejected vip|voiid" => 1099191,
        "remazed|standard" => 1099192,
        "rev ballin|old" => 1099193,
        "rev ballin|standard" => 1099194,
        "rev boxing match|standard" => 1099195,
        "rev champion|standard" => 1099196,
        "rev sporting|god" => 1099197,
        "rev sporting|standard" => 1099198,
        "rivalry|standard" => 1099199,
        "ruckus|b-side" => 1099200,
        "ruckus|resort" => 1099201,
        "sedate|18k" => 1099202,
        "sedate|18k god" => 1099203,
        "sedate|5k" => 1099204,
        "sedate|9k" => 1099205,
        "sedate|god 5k" => 1099206,
        "sedate|god 9k" => 1099207,
        "spiral dismay|double god" => 1099208,
        "spiral dismay|god" => 1099209,
        "super saiyan 3|4k mania" => 1099210,
        "super saiyan 3|canon" => 1099211,
        "sxm synergy|old" => 1099212,
        "sxm synergy|standard" => 1099213,
        "sxm target practice|double god" => 1099214,
        "sxm target practice|god" => 1099215,
        "sxm target practice|standard" => 1099216,
        "tko vip|4k" => 1099217,
        "tko vip|6k" => 1099218,
        "tko2|hard" => 1099219,
        "total bravery|voiid" => 1099220,
        "toxic|voiid" => 1099221,
        "tread lightly vip|standard" => 1099222,
        "trip|double god" => 1099223,
        "trip|god" => 1099224,
        "trip|remix" => 1099225,
        "trip|standard" => 1099226,
        "turmoil|standard" => 1099228,
        "ultimate interregnum|paper" => 1099227,
        "ultra violet|standard" => 1099229,
        "unbound|corrupted" => 1099230,
        "universe invaders|12k" => 1099231,
        "universe invaders|9k" => 1099232,
        "universe invaders|canon" => 1099233,
        "universe invaders|god 12k" => 1099234,
        "universe invaders|god 16k" => 1099235,
        "universe invaders|god 9k" => 1099236,
        "unleashed|god" => 1099237,
        "unleashed|standard" => 1099239,
        "unlimited instinct|infinite" => 1099240,
        "vc ahp|4k" => 1099241,
        "vc ahp|voiid" => 1099242,
        "vc astral calamity|4k" => 1099243,
        "vc astral calamity|voiid" => 1099244,
        "vc blast|voiid" => 1099245,
        "vc champion|voiid" => 1099246,
        "vc cosmic memories|cosmic" => 1099247,
        "vc cosmic memories|mania" => 1099248,
        "vc cosmic truth|4k" => 1099249,
        "vc cosmic truth|voiid" => 1099250,
        "vc disadvantage|voiid" => 1099251,
        "vc dojo|voiid" => 1099252,
        "vc eruption|voiid" => 1099253,
        "vc final destination|voiid" => 1099254,
        "vc final destination|voiid god" => 1099255,
        "vc galactic storm|12k" => 1099256,
        "vc galactic storm|cosmic" => 1099258,
        "vc galactic storm|mania" => 1099257,
        "vc harsh reality|4k" => 1099259,
        "vc harsh reality|voiid" => 1099260,
        "vc haven|4k" => 1099261,
        "vc haven|voiid" => 1099262,
        "vc ignition|voiid" => 1099263,
        "vc intervention|8k" => 1099264,
        "vc kaio ken|voiid" => 1099265,
        "vc last combat|voiid" => 1099266,
        "vc mild mania|4k" => 1099267,
        "vc mild mania|voiid" => 1099268,
        "vc recovery|voiid" => 1099269,
        "vc rejected|godly 6k" => 1099270,
        "vc rejected|godly 9k" => 1099271,
        "vc rejected|hell" => 1099272,
        "vc soothing power|voiid" => 1099273,
        "vc thunderstorm|voiid" => 1099274,
        "vc thunderstorm|voiid mania" => 1099275,
        "vc ultra instinct tomz|god" => 1099276,
        "vc ultra instinct tomz|god old" => 1099277,
        "vc ultra instinct tomz|standard" => 1099278,
        "vc veteran|voiid" => 1099279,
        "vc where are you|voiid" => 1099280,
        "veteran|paper" => 1099281,
        "vs final destination|god" => 1099283,
        "vs final destination|nogod" => 1099284,
        "warriors|4k" => 1099285,
        "wastelands|voiid" => 1099286,
        "wind up|unknown" => 1099287,
        "your personal hell|corrupted" => 1099288,
        "zagreus|sported out" => 1099289,
        "zeniith|corrupted" => 1099290,
        "old vc sporting|4k" => 1099291,
        "old vc sporting|7k" => 1099292,
        "apotheosis|remix" => 1099293,
        "last resort|2026" => 1099294,
        "nerves|hard" => 1099295
    ];

    public static function init()
    {
        GameJolt.init("1084551", "d3116bc04f4a00abb47f81c308460b48");
    }

    public static function authUser(userName:String, userToken:String, onSucceed:Void->Void, onFail:String->Void)
    {
        if (userName == null || userToken == null || userName == "" || userToken == "")
        {
            onFail("Empty credentials");
            return;
        }

        GameJolt.authUser(userName, userToken, {
            onSucceed: () -> {
                loggedIn = true;
                Options.setData(userName, "gjUser", "gamejolt");
                Options.setData(userToken, "gjToken", "gamejolt");
                Options.setSession(userName, userToken);

                GameJolt.openSessions(userName, userToken, {
                    onSucceed: () -> {
                        Thread.create(() -> {
                            while (loggedIn)
                            {
                                GameJolt.pingSessions(userName, userToken, null, {
                                    onSucceed: () -> {},
                                    onFail: (msg) -> { }
                                }).requestData();
                                Sys.sleep(30);
                            }
                        });
                    },
                    onFail: (msg) -> {
                        loggedIn = false;
                    }
                }).requestData();

                onSucceed();
            },
            onFail: (msg) -> {
                onFail(msg);
            }
        }).requestData();
    }

    public static function addScore(scoreString:String, scoreValue:Int, extraData:String, scoreboardID:Int, onSucceed:Void->Void, onFail:String->Void)
    {
        if (!loggedIn) {
            return;
        }

        var user = Options.getData("gjUser", "gamejolt");
        var token = Options.getData("gjToken", "gamejolt");
        if (user == null || token == null) {
            return;
        }

        GameJolt.addScore(user, token, null, scoreString, scoreValue, extraData, scoreboardID, {
            onSucceed: () -> {
                onSucceed();
            },
            onFail: (msg) -> {
                onFail(msg);
            }
        }).requestData();
    }

    public static function fetchScores(limit:Int, scoreboardID:Int, onSucceed:Array<hxgamejolt.data.Score>->Void, onFail:String->Void)
    {
        GameJolt.fetchScore(limit, scoreboardID, null, null, "", null, null, {
            onSucceed: (scores) -> {
                onSucceed(scores);
            },
            onFail: (msg) -> {
                onFail(msg);
            }
        }).requestData();
    }

    public static function addTrophy(trophyID:Int, onSucceed:Void->Void, onFail:String->Void)
    {
        if (!loggedIn) {
            return;
        }

        var user = Options.getData("gjUser", "gamejolt");
        var token = Options.getData("gjToken", "gamejolt");
        if (user == null || token == null) {
            return;
        }

        GameJolt.addTrophy(user, token, trophyID, {
            onSucceed: () -> {
                onSucceed();
            },
            onFail: (msg) -> {
                onFail(msg);
            }
        }).requestData();
    }

    public static function closeSessions(?onSucceed:Void->Void, ?onFail:String->Void)
    {
        if (!loggedIn) { return; }

        var user = Options.getData("gjUser", "gamejolt");
        var token = Options.getData("gjToken", "gamejolt");

        if (user == null || token == null) { return; }

        GameJolt.closeSessions(user, token, {
            onSucceed: () -> {
                loggedIn = false;
                if (onSucceed != null) onSucceed();
            },
            onFail: (msg) -> {
                if (onFail != null) onFail(msg);
            }
        }).requestData();
    }

    static inline final GAME_ID:String = "1084551";
    static inline final PRIVATE_KEY:String = "d3116bc04f4a00abb47f81c308460b48";

    static function signUrl(urlPath:String):String
    {
        return urlPath + "&signature=" + Md5.encode(urlPath + PRIVATE_KEY);
    }

	public static function fetchScoresWithIds(limit:Int, scoreboardID:Int, onSucceed:Array<Dynamic>->Void, onFail:String->Void)
	{
		if (!loggedIn) { onFail("Not logged in"); return; }

        var urlPath = '/api/game/v1_2/scores/?format=json&game_id=${GAME_ID}&limit=${limit}&table_id=${scoreboardID}';
        var url = signUrl('https://api.gamejolt.com$urlPath');

        var http = new Http(url);
        http.onData = function(raw:String)
        {
            try
            {
                var json = Json.parse(raw);
                var resp = json.response;
                if (resp.success == "true")
                {
                    var arr:Array<Dynamic> = [];
                    if (resp.scores != null && Std.isOfType(resp.scores, Array))
                    {
                        for (s in (resp.scores : Array<Dynamic>))
                            arr.push(s);
                    }
                    onSucceed(arr);
                }
                else
                {
                    onFail(resp.message);
                }
            }
            catch (e:Dynamic)
            {
                onFail(Std.string(e));
            }
        };
        http.onError = function(msg:String) {
            onFail(msg);
        };
        Thread.create(function() {
            http.request();
        });
    }

    public static function removeScoreById(scoreId:String, scoreboardID:Int, onSucceed:Void->Void, onFail:String->Void)
    {
        if (!loggedIn) { onFail("Not logged in"); return; }

        var user = Options.getData("gjUser", "gamejolt");
        var token = Options.getData("gjToken", "gamejolt");
        if (user == null || token == null) { onFail("No credentials"); return; }

        var urlPath = '/api/game/v1_2/scores/remove/?format=json&game_id=${GAME_ID}&user_token=${token}&table_id=${scoreboardID}&score_id=${scoreId}';
        var url = signUrl('https://api.gamejolt.com$urlPath');

        var http = new Http(url);
        http.onData = function(raw:String)
        {
            try
            {
                var json = Json.parse(raw);
                var resp = json.response;
                if (resp.success == "true")
                {
                    onSucceed();
                }
                else
                {
                    onFail(resp.message);
                }
            }
            catch (e:Dynamic)
            {
                onFail(Std.string(e));
            }
        };
        http.onError = function(msg:String) {
            onFail(msg);
        };
        Thread.create(function() {
            http.request();
        });
    }
}
