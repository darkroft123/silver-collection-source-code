package states;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.ui.FlxButton;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import flixel.util.FlxSpriteUtil;
import utilities.GameJoltUtil;
import utilities.Options;
import utilities.DevList;
import ui.DevWatermark;

#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end

class LoginState extends MusicBeatState {

    var username:String = "";
    var token:String = "";

    var typing:String = "";

    var panel:FlxSprite;
    var title:FlxText;
    var status:FlxText;

    var userBox:FlxSprite;
    var tokenBox:FlxSprite;
    var userBoxBorder:FlxSprite;
    var tokenBoxBorder:FlxSprite;

    var userText:FlxText;
    var tokenText:FlxText;

    var userLabel:FlxText;
    var passLabel:FlxText;

    var loginBtn:FlxButton;
    var logoutBtn:FlxButton;
    var tokenBtn:FlxButton;

    var infoText:FlxText;

    var typeCooldown:Float = 0;
    var caps:Bool = false;

    var isLoggedIn:Bool = false;

    override public function create() {
        super.create();

        MusicBeatState.windowNameSuffix = "Login";

        #if DISCORD_ALLOWED
        DiscordClient.changePresence("Login Menu", null);
        #end

        FlxG.mouse.visible = true;

        var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF0D0D15);
        add(bg);

