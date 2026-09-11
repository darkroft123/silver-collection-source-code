package online;

import flixel.util.FlxTimer;
import flixel.addons.api.FlxGameJolt;
import flixel.FlxG;
import states.TitleState; // To get some version or mod name if needed
import utilities.GameJoltUtil;

using StringTools;

typedef ClientData = 
{
    var serverID:String;
    var playerName:String;
    var playerConnected:Bool;
    var playerLoaded:Bool;

    var playerScore:Int;
    var playerMisses:Int;
    var playerAccuracy:Float;
    var playerHealth:Float;
    var playerDied:Bool;

    var song:String;
    var diff:String;
    
    // Additional features
    var chatMessage:String;
    var optionsSynced:Bool;
    var modchartsEnabled:Bool;
    var shadersEnabled:Bool;

    var lastTimestamp:Int;
    var ready:Bool;
    var songRate:Float;
}

class Multiplayer
{
    public static var originalMiddlescroll:Bool = false;
    public static var originalCharsAndBGs:Bool = true;

    public static var inMultiplayer:Bool = false;
    public static var isHost:Bool = false;

    public static var player1Client:ClientData = null;
    public static var player2Client:ClientData = null;
    public static var clients:Array<ClientData> = [player1Client, player2Client];
    public static var currentPlayer:Int = 2; // 0 for host, 1 for client
    public static var createdAClient:Bool = false;
    public static var waitingForSync:Bool = false;
    public static var serverID:String = '';
    public static var currentTimestamp:Int = 0;
    public static var lastOpponentTimestamp:Int = 0;
    public static var timeoutCounter:Int = 0;

    public static final serverPrefix:String = "S1.0_"; // Used as prefix for gamejolt keys

    public static function setupNewClient(id:String, player:Int, userName:String):ClientData
    {
        originalMiddlescroll = utilities.Options.getData("middlescroll");
        originalCharsAndBGs = utilities.Options.getData("charsAndBGs");

        FlxG.autoPause = false; 

        var data:ClientData = {
            serverID: id,
            playerName: userName,
            playerConnected: true,
            playerLoaded: false,
            playerScore: 0,
            playerMisses: 0,
            playerAccuracy: 0,
            playerHealth: 1,
            playerDied: false,
            song: '',
            diff: '',
            chatMessage: '',
            optionsSynced: false,
            modchartsEnabled: true,
            shadersEnabled: true,
            lastTimestamp: currentTimestamp,
            ready: false,
            songRate: 1.0
        };
        serverID = id;

        var dataAsString:String = stringifyClientData(data);
        currentPlayer = player;
        isHost = (player == 0);
        inMultiplayer = true;

        trace("Attempting to create GameJolt data with key: " + serverPrefix+'P'+player+id);
        trace("Data string to upload: " + dataAsString);
        setData(serverPrefix+'P'+player+id, dataAsString, function(mapa:Map<String,String>)
        {
            trace("SET DATA CALLBACK FIRED!");
            if (mapa != null) trace("Response: " + mapa.toString());
            createdAClient = true;
        });

        // HACK: Start updating anyway in case GameJolt is slow or failing to fire the first callback.
        // The first updateServer() call will upload it again anyway.
        createdAClient = true;

        return data;
    }

    static function stringToBool(str:String):Bool { return str == 'true'; }

    static function stringifyClientData(data:ClientData):String
    {
        var dataAsString = '';

        dataAsString += data.serverID+':';
        dataAsString += StringTools.urlEncode(data.playerName)+':';
        dataAsString += data.playerConnected+':';
        dataAsString += data.playerLoaded+':';
        dataAsString += data.playerScore+':';
        dataAsString += data.playerMisses+':';
        dataAsString += data.playerAccuracy+':';
        dataAsString += data.playerHealth+':';
        dataAsString += data.playerDied+':';
        dataAsString += StringTools.urlEncode(data.song)+':';
        dataAsString += StringTools.urlEncode(data.diff)+':';
        dataAsString += StringTools.urlEncode(data.chatMessage)+':';
        dataAsString += data.optionsSynced+':';
        dataAsString += data.modchartsEnabled+':';
        dataAsString += data.shadersEnabled+':';
        dataAsString += data.lastTimestamp+':';
        dataAsString += data.ready+':';
        dataAsString += data.songRate;

        return dataAsString;
    }

