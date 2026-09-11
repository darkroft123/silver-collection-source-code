package states;

import ui.Alphabet;
import flixel.math.FlxMath;
import game.Conductor;
import flixel.FlxObject;
#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end
import shaders.Shaders.GreyscaleEffect;
import flixel.util.FlxColor;
import flixel.text.FlxText;
import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import utilities.Options;
import game.Highscore;
import Popup.AwardPopup;
import flixel.FlxG;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

typedef Award = {
    var name:String;
    var desc:String;
    var saveData:String;
    var ?awardImage:Null<String>;
    var ?gameJoltId:Null<Int>;
}

class AwardManager {
    public static final awards:Array<Award> = [
        //godmodes or songs longs
        {name: "Rejected VIP", desc: "Clear Rejected VIP", saveData: "beat_rejected vip", awardImage: "RejectedVIP"},
        {name: "PURGATORY TRIPLE GOD", desc: "Clear Purgatory Imposible", saveData: "beat_purgatory imposible", awardImage: "Purgatory"},
        {name: "MULTIVERSE", desc: "Clear Multiverse Destination", saveData: "beat_multiverse destination", awardImage: "Multiverse"},
        {name: "DIVINE PARADOX?!?", desc: "Clear Divine Paradox God Mode", saveData: "beat_divine paradox", awardImage: "Divine"},
        {name: "AKWR V3", desc: "Clear AKWR FD God Mode", saveData: "beat_ak and wr fd", awardImage: "AKWR"},
        {name: "FD SIGMA", desc: "Clear Evolved Final Destination", saveData: "beat_evolved final destination end mix", awardImage: "Evolved"},
        {name: "UI OMG", desc: "Clear Unlimited Instinct Infinite Mode", saveData: "beat_unlimited instinct", awardImage: "UI"},
        //composers
        {name: "Antarkh", desc: "Clear All Antarkh Songs", saveData: "beat_harsh reality", awardImage: "Antarkh"},
        {name: "Armando", desc: "Clear All Armando The Anima Songs", saveData: "beat_god fury", awardImage: "Armando"},
        {name: "Aura", desc: "Clear All Kat Songs", saveData: "beat_hell usurper,beat_irreverence", awardImage: "Aura"},
        {name: "Bruhitscc", desc: "Clear All Bruhitscc Songs", saveData: "beat_galaxy demons", awardImage: "Bruhhit"},
        {name: "Dex", desc: "Clear All Dex Songs", saveData: "beat_limitless remake,beat_final stand remix", awardImage: "Dex"},
        {name: "Dredre", desc: "Clear All Dredre Songs", saveData: "beat_vc intervention,beat_vc haven", awardImage: "Dredre"},
        {name: "Feak", desc: "Clear All Feak Songs", saveData: "beat_haven,beat_divine paradox,beat_trip", awardImage: "Feak"},
        {name: "FerX", desc: "Clear All FerX Songs", saveData: "beat_reconciled", awardImage: "Ferx"},
        {name: "Goofy", desc: "Clear All Goofy Goobert Songs", saveData: "beat_ds final destination", awardImage: "Goofy"},
        {name: "Invalid", desc: "Clear All Invalid Bruh Songs", saveData: "beat_dance party,beat_alarmiing,beat_priimunus,beat_mattpurgation", awardImage: "Invalid"},
        {name: "Paper", desc: "Clear All Paper Songs", saveData: "beat_veteran,beat_warriors,beat_old vc sporting,beat_king hit ps,beat_alter ego ps,beat_rejected ps,beat_final destination ps,beat_ak and wr fd", awardImage: "paper"},
        {name: "Ivano", desc: "Clear All Ivano Drako Songs", saveData: "beat_vc veteran,beat_fs rejected", awardImage: "Ivano"},
        {name: "Leader", desc: "Clear All Leader Songs", saveData: "beat_super saiyan 3", awardImage: "Leader"},
        {name: "LordNudes", desc: "Clear All Lordv***d Songs", saveData: "beat_rejected vip,beat_wastelands,beat_zagreus,beat_remazed,beat_pandemonium,beat_defamation of reality,beat_final timeout,beat_radical showdown,beat_tko vip,beat_alter ego vip,beat_vc champion,beat_vc last combat,beat_vc disadvantage,beat_total bravery,beat_vc rejected,beat_vc cosmic memories,beat_vc galactic storm", awardImage: "Rejected"},
        {name: "LumiOff", desc: "Clear All LumiOff Songs", saveData: "beat_evolved destination end mix,beat_final destination,beat_unlimited instinct,beat_godified destruction double god,beat_andromeda devourer,beat_vc ultra instinct tomz,beat_vs final destination,beat_cheater suffering", awardImage: "Lumi"},
        {name: "Nerdy", desc: "Clear All Nerdy Songs", saveData: "beat_galactic conqueror,beat_mystery terrors", awardImage: "Nerdy"},
        {name: "NK", desc: "Clear All NK Songs", saveData: "beat_final round,beat_final boss,beat_wind up,beat_haxchi", awardImage: "NK"},
        {name: "OmarJotaro", desc: "Clear All OmarJotaro Songs", saveData: "beat_god mode instinct", awardImage: "Omar"},
        {name: "Dodo", desc: "Clear All Real Dodo Songs", saveData: "beat_frenetic,beat_cleverness,beat_gunpowder,beat_vc harsh reality,beat_vc eruption,beat_vc kaioken,beat_vc dojo,beat_vc blast,beat_vc astral calamity,beat_vc mild mania,beat_vc ahp", awardImage: "Dodo"},
        {name: "Rev", desc: "Clear All Revilo Songs", saveData: "beat_rev sporting,beat_fight it up,beat_rev ballin,beat_calamiity", awardImage: "Rev"},
        {name: "Scratch", desc: "Clear All Scratch Songs", saveData: "beat_unleashed", awardImage: "Scratch"},
        {name: "ShaggyFan23", desc: "Clear All ShaggyFan23 Songs", saveData: "beat_spiral dismay", awardImage: "23"},
        {name: "Simpie", desc: "Clear All Simpie Songs", saveData: "beat_zeniith,beat_vc cosmic truth,beat_sedate,beat_above and beyond", awardImage: "Simpie"},
        {name: "Tbizzle", desc: "Clear All TB Songs", saveData: "beat_colsfoot catastrophe,beat_final mashup destination,beat_hyper destination 3,beat_hyper destination x,beat_immortaly hatred,beat_mighty gods,beat_universe invaders", awardImage: "TB"},
        {name: "TheViDuelty", desc: "Clear All TheViDuelty Songs", saveData: "beat_sxm target practice,beat_sxm synergy,beat_multiverse destination", awardImage: "TVD"},
        {name: "Tomz", desc: "Clear All Tomz Songs", saveData: "beat_game over", awardImage: "Tomz"},
        {name: "Delta", desc: "Clear All Delta Songs", saveData: "beat_your personal hell,beat_hatarii,beat_last resort,beat_final destination moai", awardImage: "Delta"},
        {name: "EXTRAS?!?", desc: "Clear All Extras Songs", saveData: "beat_vc final destination,beat_ayuda no puedo parar de escuchar esta parte", awardImage: "Extras"},
        // logos clears
        {name: "VC Clears", desc: "Clear All Voiid Chronicles Songs", saveData: "beat_vc final destination,beat_vc rejected,beat_vc cosmic memories,beat_vc galactic storm,beat_vc disadvantage,beat_vc champion,beat_vc last combat,beat_alter ego vip,beat_tko vip,beat_radical showdown,beat_defamation of reality,beat_rejected vip,beat_vc veteran,beat_old vc sporting,beat_mattpurgation,beat_wastelands", awardImage: "VC"},
        {name: "PS Clears", desc: "Clear All Paper Stories Songs", saveData: "beat_king hit ps,beat_alter ego ps,beat_rejected ps,beat_final destination ps", awardImage: "PS"},
        {name: "Rev Clears", desc: "Clear Rev Mixed Songs", saveData: "beat_rev sporting,beat_fight it up,beat_rev ballin", awardImage: "Rev"},
        {name: "Corruption Clears", desc: "Clear Corruption Reborn Songs", saveData: "beat_alarmiing,beat_haxchi,beat_your personal hell,beat_zeniith,beat_calamiity,beat_hatarii,beat_last resort", awardImage: "CR"},
        {name: "Shaggy's Story", desc: "Clear Shaggys's Story Songs", saveData: "beat_vc eruption,beat_vc kaioken,beat_vc dojo,beat_vc blast,beat_vc astral calamity,beat_vc mild mania,beat_vc ahp", awardImage: "ShaggyVC"},
        // fcs
        {name: "Mattpurgation FC", desc: "", saveData: "fc_mattpurgation", awardImage: "GodMatt"},
        {name: "Godly Rejected FC", desc: "", saveData: "fc_vc rejected", awardImage: "Rejected"},
        {name: "Rejected UNT0LD FC", desc: "", saveData: "fc_rejected ps", awardImage: "Unt0ld"},
        {name: "FS Rejected FC", desc: "", saveData: "fc_fs rejected", awardImage: "FS Rejected"},
        {name: "The Best FD", desc: "Make FC VC Final Destination", saveData: "fc_vc final destination", awardImage: "fdgodvip"},
        {name: "Rejected VIP PROS", desc: "Make FC Rejected VIP", saveData: "fc_rejected vip", awardImage: "RejectedVIP"},
        {name: "Alter Ego VIP PROS", desc: "Make FC Alter Ego VIP", saveData: "fc_alter ego vip", awardImage: "Wiik2"},
        {name: "TKO VIP PROS", desc: "Make FC TKO VIP", saveData: "fc_tko vip", awardImage: "Wiik3"}
    ];

