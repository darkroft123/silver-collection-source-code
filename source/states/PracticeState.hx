package states;

import flixel.FlxSprite;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import openfl.display.BlendMode;
import game.Conductor;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.group.FlxGroup.FlxTypedGroup;
import shaders.Shaders.GreyscaleEffect;
import substates.BlockedAndErrorSubState;
import utilities.Options;
import lime.utils.Assets;
import game.SongLoader;
import ui.Checkbox;
import ui.InfoBanner;

typedef PracticeDiff = {
    var name:String;
    var practices:Array<{ label:String, startTime:Float, endTime:Float }>;
}

typedef PracticeSong = {
    var name:String;
    var diffs:Array<PracticeDiff>;
}

class PracticeState extends MusicBeatState
{
    var practiceSongs:Array<PracticeSong> = [];
    static final EXPECTED_HASH:String = "9f054c0be032ec70b43fe6fa31b98c26";

    var songTexts:FlxTypedGroup<FlxText>;
    var practiceTexts:FlxTypedGroup<FlxText>;
    var diffText:FlxText;

    var curSelected:Int = 0;
    var songPage:Int = 0;
    var practiceSelected:Int = 0;
    var practicePage:Int = 0;
    var curDiff:Int = 0;

    var songVisible:Int = 8;
    var practiceVisible:Int = 4;

    var startY:Int = 160;
    var spacing:Int = 60;

    var inPractice:Bool = false;

    var greyscale:GreyscaleEffect;
    var bg:FlxSprite;
    var ajedrez:FlxBackdrop;
    var rightPanel:FlxSprite;

    var topCheckboxes:Array<Checkbox> = [];
    var topLabels:Array<String> = ["Shaders", "Disable\nScripts", "Chars and BGs"];
    var topKeys:Array<String> = ["shaders", "forceDisableScripts", "charsAndBGs"];

    var speedText:FlxText;
    var curSpeed:Float = 1.0;

    static inline var SPEED_MIN:Float = 0.25;
    static inline var SPEED_STEP:Float = 0.05;

    inline function makePanel(x:Float, y:Float, w:Int, h:Int, color:Int):FlxSprite
    {
        var s = new FlxSprite(x, y).makeGraphic(w, h, color);
        s.scrollFactor.set();
        s.shader = greyscale.shader;
        add(s);
        return s;
    }

    inline function getCurrentSong():PracticeSong
    {
        return practiceSongs[curSelected];
    }

    inline function getCurrentDiff():PracticeDiff
    {
        return practiceSongs[curSelected].diffs[curDiff];
    }

    override public function create():Void
    {
        greyscale = new GreyscaleEffect();

        FlxG.mouse.visible = true;

        bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF183C10);
        bg.scrollFactor.set();
        add(bg);

        var isWhitelistedDev:Bool = utilities.DevList.isCurrentUserDev();
        var rawJson:String = "";
        try {
            var path = #if MODDING_ALLOWED 'mods/${utilities.Options.getData("curMod")}/data/practices.json'; #else 'assets/preload/data/practices.json'; #end
            if (sys.FileSystem.exists(path)) {
                rawJson = sys.io.File.getContent(path);
            } else {
                rawJson = lime.utils.Assets.getText("assets/preload/data/practices.json");
            }

            var currentHash = haxe.crypto.Md5.encode(rawJson);
            
            if (currentHash != EXPECTED_HASH && !isWhitelistedDev) {
                FlxG.sound.play(Paths.sound("cancelMenu"));
                
                practiceSongs = [{
                    name: "MODIFIED UNAUTHORIZED",
                    diffs: [{ name: "BLOCKED", practices: [{label:"NONE", startTime:0, endTime:0}] }]
                }];

                var sub = new BlockedAndErrorSubState(
                    "NICE TRY! YOU ARE TRYING TO MODIFY THIS. ASK THE DEVS TO MAKE IT WORK FOR YOU.",
                    "ANTI CHEAT"
                );
                openSubState(sub);
            } else {
                practiceSongs = haxe.Json.parse(rawJson);
            }
        } catch(e:Dynamic) {
            trace("Error loading practices.json: " + e);
            practiceSongs = [{
                name: "ERROR LOADING DATA",
                diffs: [{ name: "ERROR", practices: [{label:"NONE", startTime:0, endTime:0}] }]
            }];
        }