    public static function parseClientData(d:String):ClientData
    {
        var data = d.split(":");
        if (data.length < 16) return null; // Fallback for bad data

        return {
            serverID: data[0],
            playerName: StringTools.urlDecode(data[1]),
            playerConnected: stringToBool(data[2]),
            playerLoaded: stringToBool(data[3]),
            playerScore: Std.parseInt(data[4]),
            playerMisses: Std.parseInt(data[5]),
            playerAccuracy: Std.parseFloat(data[6]),
            playerHealth: Std.parseFloat(data[7]),
            playerDied: stringToBool(data[8]),
            song: StringTools.urlDecode(data[9]),
            diff: StringTools.urlDecode(data[10]),
            chatMessage: StringTools.urlDecode(data[11]),
            optionsSynced: stringToBool(data[12]),
            modchartsEnabled: stringToBool(data[13]),
            shadersEnabled: stringToBool(data[14]),
            lastTimestamp: Std.parseInt(data[15]),
            ready: data.length > 16 ? stringToBool(data[16]) : false,
            songRate: data.length > 17 ? Std.parseFloat(data[17]) : 1.0
        };
    }

    private static var serverPingTimer:FlxTimer = null;

    public static function resetServerPingTimer()
    {
        trace("resetServerPingTimer() called. Starting loop...");
        if (serverPingTimer != null) {
            serverPingTimer.cancel();
        }

        serverPingTimer = new FlxTimer(flixel.util.FlxTimer.globalManager).start(0.3, function(tmr:FlxTimer)
        {
            if (createdAClient) {
                updateServer();
            } else {
                trace("Waiting for client creation on GameJolt...");
            }
        }, 0);
    }

    public static function getOpponentPlayer():Int
    {
        return (currentPlayer == 1) ? 0 : 1;
    }

    static var isUpdating:Bool = false;

    public static function updateServer()
    {
        if (!utilities.GameJoltUtil.loggedIn || isUpdating) return;
        isUpdating = true;
        trace("updateServer() TICK. currentTimestamp: " + currentTimestamp);

        clients = [player1Client, player2Client];
        var opponentPlayer = getOpponentPlayer();

        // 1. Increment own timestamp/ping counter
        currentTimestamp++;
        if (clients[currentPlayer] != null) {
            clients[currentPlayer].lastTimestamp = currentTimestamp;
        }

        // 2. Fetch opponent data
        fetchData(serverPrefix+'P'+opponentPlayer+serverID, function(mapThing:Map<String,String>)
        {
            if (mapThing != null && mapThing.get('success') == 'true' && mapThing.exists('data'))
            {
                var asString = mapThing.get('data');
                var clientData = parseClientData(asString);
                
                if (clientData != null) {
                    if (currentPlayer == 0) player2Client = clientData;
                    else player1Client = clientData;
                }
                clients = [player1Client, player2Client];
            }

            // 3. Upload own data
            if (clients[currentPlayer] != null) {
                var dataAsString = stringifyClientData(clients[currentPlayer]);
                setData(serverPrefix+'P'+currentPlayer+serverID, dataAsString, function(mapa:Map<String,String>)
                {
                    isUpdating = false;
                    // Disconnect check
                    if (player1Client != null && player2Client != null) {
                        var opClient = (currentPlayer == 0) ? player2Client : player1Client;
                        if (opClient.playerConnected) {
                            if (opClient.lastTimestamp == lastOpponentTimestamp) {
                                timeoutCounter++;
                                if (timeoutCounter > 60) { // ~18 seconds at 0.3s ping
                                    trace("OPPONENT TIMED OUT!");
                                    endServer(true); // Timeout and kick
                                }
                            } else {
                                lastOpponentTimestamp = opClient.lastTimestamp;
                                timeoutCounter = 0;
                            }
                        } else if (opClient.playerConnected == false) {
                            // The opponent cleanly disconnected
                            endServer(true);
                        }
                    }
                });
            } else {
                isUpdating = false;
            }
        });
    }