    public static function getSaveKey(award:Award):String
    {
        if (Options.isLogged()) {
            return "award_" + Options.currentUser + "_" + award.name;
        }
        return "award_" + award.name;
    }

    static inline function unlockAward(award:Award):Void
    {
        Options.setData(true, getSaveKey(award), "progress");
        if (award.gameJoltId != null) {
            utilities.GameJoltUtil.addTrophy(award.gameJoltId, function() {
                trace("Trophy " + award.gameJoltId + " added successfully!");
            }, function(msg) {
                trace("Failed to add trophy: " + msg);
            });
        }
        Main.popupManager.addPopup(new AwardPopup(6, 360, 90, award));
    }

    static function requirementsMet(award:Award):Bool
    {
        for (s in award.saveData.split(","))
        {
            if (!isRequirementMet(s.trim()))
                return false;
        }
        return true;
    }

    public static function isRequirementMet(req:String):Bool
    {
        req = req.toLowerCase();

        if (StringTools.startsWith(req, "beat_"))
            return Highscore.isSongBeaten(req.substr(5));

        if (StringTools.startsWith(req, "fc_"))
        {
            var songKey = req.substr(3);
            return Highscore.getMisses(songKey, "", true) == 0;
        }

        return false;
    }

    public static function onBeatSong(instance:PlayState)
    {
        if (!PlayState.SONG.validScore)
            return;

        onUnlock("beat_" + PlayState.SONG.song.toLowerCase());

        if (instance.misses == 0)
            onUnlock("fc_" + PlayState.SONG.song.toLowerCase());

        checkMultiClears(instance);
    }

