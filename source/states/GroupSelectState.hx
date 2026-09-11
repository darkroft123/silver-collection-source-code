package states;

import flixel.FlxState;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.FlxSprite;
import ui.FreeplayTxt;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import shaders.Shaders.GreyscaleEffect;
import shaders.Shaders.ChesslolEffect;
import flixel.math.FlxMath;
import sys.io.File;
import sys.FileSystem;
import lime.utils.Assets;
import haxe.Json;
import game.FreeplaySong;
import utilities.FiltersBG;
import game.Highscore;

class GroupSelectState extends MusicBeatState
{
    public var groupList:Array<Int>;
    public var onGroupSelected:Int->Void;
    public static var groupID:Int = 0;
    public static var groupSongs:Array<FreeplaySong> = [];

    var vortexEffect:ChesslolEffect;
    var vortexSprite:FlxSprite;
    var grpTexts:FlxTypedGroup<FreeplayTxt>;
    var blockArray:Array<FlxSprite> = [];
    var shadersArray:Array<GreyscaleEffect> = [];

    public static var curSelected:Int = 0;
    var visibleStart:Int = 0;
    inline static var VISIBLE_COUNT:Int = 3;

    public var selectedGroup:Int;

    public static var groupImages:Map<Int, String> = new Map();
    public static var groupFonts:Map<Int, String> = new Map();
    public static var groupTextSizes:Map<Int, Int> = new Map();
    public static var groupNames:Array<String>;

    public var songs:Array<FreeplaySong>;

    var groupInfoBG:FlxSprite;
    var groupInfoText:FlxText;

    var noGroupsText:FlxText;
    var hasGroups:Bool = true;

    var delta:Int = 0;

    public function new(groups:Array<Int>, names:Array<String>, onSelect:Int->Void, selectedGroup:Int = 0)
    {
        super();
        groupList = groups;
        groupNames = names;
        onGroupSelected = onSelect;
        this.selectedGroup = selectedGroup;
        visibleStart = Math.floor(selectedGroup / VISIBLE_COUNT) * VISIBLE_COUNT;
        curSelected = selectedGroup;

        if (curSelected < 0 || curSelected >= groupList.length)
            curSelected = 0;
    }

    override function create()
    {
        super.create();

        loadFreeplayData();

        visibleStart = Std.int(Math.min(visibleStart, Math.max(0, groupList.length - VISIBLE_COUNT)));
        curSelected = groupList.length > 0 ? selectedGroup % VISIBLE_COUNT : 0;
        hasGroups = groupList.length > 0;

        createBackground();
        createOverlay();

        grpTexts = new FlxTypedGroup<FreeplayTxt>();
        add(grpTexts);

        groupImages = new Map();
        loadGroupImages();

        if (!hasGroups)
        {
            createNoGroupsText();
            return;
        }

        groupID = groupList[visibleStart + curSelected];

        createGroupInfoBar();
        createVisibleGroups();
        updateVisibleGroups();
        updateGroupInfo();

        createArrow(20, "<");
        createArrow(FlxG.width - 40, ">");
    }

    function loadFreeplayData()
    {
        var path:String = #if MODDING_ALLOWED 'mods/${Options.getData("curMod")}/data/freeplay.json'; #else 'assets/data/freeplay.json'; #end

        if (FileSystem.exists(path))
        {
            var rawData:Dynamic = Json.parse(File.getContent(path));
            songs = cast rawData.songs;
            groupNames = rawData.groups;
            groupList = [];

            for (i in 0...groupNames.length)
                groupList.push(i);
        }
        else
        {
            songs = [];
            groupNames = [];
            groupList = [];
        }
    }

    function createBackground()
    {
        vortexSprite = new FlxSprite(0, 0);
        vortexSprite.makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
        vortexEffect = new ChesslolEffect();
        vortexSprite.shader = vortexEffect.shader;
        add(vortexSprite);
    }