    public static function createServer(name:String)
    {
        if (!utilities.GameJoltUtil.loggedIn) return;
        trace("CREATING SERVER: " + name);
        
        var user = utilities.Options.currentUser;
        if (user == null || user == "") user = "Player1";
        
        player1Client = setupNewClient(name, 0, user);	
        resetServerPingTimer();
    }

    public static function joinServer(name:String, ?onFail:Void->Void)
    {
        if (!utilities.GameJoltUtil.loggedIn) {
            if (onFail != null) onFail();
            return;
        }
        trace("JOINING SERVER: " + name);

        fetchData(serverPrefix+'P0'+name, function(mapThing:Map<String,String>)
        {
            if (mapThing != null && mapThing.get('success') == 'true')
            {
                trace("HOST FOUND! Setting up client...");
                var user = utilities.Options.currentUser;
                if (user == null || user == "") user = "Player2";

                player2Client = setupNewClient(name, 1, user);
                resetServerPingTimer();
            } else {
                trace("SERVER NOT FOUND!");
                lime.app.Application.current.window.alert("Server '" + name + "' not found or could not be reached.", "Error");
                if (onFail != null) onFail();
            }
        });
    }

    public static function endServer(kickToMenu:Bool = false)
    {
        utilities.Options.setData(originalMiddlescroll, "middlescroll");
        utilities.Options.setData(originalCharsAndBGs, "charsAndBGs");

        if (clients[currentPlayer] != null) {
            clients[currentPlayer].playerConnected = false;
            setData(serverPrefix+'P'+currentPlayer+serverID, stringifyClientData(clients[currentPlayer]), null);
        }
        
        createdAClient = false;
        inMultiplayer = false;
        if (serverPingTimer != null) {
            serverPingTimer.cancel();
            serverPingTimer = null;
        }
        player1Client = null;
        player2Client = null;

        if (kickToMenu) {
            lime.app.Application.current.window.alert("Opponent disconnected or timed out.", "Multiplayer");
            flixel.FlxG.switchState(() -> new states.OptionsMenu());
        }
    }

    // --- CUSTOM GAME JOLT HTTP REQUESTS ---
    static inline final GAME_ID:String = "1084551";
    static inline final PRIVATE_KEY:String = "d3116bc04f4a00abb47f81c308460b48";

    static function signUrl(urlPath:String):String
    {
        return urlPath + "&signature=" + haxe.crypto.Md5.encode(urlPath + PRIVATE_KEY);
    }

    public static function setData(key:String, data:String, callback:Map<String,String>->Void)
    {
        var urlPath = '/api/game/v1_2/data-store/set/?format=json&game_id=${GAME_ID}&key=${key}&data=${data}';
        var url = signUrl('https://api.gamejolt.com$urlPath');

        var http = new haxe.Http(url);
        http.onData = function(raw:String) {
            if (callback != null) {
                try {
                    var json = haxe.Json.parse(raw);
                    var map = new Map<String,String>();
                    map.set("success", json.response.success);
                    callback(map);
                } catch(e) { callback(null); }
            }
        };
        http.onError = function(msg:String) {
            if (callback != null) callback(null);
        };
        sys.thread.Thread.create(function() {
            http.request();
        });
    }

    public static function fetchData(key:String, callback:Map<String,String>->Void)
    {
        var urlPath = '/api/game/v1_2/data-store/?format=json&game_id=${GAME_ID}&key=${key}';
        var url = signUrl('https://api.gamejolt.com$urlPath');

        var http = new haxe.Http(url);
        http.onData = function(raw:String) {
            if (callback != null) {
                try {
                    var json = haxe.Json.parse(raw);
                    var map = new Map<String,String>();
                    map.set("success", json.response.success);
                    if (json.response.success == "true" && json.response.data != null) {
                        map.set("data", json.response.data);
                    }
                    callback(map);
                } catch(e) { callback(null); }
            }
        };
        http.onError = function(msg:String) {
            if (callback != null) callback(null);
        };
        sys.thread.Thread.create(function() {
            http.request();
        });
    }
}