        var orb1 = new FlxSprite(-150, -150);
        orb1.makeGraphic(500, 500, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(orb1, 250, 250, 240, 0xFFFF6B35);
        orb1.alpha = 0.08;
        orb1.blend = openfl.display.BlendMode.ADD;
        add(orb1);

        var orb2 = new FlxSprite(FlxG.width - 350, FlxG.height - 350);
        orb2.makeGraphic(500, 500, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawCircle(orb2, 250, 250, 240, 0xFF00FFD2);
        orb2.alpha = 0.08;
        orb2.blend = openfl.display.BlendMode.ADD;
        add(orb2);

        panel = new FlxSprite().makeGraphic(420, 400, 0xFF161622);
        panel.screenCenter();
        add(panel);

        var panelBorder = new FlxSprite(panel.x - 1, panel.y - 1).makeGraphic(422, 402, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawRect(panelBorder, 0, 0, 422, 402, FlxColor.TRANSPARENT, {thickness: 1.5, color: FlxColor.WHITE});
        panelBorder.color = 0xFFFF6B35;
        panelBorder.alpha = 0.2;
        add(panelBorder);

        title = new FlxText(0, panel.y + 25, FlxG.width, "GAMEJOLT LOGIN", 24);
        title.alignment = "center";
        title.bold = true;
        title.color = 0xFFFF6B35;
        add(title);

        userLabel = new FlxText(panel.x + 40, panel.y + 75, 200, "USERNAME", 11);
        userLabel.color = 0xFFFF6B35;
        userLabel.bold = true;
        add(userLabel);

        userBox = new FlxSprite(panel.x + 40, panel.y + 90).makeGraphic(340, 36, 0xFF1F1F2E);
        add(userBox);

        userBoxBorder = new FlxSprite(userBox.x - 1, userBox.y - 1).makeGraphic(342, 38, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawRect(userBoxBorder, 0, 0, 342, 38, FlxColor.TRANSPARENT, {thickness: 1.5, color: FlxColor.WHITE});
        userBoxBorder.color = 0xFFFF6B35;
        userBoxBorder.alpha = 0.3;
        add(userBoxBorder);

        userText = new FlxText(userBox.x + 10, userBox.y + 9, 320, "", 13);
        userText.color = FlxColor.WHITE;
        add(userText);

        passLabel = new FlxText(panel.x + 40, panel.y + 140, 200, "TOKEN", 11);
        passLabel.color = 0xFFFF6B35;
        passLabel.bold = true;
        add(passLabel);

        tokenBox = new FlxSprite(panel.x + 40, panel.y + 155).makeGraphic(340, 36, 0xFF1F1F2E);
        add(tokenBox);

        tokenBoxBorder = new FlxSprite(tokenBox.x - 1, tokenBox.y - 1).makeGraphic(342, 38, FlxColor.TRANSPARENT);
        FlxSpriteUtil.drawRect(tokenBoxBorder, 0, 0, 342, 38, FlxColor.TRANSPARENT, {thickness: 1.5, color: FlxColor.WHITE});
        tokenBoxBorder.color = 0xFFFF6B35;
        tokenBoxBorder.alpha = 0.3;
        add(tokenBoxBorder);

        tokenText = new FlxText(tokenBox.x + 10, tokenBox.y + 9, 320, "", 13);
        tokenText.color = FlxColor.WHITE;
        add(tokenText);

        loginBtn = new FlxButton(panel.x + 40, panel.y + 210, "LOG IN", function() {
            doLogin();
        });
        loginBtn.setGraphicSize(340, 36);
        loginBtn.updateHitbox();
        loginBtn.color = 0xFF2563EB;
        loginBtn.label.color = FlxColor.WHITE;
        loginBtn.label.size = 12;
        add(loginBtn);

        tokenBtn = new FlxButton(panel.x + 40, panel.y + 255, "GET YOUR TOKEN", function() {
            FlxG.openURL("https://gamejolt.com/settings");
        });
        tokenBtn.setGraphicSize(340, 36);
        tokenBtn.updateHitbox();
        tokenBtn.color = 0xFF4B5563;
        tokenBtn.label.color = FlxColor.WHITE;
        tokenBtn.label.size = 12;
        add(tokenBtn);

        infoText = new FlxText(panel.x + 20, panel.y + 295, 380,
            "Don't have an account?\nRegister at gamejolt.com\n\nThen go to Settings > API\nto get your User Token",
            11);
        infoText.color = 0xFF888899;
        infoText.alignment = "center";
        add(infoText);

        logoutBtn = new FlxButton(panel.x + 40, panel.y + 340, "LOGOUT", function() {
            doLogout();
        });
        logoutBtn.setGraphicSize(340, 36);
        logoutBtn.updateHitbox();
        logoutBtn.color = 0xFFDC2626;
        logoutBtn.label.color = FlxColor.WHITE;
        logoutBtn.label.size = 12;
        add(logoutBtn);

        status = new FlxText(0, panel.y + 360, FlxG.width, "", 13);
        status.alignment = "center";
        status.color = FlxColor.YELLOW;
        add(status);

        if (Options.isLogged()) {
            username = Options.currentUser;
            token = Options.getSessionToken();
            isLoggedIn = true;
            if (DevList.isDevVersion() && !DevList.isCurrentUserDev(username)) {
                status.color = FlxColor.RED;
                status.text = "ACCESS DENIED: DEV BUILD RESTRICTED";
            } else {
                status.text = "Logged in as " + username;
            }
        }

        updateUI();
    }

    override public function update(elapsed:Float) {
        super.update(elapsed);

        if (FlxG.keys.justPressed.ESCAPE) {
            if (DevList.isDevVersion() && !DevList.isCurrentUserDev()) {
                status.color = FlxColor.RED;
                status.text = "ACCESS DENIED: DEV BUILD RESTRICTED";
                return;
            }
            FlxG.switchState(() -> new MainMenuState());
            return;
        }

        if (!isLoggedIn) {
            handleMouse();
            handleTyping();
        }
        updateUI();
    }

    function handleMouse():Void {
        if (FlxG.mouse.justPressed) {
            if (FlxG.mouse.overlaps(userBox)) typing = "username";
            else if (FlxG.mouse.overlaps(tokenBox)) typing = "token";
            else typing = "";
        }
    }

    function handleTyping():Void {
        if (typing == "") return;

        if (FlxG.keys.justPressed.CAPSLOCK)
            caps = !caps;

        if (FlxG.keys.pressed.CONTROL && FlxG.keys.justPressed.V) {
            var clipboard = lime.system.Clipboard.text;
            if (clipboard != null && clipboard != "") {
                clipboard = StringTools.replace(clipboard, "\n", "");
                clipboard = StringTools.replace(clipboard, "\r", "");
                if (typing == "username") {
                    username += clipboard;
                    if (username.length > 25) username = username.substr(0, 25);
                } else if (typing == "token") {
                    token += clipboard;
                    if (token.length > 50) token = token.substr(0, 50);
                }
            }
            return;
        }

        if (typeCooldown > 0) {
            typeCooldown -= FlxG.elapsed;
            return;
        }

        if (FlxG.keys.justPressed.BACKSPACE) {
            if (typing == "username" && username.length > 0)
                username = username.substr(0, username.length - 1);
            if (typing == "token" && token.length > 0)
                token = token.substr(0, token.length - 1);
            return;
        }

        var char = getTypedChar();
        if (char == null || FlxG.keys.pressed.CONTROL) return;

        if (typing == "username" && username.length < 25)
            username += char;
        else if (typing == "token" && token.length < 50)
            token += char;

        typeCooldown = 0.05;
    }

    function getTypedChar():String {
        var key = FlxG.keys.firstJustPressed();
        if (key <= 0) return null;

        var shift = FlxG.keys.pressed.SHIFT;
        var upper = (shift != caps);

        if (key >= 65 && key <= 90)
            return upper ? String.fromCharCode(key).toUpperCase() : String.fromCharCode(key).toLowerCase();

        if (key >= 48 && key <= 57)
            return shift ? switch (key) { case 48: ")"; case 49: "!"; case 50: "@";
                case 51: "#"; case 52: "$"; case 53: "%";
                case 54: "^"; case 55: "&"; case 56: "*";
                case 57: "("; default: null; } : String.fromCharCode(key);

        return switch (key) {
            case 189: shift ? "_" : "-";
            case 187: shift ? "+" : "=";
            case 190: shift ? ">" : ".";
            case 188: shift ? "<" : ",";
            case 186: shift ? ":" : ";";
            case 222: shift ? "\"" : "'";
            case 191: shift ? "?" : "/";
            case 220: shift ? "|" : "\\";
            case 219: shift ? "{" : "[";
            case 221: shift ? "}" : "]";
            case 192: shift ? "~" : "`";
            case 32: " ";
            default: null;
        }
    }

    function updateUI():Void {
        userText.text = username;
        tokenText.text = token;

        if (isLoggedIn) {
            title.text = "SESSION ACTIVE";
            title.color = 0xFF10B981;
            loginBtn.visible = false;
            tokenBtn.visible = false;
            infoText.visible = false;
            logoutBtn.visible = true;
            userBox.alpha = 0.5;
            tokenBox.alpha = 0.5;
        } else {
            title.text = "GAMEJOLT LOGIN";
            title.color = 0xFFFF6B35;
            loginBtn.visible = true;
            tokenBtn.visible = true;
            infoText.visible = true;
            logoutBtn.visible = false;
            userBox.alpha = 1;
            tokenBox.alpha = 1;
        }

        userBoxBorder.color = (typing == "username") ? 0xFFFF6B35 : 0xFFFF6B35;
        userBoxBorder.alpha = (typing == "username") ? 1.0 : 0.3;
        tokenBoxBorder.color = (typing == "token") ? 0xFFFF6B35 : 0xFFFF6B35;
        tokenBoxBorder.alpha = (typing == "token") ? 1.0 : 0.3;
        userBox.alpha = (typing == "username") ? 1 : 0.7;
        tokenBox.alpha = (typing == "token") ? 1 : 0.7;
    }

    function doLogin():Void {
        if (username.length < 1 || token.length < 1) {
            status.color = FlxColor.RED;
            status.text = "Enter username and token";
            return;
        }

        status.text = "Logging in...";
        loginBtn.active = false;

        GameJoltUtil.authUser(username, token, function() {
            isLoggedIn = true;
            if (DevList.isDevVersion() && !DevList.isCurrentUserDev(username)) {
                status.color = FlxColor.RED;
                status.text = "LOGIN DENIED: ACCOUNT IS NOT A REGISTERED DEV";
                loginBtn.active = true;
                return;
            }

            status.color = FlxColor.LIME;
            status.text = "LOGIN SUCCESS";

            if (DevList.isDevVersion() && DevList.isCurrentUserDev(username)) {
                DevWatermark.show(username);
            }

            FlxG.sound.play(Paths.sound("confirmMenu"));
            new FlxTimer().start(0.5, function(_) {
                FlxG.switchState(() -> new TitleState());
            });
        }, function(msg:String) {
            status.color = FlxColor.RED;
            status.text = "Login failed: " + msg;
            loginBtn.active = true;
        });
    }

    function doLogout():Void {
        GameJoltUtil.closeSessions();
        Options.clearSession();
        username = "";
        token = "";
        isLoggedIn = false;
        status.color = FlxColor.YELLOW;
        status.text = "Logged out successfully";
    }
}