    public static function checkMultiClears(instance:PlayState)
    {
        for (award in awards)
        {
            if (award.saveData.indexOf(",") == -1)
                continue;

            if (requirementsMet(award) && !isUnlocked(award))
                unlockAward(award);
        }
    }

    public static function getAwardFromSaveDataString(saveStr:String):Award
    {
        saveStr = saveStr.toLowerCase();

        for (award in awards)
        {
            for (part in award.saveData.split(","))
            {
                if (part.trim().toLowerCase() == saveStr)
                    return award;
            }
        }

        return null;
    }

    public static inline function getAwardImageName(award:Award):String
    {
        return award != null && award.awardImage != null ? award.awardImage : "default";
    }

    public static function onUnlock(saveStr:String)
    {
        var award = getAwardFromSaveDataString(saveStr);

        if (award == null || isUnlocked(award))
            return;

        if (requirementsMet(award))
            unlockAward(award);
    }

    public static function isUnlocked(award:Award):Bool
    {
        return award != null && Options.getData(getSaveKey(award), "progress") != null;
    }

    public static function isAllUnlocked():Bool
    {
        for (award in awards)
        {
            if (!isUnlocked(award))
                return false;
        }

        return true;
    }
}

class AwardDisplay extends FlxTypedSpriteGroup<FlxSprite>
{
    public var award:Award;
    public var isUnlocked:Bool = false;
    
    var outerBorder:FlxSprite;
    var innerBorder:FlxSprite;
    var box:FlxSprite;

    var imgOuter:FlxSprite;
    var imgInner:FlxSprite;
    
    var spriteImage:FlxSprite;
    var nameText:FlxText;
    var descText:FlxText;
    var statusText:FlxText;