        ajedrez = new FlxBackdrop(
            FlxGridOverlay.createGrid(30, 30, FlxG.width, FlxG.height, true, FlxColor.BLACK, FlxColor.WHITE)
        );
        ajedrez.blend = BlendMode.ADD;
        ajedrez.scale.set(3, 3);
        ajedrez.alpha = 0.1;
        ajedrez.velocity.set(Conductor.crochet);
        add(ajedrez);

        rightPanel = makePanel(650, -50, 500, FlxG.height + 150, 0xFF242322);
        makePanel(-120, FlxG.height - 50, FlxG.width + 150, 100, FlxColor.BLACK);

        var topPanel = makePanel(-20, -20, 600, 100, FlxColor.BLACK);

        var title = new FlxText(0, 0, topPanel.width, "PRACTICE MODE", 32);
        title.setFormat(Paths.font("Ethnocentric-Regular.otf"), 32, FlxColor.WHITE, CENTER);
        title.scrollFactor.set();
        title.x = topPanel.x + (topPanel.width - title.width) / 2;
        title.y = topPanel.y + 40;
        add(title);

        songTexts = new FlxTypedGroup<FlxText>();
        practiceTexts = new FlxTypedGroup<FlxText>();
        add(songTexts);
        add(practiceTexts);

        diffText = new FlxText(0, 0, 500, "", 28);
        diffText.setFormat(Paths.font("Ethnocentric-Regular.otf"), 28, FlxColor.WHITE, CENTER);
        diffText.scrollFactor.set();
        diffText.x = rightPanel.x;
        diffText.y = rightPanel.y + rightPanel.height - 250;
        add(diffText);

        createCheckboxes();

        speedText = new FlxText(0, 0, 500, "", 22);
        speedText.setFormat(Paths.font("Ethnocentric-Regular.otf"), 22, FlxColor.WHITE, CENTER);
        speedText.scrollFactor.set();
        speedText.x = diffText.x;
        speedText.y = diffText.y + 40;
        add(speedText);

        var infoBanner = new InfoBanner(FlxColor.BLACK, 1, 24, Paths.font("vcr.ttf"), 0xFF00FFC8);
        add(infoBanner);
        infoBanner.show([
            "UP / DOWN - SELECT PRACTICE",
            "LEFT / RIGHT - CHANGE DIFFICULTY",
            "SHIFT + LEFT / RIGHT - SCROLL SPEED",
            "ENTER - START PRACTICE",
            "ESC - BACK"
        ], 3.0);

        updateSpeedText();

        greyscale.radius = 0.035;
        greyscale.borderSize = 0.0075;
        greyscale.smoothness = 0.001;
        greyscale.bordersEnabled = true;
        greyscale.update(0);

        rebuildSongs();
        rebuildPractices();