    function createOverlay()
    {
        var black = new FlxSprite(0, 0);
        black.makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
        black.alpha = 0.7;
        add(black);

        if (hasGroups)
        {
            var filter = FiltersBG.makeBackground(true, "Filter1");
            if (filter != null)
                add(filter);
        }
    }

    function createNoGroupsText()
    {
        noGroupsText = new FlxText(0, 0, FlxG.width, "NO EXISTE GROUPS", 64);
        noGroupsText.setFormat(Paths.font("Ethnocentric-Regular.otf"), 64, FlxColor.WHITE, "center");
        noGroupsText.borderStyle = OUTLINE;
        noGroupsText.borderColor = FlxColor.BLACK;
        noGroupsText.borderSize = 4;
        noGroupsText.screenCenter();
        add(noGroupsText);
    }

    function createGroupInfoBar()
    {
        groupInfoBG = new FlxSprite(0, FlxG.height - 80);
        groupInfoBG.makeGraphic(FlxG.width, 80, FlxColor.BLACK);
        groupInfoBG.alpha = 0.8;
        add(groupInfoBG);

        groupInfoText = new FlxText(0, FlxG.height - 60, FlxG.width, "", 24);
        groupInfoText.setFormat("Ethnocentric-Regular.otf", 28, FlxColor.CYAN, "center");
        add(groupInfoText);
    }

    function createArrow(x:Float, symbol:String):FlxText
    {
        var arrow = new FlxText(x, FlxG.height / 2 - 20, 0, symbol, 64);
        arrow.setFormat(Paths.font("Ethnocentric-Regular.otf"), 64, FlxColor.WHITE, CENTER);
        arrow.borderStyle = OUTLINE;
        arrow.borderColor = FlxColor.BLACK;
        arrow.borderSize = 3;
        add(arrow);
        return arrow;
    }

    function calculateGroupProgress():{totalSongs:Int, clearedSongs:Int, totalDifficulties:Int, clearedDifficulties:Int}
    {
        var totalSongs = 0;
        var clearedSongs = 0;
        var totalDifficulties = 0;
        var clearedDifficulties = 0;

        for (song in songs)
        {
            var gID = song.group != null ? song.group : 0;
            if (gID != groupID)
                continue;

            totalSongs++;

            var hasScore = false;
            var diffs = (song.difficulties != null && song.difficulties.length > 0)
                ? song.difficulties
                : ["easy", "normal", "hard"];

            totalDifficulties += diffs.length;

            for (diff in diffs)
            {
                if (diff == null || diff.trim() == "")
                    continue;

                var score = Highscore.getScore(song.name, diff.toLowerCase());
                if (score > 0)
                {
                    clearedDifficulties++;
                    hasScore = true;
                }
            }

            if (hasScore)
                clearedSongs++;
        }

        return {totalSongs: totalSongs, clearedSongs: clearedSongs, totalDifficulties: totalDifficulties, clearedDifficulties: clearedDifficulties};
    }

    function updateGroupInfo()
    {
        var progress = calculateGroupProgress();

        var percent:Int = 0;
        if (progress.totalDifficulties > 0)
            percent = Std.int((progress.clearedDifficulties / progress.totalDifficulties) * 100);

        groupInfoText.text = 'Songs: ${progress.clearedSongs}/${progress.totalSongs}  -  Difficulties: ${progress.clearedDifficulties}/${progress.totalDifficulties} - Progress : $percent%';
        groupInfoText.updateHitbox();

        var paddingY = 20;
        var targetHeight = groupInfoText.height + paddingY;

        groupInfoBG.scale.y = targetHeight / groupInfoBG.frameHeight;
        groupInfoBG.updateHitbox();
        groupInfoBG.y = FlxG.height - targetHeight;
        groupInfoText.y = groupInfoBG.y + (targetHeight - groupInfoText.height) / 2;
    }

