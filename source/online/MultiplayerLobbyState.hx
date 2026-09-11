package online;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.ui.FlxButton;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import flixel.util.FlxSpriteUtil;
import states.MusicBeatState;
import states.OptionsMenu;
import states.FreeplayState;
import states.PlayState;

class MultiplayerLobbyState extends MusicBeatState {

    var serverName:String = "";
    var chatMessage:String = "";
    var typing:String = "";
    
    var panel:FlxSprite;
    var title:FlxText;
    var status:FlxText;

    var nameBox:FlxSprite;
    var nameBoxBorder:FlxSprite;
    var nameText:FlxText;

    var chatBox:FlxSprite;
    var chatBoxBorder:FlxSprite;
    var chatInputText:FlxText;
    var chatLogText:FlxText;

    var createBtn:MultiplayerButton;
    var joinBtn:MultiplayerButton;
    var startBtn:MultiplayerButton;
    var readyBtn:MultiplayerButton;
    var disconnectBtn:MultiplayerButton;
    var songSelectedText:FlxText;

    var typeCooldown:Float = 0;
    var caps:Bool = false;

    var waitingTimer:FlxTimer;

    var serverChatHistory:String = "Server chat will appear here...\n";
    var globalChatHistory:String = "Global chat will appear here...\n";
    var currentChatTab:String = "SERVER"; // "SERVER" or "GLOBAL"
    
    var lastMyChatSent:String = "";
    var lastOpChatReceived:String = "";
    var chatLabel:FlxText;
    var toggleChatBtn:MultiplayerButton;
    var globalChatTimer:FlxTimer;

    var statsBoxBorder:FlxSprite;
    var vsTitleText:FlxText;
    var youLabelText:FlxText;
    var opLabelText:FlxText;
    var myColText:FlxText;
    var opColText:FlxText;
    var statsTimer:FlxTimer;
    var myStats:PlayerStats = new PlayerStats();
    var opStats:PlayerStats = new PlayerStats();
    var lastStatsOpponent:String = "";

    override public function create() {
        super.create();

        if (Multiplayer.inMultiplayer) {
            serverName = Multiplayer.serverID;
        }

        if (Multiplayer.player1Client != null) Multiplayer.player1Client.ready = false;
        if (Multiplayer.player2Client != null) Multiplayer.player2Client.ready = false;

        MusicBeatState.windowNameSuffix = "Multiplayer Lobby";
        FlxG.mouse.visible = true;

        var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF0D0D15);
        add(bg);