        super.create();
    }

    function createCheckboxes():Void
    {
        var topY = diffText.y - 500;
        var spacingX = 250;

        for (i in 0...topLabels.length - 1)
        {
            var txt = new FlxText(rightPanel.x + 20 + i * spacingX, topY, 300, topLabels[i]);
            txt.setFormat(Paths.font("Ethnocentric-Regular.otf"), 26, FlxColor.WHITE, LEFT);
            txt.scrollFactor.set();
            add(txt);

            var cb = new Checkbox(txt);
            
            cb.manualOffsetX = 150; 
            cb.checked = Options.getData(topKeys[i]);
            cb.setGraphicSize(Std.int(cb.width * 0.5));
            cb.updateHitbox();
            add(cb);

            topCheckboxes.push(cb);
        }

        var lastIndex = topLabels.length - 1;
        var bottomY = rightPanel.y + 200;

        var txt = new FlxText(rightPanel.x + 70, bottomY, 400, topLabels[lastIndex]);
        txt.setFormat(Paths.font("Ethnocentric-Regular.otf"), 26, FlxColor.WHITE, LEFT);
        txt.scrollFactor.set();
        add(txt);

        var cb = new Checkbox(txt);
        cb.useDefaultOffset = false;
        cb.manualOffsetX = -80; 
        cb.checked = Options.getData(topKeys[lastIndex]);
        cb.setGraphicSize(Std.int(cb.width * 0.5));
        cb.updateHitbox();
        add(cb);

        topCheckboxes.push(cb);
    }

    function rebuildSongs():Void
    {
        songTexts.clear();

        for (i in 0...songVisible)
        {
            var idx = songPage + i;
            if (idx >= practiceSongs.length)
                break;

            var t = new FlxText(50, startY + i * spacing, 600, practiceSongs[idx].name, 36);
            t.setFormat(Paths.font("Ethnocentric-Regular.otf"), 36, FlxColor.BLACK, LEFT);
            t.scrollFactor.set();
            t.ID = idx;
            songTexts.add(t);
        }

        updateSongs();
    }

    function rebuildPractices():Void
    {
        practiceTexts.clear();

        var diff = getCurrentDiff();
        var list = diff.practices;
        var totalH = practiceVisible * spacing;
        var baseY = rightPanel.y + (rightPanel.height - totalH) / 2 - 40;

        for (i in 0...practiceVisible)
        {
            var idx = practicePage + i;
            if (idx >= list.length)
                break;

            var t = new FlxText(rightPanel.x, baseY + i * spacing, rightPanel.width, list[idx].label, 32);
            t.setFormat(Paths.font("Ethnocentric-Regular.otf"), 32, FlxColor.BLACK, CENTER);
            t.scrollFactor.set();
            t.ID = idx;
            practiceTexts.add(t);
        }

        diffText.text = "< " + diff.name + " >";
        updatePractices();
    }

    function updateSongs():Void
    {
        for (t in songTexts.members)
        {
            if (t != null)
                t.color = (!inPractice && t.ID == curSelected) ? FlxColor.WHITE : FlxColor.BLACK;
        }
    }

    function updateSpeedText():Void
    {
        curSpeed = Math.round(curSpeed * 100) / 100;
        speedText.text = "SCROLL SPEED : " + curSpeed;
    }

    function updatePractices():Void
    {
        for (t in practiceTexts.members)
        {
            if (t != null)
                t.color = (inPractice && t.ID == practiceSelected) ? FlxColor.WHITE : FlxColor.BLACK;
        }
    }

    function moveSongs(dir:Int):Void
    {
        curSelected += dir;

        if (curSelected < 0)
            curSelected = practiceSongs.length - 1;
        else if (curSelected >= practiceSongs.length)
            curSelected = 0;

        songPage = Std.int(curSelected / songVisible) * songVisible;
        curDiff = 0;
        practiceSelected = 0;
        practicePage = 0;

        rebuildSongs();
        rebuildPractices();
        FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
    }

    function movePractices(dir:Int):Void
    {
        var list = getCurrentDiff().practices;
        practiceSelected += dir;

        if (practiceSelected < 0)
            practiceSelected = list.length - 1;
        else if (practiceSelected >= list.length)
            practiceSelected = 0;

        practicePage = Std.int(practiceSelected / practiceVisible) * practiceVisible;

        rebuildPractices();
        FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
    }

    function moveDiff(dir:Int):Void
    {
        var diffs = getCurrentSong().diffs;
        if (diffs.length <= 1)
            return;

        curDiff += dir;

        if (curDiff < 0)
            curDiff = diffs.length - 1;
        else if (curDiff >= diffs.length)
            curDiff = 0;

        practiceSelected = 0;
        practicePage = 0;

        rebuildPractices();
        FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
    }

    function chartExists(songName:String, diff:String, ?mix:String):Bool
    {
        var path = SongLoader.getPath(diff, songName, mix);
        return Assets.exists(path);
    }

    function syncCheckboxOptions():Void
    {
        for (i in 0...topCheckboxes.length)
        {
            var cb = topCheckboxes[i];
            var key = topKeys[i];

            if (cb.checked != Options.getData(key))
                Options.setData(cb.checked, key);
        }
    }

    function startPractice():Void
    {
        var song = getCurrentSong();
        var diff = getCurrentDiff();
        var practice = diff.practices[practiceSelected];

        var isWhitelistedDev:Bool = utilities.DevList.isCurrentUserDev();
        if (!isWhitelistedDev && ui.BlockedSongComponent.authoritativeBlockedSongs.contains(song.name.toLowerCase())) {
            openSubState(new substates.BlockedAndErrorSubState(
                "NICE TRY! " + song.name.toUpperCase() + " is currently blocked.",
                "Leather Engine Anti-Bypass"
            ));
            FlxG.sound.play(Paths.sound("cancelMenu"));
            return;
        }

        if (!chartExists(song.name, diff.name))
        {
            if (!Options.getData("autoOpenCharter"))
            {
                openSubState(new BlockedAndErrorSubState(
                    song.name.toLowerCase() + " (" + diff.name.toUpperCase() + ") doesn't seem to exist!",
                    "Leather Engine's No Crash, We Help Fix Stuff Tool"
                ));
            }

            FlxG.sound.play(Paths.sound("cancelMenu"));
            return;
        }

        PlayState.songMultiplier = curSpeed;
        PlayState.SONG = SongLoader.loadFromJson(diff.name, song.name.toLowerCase());
        PlayState.isStoryMode = false;
        PlayState.storyDifficultyStr = diff.name.toUpperCase();
        PlayState.loadChartEvents = true;
        PlayState.practiceMode = true;
        PlayState.practiceStartTime = practice.startTime;
        PlayState.practiceEndTime = practice.endTime;
        PlayState.startOnTime = practice.startTime;

        LoadingState.loadAndSwitchState(() -> new PlayState());
    }

    override public function update(elapsed:Float):Void
    {
        super.update(elapsed);

        if (!inPractice)
        {
            if (FlxG.keys.justPressed.UP)
                moveSongs(-1);

            if (FlxG.keys.justPressed.DOWN)
                moveSongs(1);

            if (FlxG.keys.justPressed.ENTER)
            {
                inPractice = true;
                FlxG.sound.play(Paths.sound("confirmMenu"));
            }

            if (controls.BACK)
                FlxG.switchState(new MainMenuState());

            return;
        }

        if (FlxG.keys.justPressed.UP)
            movePractices(-1);

        if (FlxG.keys.justPressed.DOWN)
            movePractices(1);

        if (FlxG.keys.pressed.SHIFT)
        {
            if (FlxG.keys.justPressed.LEFT)
            {
                curSpeed = Math.max(SPEED_MIN, curSpeed - SPEED_STEP);
                updateSpeedText();
                FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
            }

            if (FlxG.keys.justPressed.RIGHT)
            {
                curSpeed += SPEED_STEP;
                updateSpeedText();
                FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
            }
        }
        else
        {
            if (FlxG.keys.justPressed.LEFT)
                moveDiff(-1);

            if (FlxG.keys.justPressed.RIGHT)
                moveDiff(1);
        }

        if (FlxG.keys.justPressed.ENTER)
            startPractice();

        syncCheckboxOptions();

        if (controls.BACK)
        {
            inPractice = false;
            FlxG.sound.play(Paths.sound("cancelMenu"));
        }
    }
}