    public function new(award:Award, w:Int = 460, h:Int = 120)
    {
        super();
        this.award = award;
        this.isUnlocked = AwardManager.isUnlocked(award);

        // UI Card Frame following Leaderboard's makeBox layered panels
        var borderC = isUnlocked ? 0xFF00FFD2 : 0xFF4B5563; // Unlocked: Cyber Cyan, Locked: Dark Grey
        outerBorder = new FlxSprite(-3, -3).makeGraphic(w + 6, h + 6, borderC);
        outerBorder.alpha = 0.3;
        add(outerBorder);

        innerBorder = new FlxSprite(-1, -1).makeGraphic(w + 2, h + 2, 0xFF120024);
        innerBorder.alpha = 0.8;
        add(innerBorder);

        box = new FlxSprite(0, 0).makeGraphic(w, h, 0xFF0A0A10);
        box.alpha = 0.9;
        add(box);

        var iconSize = 90;
        var iconX = 15;
        var iconY = 15;

        // Image frames
        imgOuter = new FlxSprite(iconX - 2, iconY - 2).makeGraphic(iconSize + 4, iconSize + 4, borderC);
        imgOuter.alpha = 0.35;
        add(imgOuter);

        imgInner = new FlxSprite(iconX - 1, iconY - 1).makeGraphic(iconSize + 2, iconSize + 2, 0xFF120024);
        imgInner.alpha = 0.8;
        add(imgInner);

        // Sprite Image
        var imagePath = Paths.gpuBitmap("awards/" + AwardManager.getAwardImageName(award));
        if (!lime.utils.Assets.exists(imagePath))
            imagePath = Paths.gpuBitmap("awards/default");

        spriteImage = new FlxSprite(iconX, iconY);
        spriteImage.loadGraphic(imagePath);
        spriteImage.setGraphicSize(iconSize, iconSize);
        spriteImage.updateHitbox();
        spriteImage.antialiasing = true;
        add(spriteImage);

        // Typography utilizing Ethnocentric-Regular.otf font style
        var fontPath = "Ethnocentric-Regular.otf";
        
        nameText = new FlxText(iconX + iconSize + 15, iconY + 5, w - iconSize - 45, award.name);
        nameText.setFormat(fontPath, 16, FlxColor.WHITE, LEFT, flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        add(nameText);

        var description = award.desc == "" ? "SECRET ACHIEVEMENT" : award.desc.toUpperCase();
        descText = new FlxText(iconX + iconSize + 15, iconY + 35, w - iconSize - 45, description);
        descText.setFormat(fontPath, 11, 0xFF888899, LEFT, flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        add(descText);

        // Status text on the top right
        statusText = new FlxText(w - 110, 10, 100, isUnlocked ? "CLEARED" : "LOCKED");
        statusText.setFormat(fontPath, 10, isUnlocked ? 0xFF00FFD2 : 0xFFEF4444, RIGHT, flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        add(statusText);

        if (!isUnlocked)
        {
            var grey = new GreyscaleEffect();
            grey.strength = 1.0;
            grey.update(0);
            spriteImage.shader = grey.shader;
            nameText.color = 0xFF888899;
        }
    }

    public function setHover(hovered:Bool)
    {
        if (hovered)
        {
            box.color = 0xFF12121D; // Slightly lighter midnight backing
            outerBorder.alpha = 0.65; // Glow intensity increase
            outerBorder.color = isUnlocked ? 0xFF00FFD2 : 0xFF888899;
            imgOuter.alpha = 0.7;
            imgOuter.color = isUnlocked ? 0xFF00FFD2 : 0xFF888899;
        }
        else
        {
            box.color = 0xFFFFFFFF; // Reset color filters
            outerBorder.alpha = 0.3;
            outerBorder.color = isUnlocked ? 0xFF00FFD2 : 0xFF4B5563;
            imgOuter.alpha = 0.35;
            imgOuter.color = isUnlocked ? 0xFF00FFD2 : 0xFF4B5563;
        }
    }
}

class AwardsState extends MusicBeatState
{
    var awardDisplays:Array<AwardDisplay> = [];
    var camPos:FlxObject = new FlxObject(0, 0, 1, 1);
    var listHeight:Float = -400;

    var unlockedCount:Int = 0;
    var goingBack:Bool = false;
    var scroll:Float = 0.0;
    
    var categories:Array<String> = ["ALL", "UNLOCKED", "LOCKED"];
    var currentCategoryIndex:Int = 0;
    var categoryTexts:Array<FlxText> = [];
    var categoryBG:FlxSprite;

    var outerCategoryBorder:FlxSprite;
    var innerCategoryBorder:FlxSprite;
    
    var percentageText:FlxText;
    var scrollBar:ScrollBar;

    var fontPath:String = "Ethnocentric-Regular.otf";
    
    override public function create()
    {
        #if DISCORD_ALLOWED
        MusicBeatState.windowNameSuffix = " Awards Menu";
        DiscordClient.changePresence("In the Awards Menu", null);
        #end

        if (FlxG.sound.music == null || !FlxG.sound.music.playing)
            TitleState.playTitleMusic();

        var bg = new FlxSprite().loadGraphic(Paths.gpuBitmap('Credits/Credits-BG'));
        bg.setGraphicSize(1280);
        bg.updateHitbox();
        bg.screenCenter();
        bg.antialiasing = true;
        bg.scrollFactor.set();
        add(bg);

        // Transparent background dim overlay to focus card container
        var backdrop = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
        backdrop.alpha = 0.85;
        backdrop.scrollFactor.set();
        add(backdrop);

        FlxG.mouse.visible = true;

        camPos.screenCenter();
        FlxG.camera.follow(camPos, LOCKON, 1);

        for (i in 0...AwardManager.awards.length)
        {
            var award = AwardManager.awards[i];
            var display = new AwardDisplay(award);
            
            display.x = 160 + ((i % 2) * 500);
            display.y = 220 + (Std.int(i / 2) * 150);

            add(display);
            awardDisplays.push(display);

            if (AwardManager.isUnlocked(award))
                unlockedCount++;
        }

        // Leaderboard style header text
        var title = new FlxText(0, 15, FlxG.width, "ACHIEVEMENTS");
        title.setFormat(fontPath, 48, 0xFF00FFD2, "center",
            flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        title.scrollFactor.set();
        add(title);

        createCategoryFilters();

        var perc = FlxMath.roundDecimal((unlockedCount / AwardManager.awards.length) * 100, 2);
        
        // Centered gold status text at bottom, consistent with Leaderboard pageText styling
        percentageText = new FlxText(0, FlxG.height - 40, FlxG.width, perc + "% UNLOCKED (" + unlockedCount + " / " + AwardManager.awards.length + ")");
        percentageText.scrollFactor.set();
        percentageText.setFormat(
            fontPath,
            16,
            0xFFFFB800,
            "center",
            flixel.text.FlxTextBorderStyle.OUTLINE,
            FlxColor.BLACK
        );
        add(percentageText);

        // Control Hints matching Leaderboard UI
        var controlHints = new FlxText(0, FlxG.height - 70, FlxG.width, "UP/DOWN or WHEEL: SCROLL  •  LEFT/RIGHT or Q/E: FILTER  •  ESC: BACK");
        controlHints.setFormat(fontPath, 12, 0xFF888899, "center",
            flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        controlHints.scrollFactor.set();
        add(controlHints);

        scrollBar = new ScrollBar(
            1220,
            220,
            10,
            400,
            this,
            "scroll",
            listHeight
        );
        add(scrollBar);

        filterAwards(true);

        transIn = null;
        transOut = null;
        super.create();
    }

    private function createCategoryFilters()
    {
        var boxW = 500;
        var boxH = 40;
        var boxX = (FlxG.width - boxW) / 2;
        var boxY = 130;

        // Symmetric category selector panel following makeBox layout
        outerCategoryBorder = new FlxSprite(boxX - 3, boxY - 3).makeGraphic(boxW + 6, boxH + 6, 0xFF00FFD2);
        outerCategoryBorder.alpha = 0.2;
        outerCategoryBorder.scrollFactor.set();
        add(outerCategoryBorder);

        innerCategoryBorder = new FlxSprite(boxX - 1, boxY - 1).makeGraphic(boxW + 2, boxH + 2, 0xFF120024);
        innerCategoryBorder.alpha = 0.8;
        innerCategoryBorder.scrollFactor.set();
        add(innerCategoryBorder);

        categoryBG = new FlxSprite(boxX, boxY).makeGraphic(boxW, boxH, 0xFF0A0A10);
        categoryBG.alpha = 0.9;
        categoryBG.scrollFactor.set();
        add(categoryBG);

        var tabWidth = boxW / categories.length;

        for (i in 0...categories.length)
        {
            var tabText = new FlxText(boxX + (i * tabWidth), boxY + 12, tabWidth, categories[i]);
            tabText.setFormat(fontPath, 14, FlxColor.GRAY, CENTER, flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
            tabText.scrollFactor.set();
            add(tabText);
            categoryTexts.push(tabText);
        }

        updateCategoryUI();
    }

    private function updateCategoryUI()
    {
        for (i in 0...categoryTexts.length)
        {
            if (i == currentCategoryIndex)
            {
                categoryTexts[i].color = 0xFF00FFD2; // Bright Cyan
                categoryTexts[i].size = 15;
            }
            else
            {
                categoryTexts[i].color = FlxColor.GRAY;
                categoryTexts[i].size = 14;
            }
        }
    }

    function filterAwards(isFirstTime:Bool = false)
    {
        var category = categories[currentCategoryIndex];
        var visibleIndex:Int = 0;
        
        for (i in 0...awardDisplays.length)
        {
            var display = awardDisplays[i];
            var shouldBeVisible = false;
            
            if (category == "ALL")
                shouldBeVisible = true;
            else if (category == "UNLOCKED" && display.isUnlocked)
                shouldBeVisible = true;
            else if (category == "LOCKED" && !display.isUnlocked)
                shouldBeVisible = true;
                
            display.visible = shouldBeVisible;
            
            if (shouldBeVisible)
            {
                var targetX = 160 + ((visibleIndex % 2) * 500);
                var targetY = 220 + (Std.int(visibleIndex / 2) * 150);
                
                FlxTween.cancelTweensOf(display);
                
                if (isFirstTime)
                {
                    display.x = targetX;
                    display.y = targetY;
                    display.alpha = 0;
                    
                    FlxTween.tween(display, {alpha: 1.0}, 0.5, {
                        ease: FlxEase.quartOut,
                        startDelay: visibleIndex * 0.03
                    });
                }
                else
                {
                    display.alpha = 0;
                    display.x = targetX;
                    display.y = targetY + 30;
                    
                    FlxTween.tween(display, {y: targetY, alpha: 1.0}, 0.4, {
                        ease: FlxEase.quartOut,
                        startDelay: visibleIndex * 0.02
                    });
                }
                
                visibleIndex++;
            }
            else
            {
                display.alpha = 0;
                FlxTween.cancelTweensOf(display);
            }
        }
        
        var rows = Math.ceil(visibleIndex / 2);
        listHeight = Math.max(0, (rows * 150) - 340);
        scroll = 0;
        
        if (scrollBar != null)
        {
            scrollBar.limit = listHeight;
            scrollBar.visible = listHeight > 0;
        }
    }

    var openedWIP:Bool = false;
    override function update(elapsed:Float)
    {
        super.update(elapsed);
        if (!openedWIP) {
            openedWIP = true;
            openSubState(new substates.WIPSubstate(function() {
                FlxG.switchState(new MainMenuState());
            }));
            return;
        }
        if (FlxG.sound.music != null)
        {
            FlxG.sound.music.volume = Math.min(
                0.8,
                FlxG.sound.music.volume + (0.5 * elapsed)
            );
            Conductor.songPosition = FlxG.sound.music.time;
        }

        if (controls.BACK && !goingBack)
        {
            goingBack = true;
            FlxG.switchState(new MainMenuState());
        }

        var categoryChanged = false;
        if (FlxG.keys.justPressed.Q || FlxG.keys.justPressed.LEFT)
        {
            currentCategoryIndex = (currentCategoryIndex - 1 + categories.length) % categories.length;
            categoryChanged = true;
        }
        else if (FlxG.keys.justPressed.E || FlxG.keys.justPressed.RIGHT)
        {
            currentCategoryIndex = (currentCategoryIndex + 1) % categories.length;
            categoryChanged = true;
        }

        if (FlxG.mouse.justPressed)
        {
            var tabWidth = 500 / categories.length;
            var startX = categoryBG.x;
            var mousePos = FlxG.mouse.getScreenPosition();
            
            if (mousePos.y >= categoryBG.y && mousePos.y <= categoryBG.y + categoryBG.height && mousePos.x >= startX && mousePos.x <= startX + 500)
            {
                var clickedIndex = Std.int((mousePos.x - startX) / tabWidth);
                if (clickedIndex != currentCategoryIndex)
                {
                    currentCategoryIndex = clickedIndex;
                    categoryChanged = true;
                }
            }
        }

        if (categoryChanged)
        {
            updateCategoryUI();
            filterAwards();
            FlxG.sound.play(Paths.sound("scrollMenu"), 0.5);
        }

        var mult:Float = FlxG.keys.pressed.SHIFT ? 3.0 : 1.0;
        scroll -= FlxG.mouse.wheel * 24000 * elapsed * mult;

        if (controls.DOWN)
            scroll += 800 * elapsed * mult;

        if (controls.UP)
            scroll -= 800 * elapsed * mult;

        scroll = FlxMath.bound(scroll, 0, listHeight);

        camPos.y = FlxMath.lerp(
            camPos.y,
            scroll + FlxG.height * 0.5 - 50,
            Math.min(elapsed * 12, 1)
        );

        for (display in awardDisplays)
        {
            if (display.visible)
            {
                display.setHover(FlxG.mouse.overlaps(display));
            }
        }

        super.update(elapsed);
    }
}

class ScrollBar extends FlxTypedSpriteGroup<FlxSprite>
{
    public var parent:Dynamic;
    public var parentVariable:String;

    public var scrollBar:FlxSprite;
    public var scrollBG:FlxSprite;

    private var grabbed:Bool = false;
    private var grabY:Float = 0.0;
    public var limit:Float = 0.0;

    public function new(X:Float = 0, Y:Float = 0, w:Int = 10, h:Int = 500, ?parentRef:Dynamic, variable:String = "", limit:Float)
    {
        super(X, Y);
        this.limit = limit;

        // Flat Track matching Leaderboard outer border colors
        scrollBG = new FlxSprite(0, 0).makeGraphic(w, h, 0xFF120024, true);
        scrollBG.alpha = 0.6;
        add(scrollBG);

        // Flat Scroll Handle matching Leaderboard title colors
        scrollBar = new FlxSprite(0, 0).makeGraphic(w, 80, 0xFF00FFD2, true);
        scrollBar.alpha = 0.5;
        add(scrollBar);

        scrollBG.scrollFactor.set();
        scrollBar.scrollFactor.set();

        if (parentRef != null)
        {
            parent = parentRef;
            parentVariable = variable;
        }
    }

    override public function update(elapsed:Float)
    {
        super.update(elapsed);
        if (parent == null || limit <= 0)
        {
            scrollBar.visible = false;
            scrollBG.visible = false;
            return;
        }
        else
        {
            scrollBar.visible = true;
            scrollBG.visible = true;
        }

        var value:Float = Reflect.getProperty(parent, parentVariable);

        scrollBar.y = FlxMath.remapToRange(value, 0, limit, scrollBG.y, (scrollBG.y + scrollBG.height) - scrollBar.height);

        if (scrollBar.overlapsPoint(FlxG.mouse.getScreenPosition(), true) && FlxG.mouse.justPressed)
        {
            grabbed = true;
            grabY = FlxG.mouse.screenY - scrollBar.y;
            scrollBar.alpha = 0.9;
            scrollBar.color = 0xFFFBBF24; // Yellow highlight when dragging
        }

        if (FlxG.mouse.released && grabbed)
        {
            grabbed = false;
            scrollBar.alpha = 0.5;
            scrollBar.color = 0xFFFFFFFF; // Reset color
        }

        if (grabbed)
        {
            scrollBar.y = FlxG.mouse.screenY - grabY;
            scrollBar.y = FlxMath.bound(scrollBar.y, scrollBG.y, (scrollBG.y + scrollBG.height) - scrollBar.height);
        }

        if (!grabbed && scrollBG.overlapsPoint(FlxG.mouse.getScreenPosition(), true) && FlxG.mouse.justPressed)
        {
            scrollBar.y = FlxG.mouse.screenY - (scrollBar.height / 2);
            scrollBar.y = FlxMath.bound(scrollBar.y, scrollBG.y, (scrollBG.y + scrollBG.height) - scrollBar.height);
        }

        value = FlxMath.remapToRange(scrollBar.y, scrollBG.y, (scrollBG.y + scrollBG.height) - scrollBar.height, 0, limit);
        Reflect.setProperty(parent, parentVariable, value);
    }
}