        var orb1 = new FlxSprite(-150, -150);
        orb1.makeGraphic(500, 500, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(orb1, 250, 250, 240, 0xFF00FFD2);
        orb1.alpha = 0.08;
        orb1.blend = openfl.display.BlendMode.ADD;
        add(orb1);

        var orb2 = new FlxSprite(FlxG.width - 350, FlxG.height - 350);
        orb2.makeGraphic(500, 500, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(orb2, 250, 250, 240, 0xFFFF6B35);
        orb2.alpha = 0.08;
        orb2.blend = openfl.display.BlendMode.ADD;
        add(orb2);

        var startX = (FlxG.width - 1050) / 2;
        var startY = (FlxG.height - 500) / 2;

        var leftPanel = new FlxSprite(startX, startY).makeGraphic(400, 500, 0xFF161622);
        add(leftPanel);

        var rightPanel = new FlxSprite(startX + 450, startY).makeGraphic(600, 500, 0xFF161622);
        add(rightPanel);

        title = new FlxText(0, 30, FlxG.width, "MULTIPLAYER LOBBY", 32);
        title.alignment = "center";
        title.bold = true;
        title.color = 0xFF00FFD2;
        add(title);

        // --- LEFT PANEL (SERVER & SETTINGS) ---
        var nameLabel = new FlxText(leftPanel.x + 20, leftPanel.y + 20, 360, "SERVER NAME", 14);
        nameLabel.color = 0xFF00FFD2;
        nameLabel.bold = true;
        add(nameLabel);

        nameBox = new FlxSprite(leftPanel.x + 20, leftPanel.y + 40).makeGraphic(360, 40, 0xFF1F1F2E);
        add(nameBox);
        nameBoxBorder = new FlxSprite(nameBox.x - 1, nameBox.y - 1).makeGraphic(362, 42, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawRect(nameBoxBorder, 0, 0, 362, 42, FlxColor.TRANSPARENT, {thickness: 1.5, color: FlxColor.WHITE});
        add(nameBoxBorder);
        
        nameText = new FlxText(nameBox.x + 10, nameBox.y + 10, 340, "", 16);
        add(nameText);

        createBtn = new MultiplayerButton(leftPanel.x + 20, leftPanel.y + 100, "CREATE SERVER", 170, 40, function() {
            if (serverName == "") {
                lime.app.Application.current.window.alert("Please enter a Server Name!", "Error");
                return;
            }
            Multiplayer.createServer(serverName);
            status.text = "Server Created. Waiting for Player 2...";
            typing = "chat";
        });
        add(createBtn);

        joinBtn = new MultiplayerButton(leftPanel.x + 210, leftPanel.y + 100, "JOIN SERVER", 170, 40, function() {
            if (serverName == "") {
                lime.app.Application.current.window.alert("Please enter a Server Name to join!", "Error");
                return;
            }
            status.text = "Joining Server...";
            Multiplayer.joinServer(serverName, function() {
                status.text = "Not Connected";
            });
            typing = "chat";
        });
        add(joinBtn);

        var shadersBtn = new MultiplayerButton(leftPanel.x + 20, leftPanel.y + 200, "SHADERS: ON", 170, 30, function() {
            if (Multiplayer.isHost && Multiplayer.player1Client != null) {
                Multiplayer.player1Client.shadersEnabled = !Multiplayer.player1Client.shadersEnabled;
            }
        });
        add(shadersBtn);

        var modchartsBtn = new MultiplayerButton(leftPanel.x + 210, leftPanel.y + 200, "MODCHARTS: ON", 170, 30, function() {
            if (Multiplayer.isHost && Multiplayer.player1Client != null) {
                Multiplayer.player1Client.modchartsEnabled = !Multiplayer.player1Client.modchartsEnabled;
            }
        });
        add(modchartsBtn);

        // --- VS RECORD PANEL (wins / streak / live score) ---
        statsBoxBorder = new FlxSprite(leftPanel.x + 19, leftPanel.y + 240).makeGraphic(362, 110, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawRect(statsBoxBorder, 0, 0, 362, 110, FlxColor.TRANSPARENT, {thickness: 1.5, color: 0xFF00FFD2});
        add(statsBoxBorder);

        vsTitleText = new FlxText(leftPanel.x + 20, leftPanel.y + 244, 360, "VERSUS RECORD", 12);
        vsTitleText.alignment = "center";
        vsTitleText.color = 0xFFFFB800;
        add(vsTitleText);

        youLabelText = new FlxText(leftPanel.x + 35, leftPanel.y + 262, 150, "YOU", 13);
        youLabelText.color = 0xFF00FFD2;
        youLabelText.bold = true;
        add(youLabelText);

        opLabelText = new FlxText(leftPanel.x + 215, leftPanel.y + 262, 150, "- - -", 13);
        opLabelText.color = 0xFFFF6B35;
        opLabelText.bold = true;
        add(opLabelText);

        myColText = new FlxText(leftPanel.x + 35, leftPanel.y + 282, 150, "", 14);
        myColText.color = FlxColor.WHITE;
        add(myColText);

        opColText = new FlxText(leftPanel.x + 215, leftPanel.y + 282, 150, "", 14);
        opColText.color = FlxColor.WHITE;
        add(opColText);

        songSelectedText = new FlxText(leftPanel.x + 20, leftPanel.y + 360, 320, "Song: None", 14);
        add(songSelectedText);

        startBtn = new MultiplayerButton(leftPanel.x + 100, leftPanel.y + 400, "SELECT SONG (HOST)", 200, 40, function() {
            if (Multiplayer.isHost) {
                if (globalChatTimer != null) globalChatTimer.cancel();
                FlxG.switchState(() -> new states.GroupSelectState(
                    states.MainMenuState.keysArray,
                    states.MainMenuState.namesArray,
                    function(selectedGroup:Int) {
                        FlxG.switchState(() -> new states.FreeplayState(selectedGroup));
                    }
                ));
            }
        });
        startBtn.visible = false;
        add(startBtn);

        readyBtn = new MultiplayerButton(leftPanel.x + 100, leftPanel.y + 450, "READY", 200, 40, function() {
            var myClient = Multiplayer.isHost ? Multiplayer.player1Client : Multiplayer.player2Client;
            if (myClient != null && myClient.song != "") {
                if (!Multiplayer.isHost) {
                    var hasSong = true;
                    try {
                        game.SongLoader.loadFromJson(Multiplayer.player1Client.diff, Multiplayer.player1Client.song.toLowerCase(), "original"); 
                    } catch(e) { hasSong = false; }
                    
                    if (!hasSong) {
                        lime.app.Application.current.window.alert("You don't have the song '" + Multiplayer.player1Client.song + "' installed! Wait for the host to select another.", "Missing Song");
                        return;
                    }
                }

                myClient.ready = !myClient.ready;
                readyBtn.bg.color = myClient.ready ? FlxColor.LIME : FlxColor.WHITE;
            }
        });
        add(readyBtn);

        disconnectBtn = new MultiplayerButton(leftPanel.x + 100, leftPanel.y + 500, "DISCONNECT", 200, 40, function() {
            if (Multiplayer.inMultiplayer) {
                Multiplayer.endServer(false);
                status.text = "Not Connected";
                serverChatHistory = "Server chat will appear here...\n";
                if (currentChatTab == "SERVER") chatLogText.text = serverChatHistory;
                songSelectedText.text = "Song: None";
                readyBtn.bg.color = FlxColor.WHITE;
                myStats = new PlayerStats();
                opStats = new PlayerStats();
                lastStatsOpponent = "";
                opLabelText.text = "- - -";
                renderStatColumns();
            }
        });
        disconnectBtn.bg.color = FlxColor.RED;
        add(disconnectBtn);

        status = new FlxText(leftPanel.x, leftPanel.y - 25, 400, "Not Connected", 14);
        if (Multiplayer.inMultiplayer) {
            if (Multiplayer.player2Client != null) {
                status.text = "Opponent Joined: " + (Multiplayer.isHost ? Multiplayer.player2Client.playerName : Multiplayer.player1Client.playerName);
            } else {
                status.text = "Waiting for opponent to join...";
            }
        }
        status.alignment = "center";
        status.color = FlxColor.YELLOW;
        add(status);

        // --- RIGHT PANEL (CHAT) ---
        chatLabel = new FlxText(rightPanel.x + 20, rightPanel.y + 20, 200, "SERVER CHAT", 16);
        chatLabel.color = 0xFFFF6B35;
        chatLabel.bold = true;
        add(chatLabel);

        toggleChatBtn = new MultiplayerButton(rightPanel.x + 360, rightPanel.y + 15, "SWITCH TO GLOBAL", 220, 30, function() {
            if (currentChatTab == "SERVER") {
                currentChatTab = "GLOBAL";
                chatLabel.text = "GLOBAL CHAT";
                chatLabel.color = 0xFF356BFF;
                toggleChatBtn.label.text = "SWITCH TO SERVER";
                chatLogText.text = globalChatHistory;
            } else {
                currentChatTab = "SERVER";
                chatLabel.text = "SERVER CHAT";
                chatLabel.color = 0xFFFF6B35;
                toggleChatBtn.label.text = "SWITCH TO GLOBAL";
                chatLogText.text = serverChatHistory;
            }
        });
        add(toggleChatBtn);

        chatLogText = new FlxText(rightPanel.x + 20, rightPanel.y + 50, 560, serverChatHistory, 16);
        chatLogText.color = FlxColor.WHITE;
        add(chatLogText);

        chatBox = new FlxSprite(rightPanel.x + 20, rightPanel.y + 440).makeGraphic(560, 40, 0xFF1F1F2E);
        add(chatBox);
        chatBoxBorder = new FlxSprite(chatBox.x - 1, chatBox.y - 1).makeGraphic(562, 42, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawRect(chatBoxBorder, 0, 0, 562, 42, FlxColor.TRANSPARENT, {thickness: 1.5, color: FlxColor.WHITE});
        add(chatBoxBorder);
        
        chatInputText = new FlxText(chatBox.x + 10, chatBox.y + 10, 540, "", 16);
        add(chatInputText);

        waitingTimer = new FlxTimer().start(0.1, function(tmr:FlxTimer) {
            if (!Multiplayer.inMultiplayer) return;

            var myClient = Multiplayer.isHost ? Multiplayer.player1Client : Multiplayer.player2Client;
            var opClient = Multiplayer.isHost ? Multiplayer.player2Client : Multiplayer.player1Client;
            
            if (myClient != null) {
                myClient.chatMessage = lastMyChatSent;
            }

            if (Multiplayer.player1Client != null && Multiplayer.player2Client != null) {
                status.text = "Opponent Joined: " + opClient.playerName;

                // Refresh VS record when the opponent changes
                if (opClient.playerName != lastStatsOpponent) {
                    lastStatsOpponent = opClient.playerName;
                    opLabelText.text = opClient.playerName.toUpperCase();
                    refreshStats();
                }

                renderStatColumns();

                // Sync Chat
                if (opClient.chatMessage != "" && opClient.chatMessage != lastOpChatReceived) {
                    var date = Date.now();
                    var hours = date.getHours();
                    var mins = date.getMinutes();
                    var timeStr = (hours < 10 ? "0" : "") + hours + ":" + (mins < 10 ? "0" : "") + mins;
                    var day = date.getDate();
                    var month = date.getMonth() + 1;
                    var year = date.getFullYear();
                    var dateStr = (day < 10 ? "0" : "") + day + "/" + (month < 10 ? "0" : "") + month + "/" + year;
                    var daySeparator = "------- " + dateStr + " -------\n";
                    
                    if (serverChatHistory.indexOf(daySeparator) == -1) serverChatHistory += daySeparator;
                    serverChatHistory += "[" + timeStr + "] " + opClient.playerName + ": " + StringTools.urlDecode(opClient.chatMessage) + "\n";
                    lastOpChatReceived = opClient.chatMessage;
                    if (currentChatTab == "SERVER") chatLogText.text = serverChatHistory;
                }

                // Sync options UI
                var hostClient = Multiplayer.player1Client; // Host is always player1Client here
                shadersBtn.label.text = "SHADERS: " + (hostClient.shadersEnabled ? "ON" : "OFF");
                modchartsBtn.label.text = "MODCHARTS: " + (hostClient.modchartsEnabled ? "ON" : "OFF");
                
                // Actually apply these options locally
                utilities.Options.setData(hostClient.shadersEnabled, "shaders");
                utilities.Options.setData(!hostClient.modchartsEnabled, "disableModcharts");

                if (Multiplayer.player1Client.song != "") {
                    songSelectedText.text = "Song: " + Multiplayer.player1Client.song + " (" + Multiplayer.player1Client.diff + ") [" + Multiplayer.player1Client.songRate + "x]";
                    if (Multiplayer.player1Client.ready) songSelectedText.text += " - HOST READY";
                    if (Multiplayer.player2Client.ready) songSelectedText.text += " - P2 READY";
                    
                    if (!Multiplayer.isHost) {
                        Multiplayer.player2Client.song = Multiplayer.player1Client.song;
                        Multiplayer.player2Client.diff = Multiplayer.player1Client.diff;
                        Multiplayer.player2Client.songRate = Multiplayer.player1Client.songRate;
                    }
                }

                if (Multiplayer.player1Client.song != "" && Multiplayer.player1Client.ready && Multiplayer.player2Client.ready) {
                    if (globalChatTimer != null) globalChatTimer.cancel();
                    states.PlayState.SONG = game.SongLoader.loadFromJson(Multiplayer.player1Client.diff, Multiplayer.player1Client.song.toLowerCase(), "original"); 
                    states.PlayState.songMultiplier = Multiplayer.player1Client.songRate;
                    states.LoadingState.loadAndSwitchState(() -> new states.PlayState());
                }
            } else {
                status.text = "Waiting for opponent to join...";
            }
        }, 0);

        // Fetch global chat periodically
        globalChatTimer = new FlxTimer().start(1.5, function(tmr:FlxTimer) {            Multiplayer.fetchData("DarksCollection_GlobalChat", function(mapThing:Map<String,String>) {
                if (mapThing != null && mapThing.get('success') == 'true' && mapThing.exists('data')) {
                    var dataStr = StringTools.urlDecode(mapThing.get('data'));

                    var pruned = pruneOldChatMessages(dataStr);
                    dataStr = pruned.history;

                    // keep only last 55 lines to prevent overflow
                    var lines = dataStr.split("\n");
                    if (lines.length > 55) {
                        lines = lines.slice(lines.length - 55);
                        dataStr = lines.join("\n");
                    }
                    globalChatHistory = dataStr;
                    if (currentChatTab == "GLOBAL") chatLogText.text = globalChatHistory;

                    if (pruned.changed) {
                        Multiplayer.setData("DarksCollection_GlobalChat", StringTools.urlEncode(dataStr), null);
                    }
                }
            });
        }, 0);

        // Fetch versus record stats periodically
        statsTimer = new FlxTimer().start(5, function(tmr:FlxTimer) {
            refreshStats();
        }, 0);
    }

    function refreshStats():Void
    {
        if (!Multiplayer.inMultiplayer) return;

        var myName = utilities.Options.currentUser;
        if (myName != null && myName != "") {
            PlayerStats.fetch(myName, function(s:PlayerStats) {
                if (s != null) myStats = s;
                renderStatColumns();
            });
        }

        var opClient = Multiplayer.isHost ? Multiplayer.player2Client : Multiplayer.player1Client;
        if (opClient != null && opClient.playerName != null && opClient.playerName != "") {
            opLabelText.text = opClient.playerName.toUpperCase();
            PlayerStats.fetch(opClient.playerName, function(s:PlayerStats) {
                if (s != null) opStats = s;
                renderStatColumns();
            });
        } else {
            opLabelText.text = "- - -";
            opStats = new PlayerStats();
        }
    }

    function renderStatColumns():Void
    {
        var myClient = Multiplayer.isHost ? Multiplayer.player1Client : Multiplayer.player2Client;
        var opClient = Multiplayer.isHost ? Multiplayer.player2Client : Multiplayer.player1Client;
        var myScore = (myClient != null && !myClient.playerDied) ? myClient.playerScore : 0;
        var opScore = (opClient != null && !opClient.playerDied) ? opClient.playerScore : 0;

        myColText.text = "WINS: " + myStats.wins + "\nSTREAK: " + myStats.streak + "\nSCORE: " + myScore;
        opColText.text = "WINS: " + opStats.wins + "\nSTREAK: " + opStats.streak + "\nSCORE: " + opScore;
    }

    override public function update(elapsed:Float) {
        super.update(elapsed);

        if (FlxG.keys.justPressed.ESCAPE) {
            if (globalChatTimer != null) globalChatTimer.cancel();
            if (statsTimer != null) statsTimer.cancel();
            Multiplayer.endServer();
            FlxG.switchState(() -> new states.OptionsMenu());
            return;
        }

        handleMouse();
        handleTyping();
        updateUI();
    }

    function handleMouse():Void {
        if (FlxG.mouse.justPressed) {
            if (FlxG.mouse.overlaps(nameBox)) typing = "server";
            else if (FlxG.mouse.overlaps(chatBox)) typing = "chat";
            else typing = "";
        }
    }

    function handleTyping():Void {
        if (typing == "") return;

        if (FlxG.keys.justPressed.CAPSLOCK) caps = !caps;
        
        if (typing == "chat" && FlxG.keys.justPressed.ENTER && chatMessage.length > 0) {
            var myName = utilities.Options.currentUser;
            if (myName == null || myName == "") myName = "Player";
            
            var date = Date.now();
            var hours = date.getHours();
            var mins = date.getMinutes();
            var timeStr = (hours < 10 ? "0" : "") + hours + ":" + (mins < 10 ? "0" : "") + mins;
            
            var day = date.getDate();
            var month = date.getMonth() + 1;
            var year = date.getFullYear();
            var dateStr = (day < 10 ? "0" : "") + day + "/" + (month < 10 ? "0" : "") + month + "/" + year;
            var daySeparator = "------- " + dateStr + " -------\n";

            var formattedMsg = "[" + timeStr + "] " + myName + ": " + chatMessage + "\n";
            
            if (currentChatTab == "SERVER") {
                if (serverChatHistory.indexOf(daySeparator) == -1) serverChatHistory += daySeparator;
                serverChatHistory += formattedMsg;
                chatLogText.text = serverChatHistory;
                lastMyChatSent = chatMessage;
            } else {
                if (globalChatHistory.indexOf(daySeparator) == -1) globalChatHistory += daySeparator;
                globalChatHistory += formattedMsg;
                var lines = globalChatHistory.split("\n");
                if (lines.length > 55) {
                    globalChatHistory = lines.slice(lines.length - 55).join("\n");
                }
                chatLogText.text = globalChatHistory;
                
                // Upload immediately
                var encoded = StringTools.urlEncode(globalChatHistory);
                Multiplayer.setData("DarksCollection_GlobalChat", encoded, null);
            }
            
            chatMessage = "";
            return;
        }

        if (typeCooldown > 0) {
            typeCooldown -= FlxG.elapsed;
            return;
        }

        if (FlxG.keys.justPressed.BACKSPACE) {
            if (typing == "server" && serverName.length > 0) serverName = serverName.substr(0, serverName.length - 1);
            if (typing == "chat" && chatMessage.length > 0) chatMessage = chatMessage.substr(0, chatMessage.length - 1);
            return;
        }

        var char = getTypedChar();
        if (char == null || FlxG.keys.pressed.CONTROL) return;

        if (typing == "server" && serverName.length < 20) serverName += char;
        else if (typing == "chat" && chatMessage.length < 50) chatMessage += char;

        typeCooldown = 0.05;
    }

    function getTypedChar():String {
        var key = FlxG.keys.firstJustPressed();
        if (key <= 0) return null;
        var shift = FlxG.keys.pressed.SHIFT;
        var upper = (shift != caps);
        if (key >= 65 && key <= 90) return upper ? String.fromCharCode(key).toUpperCase() : String.fromCharCode(key).toLowerCase();
        if (key >= 48 && key <= 57) return String.fromCharCode(key);
        if (key == 32) return " ";
        return null; // Simplified for speed
    }

    function pruneOldChatMessages(history:String):{history:String, changed:Bool} {
        var result:{history:String, changed:Bool} = { history: history, changed: false };
        if (history == null || history.indexOf("------- ") == -1) return result;

        var lines = history.split("\n");
        var kept:Array<String> = [];
        var sectionExpired:Bool = false;
        var nowTime = Date.now().getTime();
        var maxAgeMs:Float = 48 * 3600 * 1000;

        for (line in lines) {
            if (StringTools.startsWith(line, "------- ")) {
                var expired = true;
                var datePart = line.substr(8);
                var spaceIdx = datePart.indexOf(" ");
                if (spaceIdx != -1) datePart = datePart.substr(0, spaceIdx);

                var parts = datePart.split("/");
                if (parts.length == 3) {
                    var d = Std.parseInt(parts[0]);
                    var m = Std.parseInt(parts[1]);
                    var y = Std.parseInt(parts[2]);
                    if (d != null && m != null && y != null && y >= 2000) {
                        var sepTime = new Date(y, m - 1, d, 0, 0, 0).getTime();
                        expired = (nowTime - sepTime) > maxAgeMs;
                    }
                }

                if (expired) {
                    sectionExpired = true;
                    result.changed = true;
                    continue;
                }
                sectionExpired = false;
                kept.push(line);
                continue;
            }

            if (sectionExpired) {
                result.changed = true;
                continue;
            }
            kept.push(line);
        }

        if (result.changed) result.history = kept.join("\n");
        return result;
    }

    function updateUI():Void {
        nameText.text = serverName;
        chatInputText.text = chatMessage;

        nameBoxBorder.alpha = (typing == "server") ? 1.0 : 0.3;
        chatBoxBorder.alpha = (typing == "chat") ? 1.0 : 0.3;
        
        createBtn.visible = !Multiplayer.inMultiplayer;
        joinBtn.visible = !Multiplayer.inMultiplayer;
        
        disconnectBtn.visible = Multiplayer.inMultiplayer;
        readyBtn.visible = Multiplayer.inMultiplayer;
        songSelectedText.visible = Multiplayer.inMultiplayer;
        startBtn.visible = Multiplayer.inMultiplayer && Multiplayer.isHost;

        var statsVisible = Multiplayer.inMultiplayer;
        statsBoxBorder.visible = statsVisible;
        vsTitleText.visible = statsVisible;
        youLabelText.visible = statsVisible;
        opLabelText.visible = statsVisible;
        myColText.visible = statsVisible;
        opColText.visible = statsVisible;
    }
}

class MultiplayerButton extends flixel.group.FlxSpriteGroup {
    public var bg:flixel.FlxSprite;
    public var label:flixel.text.FlxText;
    public var onClick:Void->Void;

    public function new(x:Float, y:Float, text:String, width:Float, height:Float, onClick:Void->Void) {
        super(x, y);
        this.onClick = onClick;
        
        bg = new flixel.FlxSprite().loadGraphic(Paths.gpuBitmap("Cosmic/Play"));
        if (bg.graphic == null) {
            bg.makeGraphic(Std.int(width), Std.int(height), 0xFF555555);
        } else {
            bg.setGraphicSize(Std.int(width), Std.int(height));
            bg.updateHitbox();
        }
        add(bg);
        
        label = new flixel.text.FlxText(0, 0, width, text, 18);
        label.setFormat(Paths.font("vcr.ttf"), 18, flixel.util.FlxColor.WHITE, CENTER, OUTLINE, flixel.util.FlxColor.BLACK);
        label.y = (height - label.height) / 2;
        add(label);
    }

    override public function update(elapsed:Float) {
        super.update(elapsed);
        
        if (flixel.FlxG.mouse.overlaps(bg) && this.visible) {
            bg.alpha = 1.0;
            if (flixel.FlxG.mouse.justPressed && onClick != null) {
                flixel.FlxG.sound.play(Paths.sound('scrollMenu'));
                onClick();
            }
        } else {
            bg.alpha = 0.8;
        }
    }
}