    function loadGroupImages()
    {
        var filePath = #if MODDING_ALLOWED 'mods/${utilities.Options.getData("curMod")}/images/groupimages/groupimages.txt'; #else 'assets/images/groupimages/groupimages.txt'; #end
        if (!sys.FileSystem.exists(filePath))
            filePath = 'assets/images/groupimages/groupimages.txt';

        if (!sys.FileSystem.exists(filePath))
            return;

        for (line in sys.io.File.getContent(filePath).split("\n"))
        {
            var parts = line.split(":");
            if (parts.length < 1)
                continue;

            var id = Std.parseInt(parts[0].trim());
            if (id == null)
                continue;

            if (parts.length > 1 && parts[1].trim() != "")
                groupImages.set(id, parts[1].trim());

            if (parts.length > 2 && parts[2].trim() != "")
                groupFonts.set(id, parts[2].trim());

            if (parts.length > 3 && parts[3].trim() != "")
            {
                var size = Std.parseInt(parts[3].trim());
                if (size != null)
                    groupTextSizes.set(id, size);
            }
        }
    }

    function getBlockLayout(i:Int, yBase:Float):{x:Float, y:Float, width:Int, height:Int}
    {
        var spacing = FlxG.width / 3.5;
        var centerX = FlxG.width / 2;
        var width = Std.int(FlxG.width / 3.5);
        var height = Std.int(FlxG.height * 0.75);
        var trueSpacing = spacing + (width * 0.15);
        var offsetFromCenter = (i - Math.floor(VISIBLE_COUNT / 2)) * trueSpacing;
        var x = centerX + offsetFromCenter - (width / 2);
        var y = yBase - (height / 2);
        return {x: x, y: y, width: width, height: height};
    }

    function createVisibleGroups()
    {
        for (i in 0...VISIBLE_COUNT)
        {
            var layout = getBlockLayout(i, FlxG.height / 2 - 150);
            var width = layout.width;
            var height = layout.height;
            var x = layout.x;
            var y = layout.y;

            var block = new FlxSprite(x, y);
            block.makeGraphic(width, height, FlxColor.CYAN);
            block.scrollFactor.set();
            block.antialiasing = true;

            var shader = new GreyscaleEffect();
            shader.radius = 0.2;
            shader.borderSize = 0.01;
            shader.smoothness = 0.002;
            shader.bordersEnabled = true;
            shader.strength = 1;
            block.shader = shader.shader;

            insert(members.indexOf(groupInfoBG), block);

            blockArray.push(block);
            shadersArray.push(shader);

            var label = new FreeplayTxt(0, 0, "", true, false);
            label.alignment = "center";
            label.size = 56;
            insert(members.indexOf(block) + 2, label);
            grpTexts.add(label);
        }
    }

    function updateVisibleGroups()
    {
        for (i in 0...VISIBLE_COUNT)
        {
            var block = blockArray[i];
            var shader = (i < shadersArray.length) ? shadersArray[i] : null;
            var label = cast(grpTexts.members[i], FreeplayTxt);
            var realIndex = visibleStart + i;

            if (realIndex >= groupList.length)
            {
                block.visible = false;
                if (label != null) label.visible = false;
                continue;
            }

            block.visible = true;
            if (label != null) label.visible = true;

            var localGroupID = groupList[realIndex];
            var layout = getBlockLayout(i, FlxG.height / 2 - 150);
            var width = layout.width;
            var height = layout.height;
            var x = layout.x;
            var y = layout.y;

            var img = null;
            if (groupImages.exists(localGroupID))
            {
                img = Paths.gpuBitmap("groupimages/" + groupImages.get(localGroupID));
            }

            if (img != null)
            {
                block.loadGraphic(img);
                block.setGraphicSize(width, height);
            }
            else
            {
                block.makeGraphic(width, height, FlxColor.CYAN);
            }

            block.updateHitbox();
            block.x = x;
            block.y = y;

            if (shader != null)
            {
                shader.strength = (i == curSelected) ? 0 : 1;
            }

            if (label != null)
            {
                var fontName = groupFonts.exists(localGroupID) ? groupFonts.get(localGroupID) : "freeplayTxt.ttf";
                var labelText = (localGroupID >= 0 && localGroupID < groupNames.length) ? groupNames[localGroupID] : Std.string(localGroupID);

                label.font = Paths.font(fontName);
                label.text = labelText;
                label.updateHitbox();
                label.x = x + width / 2 - label.width / 2;
                label.y = y - 90;
            }
        }
    }

    function changeSelection(change:Int)
    {
        var total = groupList.length;
        var absoluteIndex = visibleStart + curSelected + change;

        if (absoluteIndex < 0)
            absoluteIndex = total - 1;
        else if (absoluteIndex >= total)
            absoluteIndex = 0;

        visibleStart = Std.int(Math.floor(absoluteIndex / VISIBLE_COUNT) * VISIBLE_COUNT);
        curSelected = absoluteIndex % VISIBLE_COUNT;

        groupID = groupList[absoluteIndex];
        updateVisibleGroups();
        updateGroupInfo();

        FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
    }

    function updateBlocks()
    {
        var spacing = FlxG.width / 3.5;
        var centerX = FlxG.width / 2;
        var baseWidth = Std.int(FlxG.width / 3.5);
        var scaleUp = 1.15;
        var yBase = FlxG.height / 2 + 20;

        for (i in 0...blockArray.length)
        {
            var block = blockArray[i];
            var shader = (i < shadersArray.length) ? shadersArray[i] : null;
            var isSelected = i == curSelected;
            var targetScale = isSelected ? scaleUp : 1.0;

            var newScale = FlxMath.lerp(block.scale.x, targetScale, 0.15);
            block.scale.set(newScale, newScale);
            block.updateHitbox();

            var trueSpacing = spacing + (baseWidth * (scaleUp - 1));
            var offsetFromCenter = (i - Math.floor(blockArray.length / 2)) * trueSpacing;
            block.x = centerX + offsetFromCenter - block.width / 2;
            block.y = yBase - block.height / 2;

            if (shader != null)
            {
                shader.strength = FlxMath.lerp(shader.strength, isSelected ? 0 : 1, 0.2);
            }

            if (i < grpTexts.length)
            {
                var label = cast(grpTexts.members[i], FreeplayTxt);
                if (label != null)
                {
                    label.scale.set(newScale, newScale);
                    label.x = block.x + block.width / 2 - label.width / 2;
                    label.y = block.y - 50;
                }
            }
        }
    }

    function confirmSelection()
    {
        var selectedIndex = visibleStart + curSelected;
        if (selectedIndex >= groupList.length)
            return;

        groupID = groupList[selectedIndex];
        groupSongs = [];
        updateGroupInfo();

        for (song in songs)
        {
            var gID = song.group != null ? song.group : 0;
            if (gID == groupID)
                groupSongs.push(song);
        }

        FlxG.switchState(new FreeplayState(groupID, groupSongs));
    }

    override function update(elapsed:Float)
    {
        super.update(elapsed);
        if (vortexEffect != null)
            vortexEffect.time += elapsed;

        if (controls.BACK)
            FlxG.switchState(() -> new MainMenuState());

        if (!hasGroups)
            return;

        delta = 0;
        if (FlxG.keys.justPressed.RIGHT)
            delta = 1;
        else if (FlxG.keys.justPressed.LEFT)
            delta = -1;

        if (delta != 0)
            changeSelection(delta);

        updateBlocks();

        if (FlxG.keys.justPressed.ENTER)
            confirmSelection();
    }

    override function destroy()
    {
        blockArray = [];
        shadersArray = [];
        vortexEffect = null;
        super.destroy();
    }
}