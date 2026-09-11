import openfl.display.BlendMode;
import flixel.math.FlxMath;
import openfl.Assets;
import flixel.addons.display.FlxRuntimeShader;
import flixel.text.FlxTextBorderStyle;
import flixel.text.FlxTextFormat;
import flixel.math.FlxRect;
import shaders.ColorSwap;

var perroxd:FlxText = null;
var strength:Float = 0.0;
var shaderp1:FlxRuntimeShader;
var shaderp2:FlxRuntimeShader;

var healthBarBottom:FlxSprite;
var healthBarTop:FlxSprite;
var mvpBarBG:FlxSprite;
var barClipRect:FlxRect;
 var downscroll = Options.getData("downscroll");

// Global reusable variables for custom text-based UI skins (Redemption, etc.)
var customScoreTxt:FlxText;
var customComboTxt:FlxText;
var customComboNum:FlxText;
var customAccTxt:FlxText;
var customMissesTxt:FlxText;
var customDisplayedScore:Float = 0;
var lastDisplayedScoreInt:Int = -1;
var lastHpPercent:Float = -1;
var lastAcc:Float = -1;
var redemptionHitNotes:Float = 0.0;
var redemptionTotalNotes:Int = 0;

function clearCustomObjects()
{
    if (customScoreTxt != null) { FlxTween.cancelTweensOf(customScoreTxt); customScoreTxt.destroy(); customScoreTxt = null; }
    if (customComboTxt != null) { FlxTween.cancelTweensOf(customComboTxt); customComboTxt.destroy(); customComboTxt = null; }
    if (customComboNum != null) { FlxTween.cancelTweensOf(customComboNum); customComboNum.destroy(); customComboNum = null; }
    if (customAccTxt != null) { FlxTween.cancelTweensOf(customAccTxt); customAccTxt.destroy(); customAccTxt = null; }
    if (customMissesTxt != null) { FlxTween.cancelTweensOf(customMissesTxt); customMissesTxt.destroy(); customMissesTxt = null; }

    if (healthBarTop != null) { healthBarTop.destroy(); healthBarTop = null; }
    if (healthBarBottom != null) { healthBarBottom.destroy(); healthBarBottom = null; }
    if (mvpBarBG != null) { mvpBarBG.destroy(); mvpBarBG = null; }
    barClipRect = null;
    lastDisplayedScoreInt = -1;
    lastHpPercent = -1;
    lastAcc = -1;
    redemptionHitNotes = 0.0;
    redemptionTotalNotes = 0;
}




 //var timeBoardNumbers:Array<FlxSprite> = [];
function forceIconPos(icons, targetX:Float, targetY:Float, useY:Bool) {
    if (icons != null && icons.length > 0 && icons[0] != null) {
        var diffX = targetX - icons[0].x;
        var diffY = targetY - icons[0].y;
        for (icon in icons) {
            if (icon != null) {
                icon.x += diffX;
                if (useY) icon.y += diffY;
            }
        }
    }
}
function bopIcons(icons, targetAngle:Float) {
    if (icons != null) {
        for (icon in icons) {
            if (icon != null) {
                icon.angle = targetAngle;
                FlxTween.cancelTweensOf(icon);
                FlxTween.tween(icon, {angle: 0}, 0.2, {ease: FlxEase.cubeOut});
            }
        }
    }
}
function applyGlobalLayers(ps:PlayState)
{
    var uiSkin = ps.SONG.ui_Skin;

    if (ps.healthBarBG != null && ps.healthBar != null) {
        ps.remove(ps.healthBarBG);
        ps.remove(ps.healthBar);

        if (uiSkin == "Corrupted" || uiSkin == "Corrupted Glitched" || uiSkin == "Redemption"|| uiSkin == "voiid" || uiSkin == "pixelvoiid" || uiSkin == "Matt V3" || uiSkin == "velma" || uiSkin == "Bsides") {
            ps.insert(1, ps.healthBarBG);
            ps.insert(0, ps.healthBar);
        } else {
            ps.insert(0, ps.healthBarBG);
            ps.insert(1, ps.healthBar);
        }
    }

    if (ps.iconP1 != null) {
        for (i in 0...ps.iconP1.length) {
            var icon = ps.iconP1[i];
            if (icon != null) {
                ps.remove(icon);
                ps.insert(5 + i, icon);
            }
        }
    }

    if (ps.iconP2 != null) {
        for (i in 0...ps.iconP2.length) {
            var icon = ps.iconP2[i];
            if (icon != null) {
                ps.remove(icon);
                ps.insert(6 + i, icon);
            }
        }
    }
}
function makeMenaceAnimBar(x:Float, y:Float, isBF:Bool):FlxSprite
{
    var spr = new FlxSprite(x, y);
    spr.frames = Paths.getSparrowAtlas("barra de vida/healthbar3-mvp");
    spr.cameras = [PlayState.instance.camHUD];
    spr.antialiasing = true;

    for (i in 1...7)
    {
        var animName = Std.string(i);
        spr.animation.addByPrefix(animName, "healthbar 6-" + i, 24, false);
    }

    if (downscroll)
        spr.flipY = true;

    if (isBF)
        spr.animation.play("6");
    else
        spr.animation.play("3");

    return spr;
}

function setupMvpBar(ps:PlayState, baseY:Float)
{

    var bar = new FlxSprite().loadGraphic(Paths.image("barra de vida/healthbar2-mvp"));
    mvpBarBG = bar;
    bar.cameras = [ps.camHUD];
    bar.screenCenter();
    bar.y += (downscroll ? -275 : 275);

    if (downscroll)
        bar.flipY = true;

    ps.insert(0, bar);
  

    healthBarTop = makeMenaceAnimBar(bar.x, bar.y, true);
    healthBarBottom = makeMenaceAnimBar(bar.x, bar.y, false);

    ps.insert(1, healthBarTop);
    ps.insert(2, healthBarBottom);

    healthBarTop.color = ps.boyfriend.barColor;
    healthBarBottom.color = ps.dad.barColor;

    ps.healthBar.visible = false;
    ps.healthBarBG.visible = false;

    var offset = (downscroll ? 50 : -150);

    for (t in [ps.scoreTxt, ps.rankTxt, ps.accText, ps.ratingSuffix])
        if (t != null)
            t.y += offset;

    var bfColor:Int = ps.boyfriend.barColor;
    var dadColor:Int = ps.dad.barColor;

    var bfSwap = new ColorSwap();
    bfSwap.r = (bfColor >> 16) & 0xFF;
    bfSwap.g = (bfColor >> 8) & 0xFF;
    bfSwap.b = bfColor & 0xFF;

    var dadSwap = new ColorSwap();
    dadSwap.r = (dadColor >> 16) & 0xFF;
    dadSwap.g = (dadColor >> 8) & 0xFF;
    dadSwap.b = dadColor & 0xFF;

    for (note in ps.unspawnNotes) {
        if (note != null) {
            if (note.mustPress) {
                note.colorSwap = bfSwap;
                note.shader = bfSwap.shader;
            } else {
                note.colorSwap = dadSwap;
                note.shader = dadSwap.shader;
            }
            note.affectedbycolor = true;
        }
    }

    if (PlayState.playerStrums != null) {
        for (strum in PlayState.playerStrums) {
            if (strum != null) {
                strum.colorSwap = bfSwap;
                strum.shader = bfSwap.shader;
                strum.affectedbycolor = true;
            }
        }
    }

    if (PlayState.enemyStrums != null) {
        for (strum in PlayState.enemyStrums) {
            if (strum != null) {
                strum.colorSwap = dadSwap;
                strum.shader = dadSwap.shader;
                strum.affectedbycolor = true;
            }
        }
    }
}
function createPost() {
    var ps = PlayState.instance;
   
    var baseY = downscroll ? 60 : FlxG.height * 0.9;

    var uiSkin = PlayState.SONG.ui_Skin;
    var songName = PlayState.SONG.song.toLowerCase();

    if (uiSkin == "Corrupted" || uiSkin == "Corrupted Glitched") {
        setupCorruptedBar(ps, baseY);
    } else if (uiSkin == "voiid" || uiSkin == "pixelvoiid") {
        setupVoiidBar(ps, baseY, songName);
    } else if (uiSkin == "Bsides") {
      setupBsidesBar(ps, baseY);
    } else if (uiSkin == "Matt V3") {
      setupMattV3(ps, baseY);
    } else if (uiSkin == "velma") {
      setupVelmaBar(ps, baseY);
    } else if (songName == "rejected ps") {
        setupRejectedBar(ps, baseY);
    } else if (uiSkin == "mvp") {
        setupMvpBar(ps, baseY);
    } else if (uiSkin == "Redemption") {
        setupRedemptionBar(ps, baseY);
    }

    applyGlobalLayers(ps);
}

function setupCorruptedBar(ps:PlayState, baseY:Float)
{
    var vertSrc = Assets.exists(Paths.vert("ChromAbEffect")) ? Assets.getText(Paths.vert("ChromAbEffect")) : null;

    shaderp1 = new FlxRuntimeShader(Assets.getText(Paths.frag("ChromAbEffect")), vertSrc);
    shaderp2 = new FlxRuntimeShader(Assets.getText(Paths.frag("ChromAbEffect")), vertSrc);

    inline function formatTxt(t:FlxText, s:Int)
    {
        t.setFormat(Paths.font("droidbold.ttf"), s, FlxColor.WHITE);
        t.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 1.2);
    }

    for (t in [ps.scoreTxt, ps.ratingSuffix, ps.accText, ps.ratingText,ps.rankTxt])
        formatTxt(t, 18);

    formatTxt(ps.timeBar.text, 28);

    inline function makeBar(x:Float, y:Float):FlxSprite
    {
        var s = new FlxSprite(x, y, Paths.image("barra de vida/full"));
        s.antialiasing = true;
        s.cameras = [ps.camHUD];
        s.scale.set(0.5, 0.5);
        return s;
    }

    healthBarBottom = makeBar(0, 0);
    healthBarBottom.screenCenter();
    healthBarBottom.y = (ps.healthBar.y / 2) + healthBarBottom.height / 8 + 10 + 5 + 25;
    if(Options.getData("downscroll")){
            healthBarBottom.y -= 285;
        }

    healthBarTop = makeBar(healthBarBottom.x, healthBarBottom.y);
    var minIconIndex = Math.min(ps.members.indexOf(ps.iconP1), ps.members.indexOf(ps.iconP2));
        ps.insert(0, healthBarBottom);
        ps.insert(1, healthBarTop);
    

    barClipRect = new FlxRect(0, 0, healthBarTop.width / 2, healthBarTop.height);
    healthBarTop.clipRect = barClipRect;

    healthBarBottom.color = ps.boyfriend.barColor;
    healthBarTop.color = ps.dad.barColor;

    ps.healthBarBG.visible = false;
    ps.healthBar.visible = false;

        if (ps.iconP1 != null)
    {
        for (icon in ps.iconP1)
        {
            if (icon != null)
                icon.shader = shaderp1;
        }
    }

    if (ps.iconP2 != null)
    {
        for (icon in ps.iconP2)
        {
            if (icon != null)
                icon.shader = shaderp2;
        }
    }
}

var bsidesRatingsMap = null;
var bsidesComboText = null;

function setupBsidesBar(ps:PlayState, baseY:Float)
{
    inline function formatTxt(t:FlxText, s:Int)
    {
        t.setFormat(Paths.font("electro box.ttf"), s, FlxColor.WHITE);
        t.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 1.2);
    }
    
    inline function formatRatingTxt(t:FlxText, s:Int)
    {
        t.setFormat(Paths.font("electro box.ttf"), s, FlxColor.WHITE);
        t.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 2);
    }

    for (t in [ps.scoreTxt, ps.ratingSuffix, ps.accText, ps.rankTxt])
        formatTxt(t, 18);

    formatTxt(ps.timeBar.text, 28);
    
    ps.ratingText.visible = false;
    bsidesRatingsMap = new Map();
    var rNames = ["marvelous", "sick", "good", "bad", "shit"];
    for (i in 0...5) {
        var t = new FlxText(ps.ratingText.x, ps.ratingText.y + (i * 24), 0, "", 20);
        formatRatingTxt(t, 20);
        t.cameras = [ps.camHUD];
        ps.add(t);
        bsidesRatingsMap.set(rNames[i], t);
    }
    
    bsidesComboText = new FlxText(ps.ratingText.x, ps.ratingText.y + (5 * 24), 0, "", 20);
    formatRatingTxt(bsidesComboText, 20);
    bsidesComboText.cameras = [ps.camHUD];
    ps.add(bsidesComboText);

    ps.healthBarBG.loadGraphic(Paths.image("ui skins/Bsides/other/healthbarSacorg"));
    ps.healthBarBG.screenCenter();
    ps.healthBarBG.scrollFactor.set();
    ps.healthBarBG.y = baseY -10;
    ps.healthBar.y = ps.healthBarBG.y + 25;
}
function setupVoiidBar(ps:PlayState, baseY:Float, songName:String) {
    var useRejectedBar = (songName == "rejected vip");
    var isFinalDestination = (songName == "vc final destination");
    var barImage = useRejectedBar ? "rejectedbar" : isFinalDestination ? "newHealthBarGod" : "newHealthBar";

    
    ps.healthBarBG.loadGraphic(Paths.image("barra de vida/" + barImage));
    ps.healthBarBG.screenCenter();
    ps.healthBarBG.scrollFactor.set();
    ps.healthBarBG.y = baseY -10;
    ps.healthBar.y = ps.healthBarBG.y + 17;
    ps.healthBar.scale.set(1.025, 1.7);
      ps.healthBar.x = ps.healthBarBG.x + 10 ;
    ps.healthBar.updateHitbox();

    if (useRejectedBar) {
        ps.healthBar.scale.x *= 1.74;
        if (perroxd == null) {
            perroxd = new FlxText(100, 75, 500, "", 32);
            perroxd.setFormat("vcr.ttf", 32, FlxColor.WHITE);
            perroxd.scrollFactor.set();
            perroxd.cameras = [ps.camHUD];
            ps.add(perroxd);
            if (Options.getData("downscroll")) perroxd.y = 600;
        }
        ps.healthBarBG.y += 40;
        ps.healthBar.scale.y = 1.51;
        ps.minHealth = 0;
        ps.maxHealth = 5;
        ps.health = 2.49;
        ps.healthBar.setRange(0, 5);
        ps.healthBar.x += 55;
        ps.healthBar.updateHitbox();
        ps.healthBarBG.y = ps.healthBar.y - 60;

    } else if (perroxd != null) {
        ps.remove(perroxd);
        perroxd = null;
    }
}

function setupRejectedBar(ps:PlayState, baseY:Float) {
    ps.healthBarBG.loadGraphic(Paths.image("barra de vida/Unt0ld"));
    ps.healthBarBG.screenCenter(0x01);
    ps.healthBarBG.scrollFactor.set();
    ps.healthBarBG.pixelPerfectPosition = true;
    ps.healthBarBG.y = baseY - 50 ;
    ps.healthBar.x = ps.healthBarBG.x + 53;
    ps.healthBar.y = ps.healthBarBG.y + 55;
    ps.healthBar.scale.set(1.025, 1.51);
    ps.healthBar.updateHitbox();
    if (perroxd != null) { ps.remove(perroxd); perroxd = null; }
}
function setupMattV3(ps:PlayState, baseY:Float) {
    inline function formatTxt(t:FlxText, s:Int) {
        t.setFormat(Paths.font("contm.ttf"), s, FlxColor.WHITE);
        t.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 1.2);
    }

    for (t in [ps.scoreTxt, ps.ratingSuffix, ps.accText, ps.ratingText, ps.rankTxt]){
        formatTxt(t, 18);
        t.letterSpacing = 5;
    }
    ps.timeBar.visible = false;

     bg = new FlxSprite().loadGraphic(Paths.image("ui skins/Matt V3/other/healthBar"));
    bg.antialiasing = true;
    bg.cameras = [ps.camHUD];
    bg.scale.set(0.5, 0.5);

    healthBarBottom = new FlxSprite().loadGraphic(Paths.image("ui skins/Matt V3/other/healthBarBar"));
    healthBarTop = new FlxSprite().loadGraphic(Paths.image("ui skins/Matt V3/other/healthBarBar"));
    var minIconIndex = Math.min(ps.members.indexOf(ps.iconP1), ps.members.indexOf(ps.iconP2));
        ps.insert(0, healthBarBottom);
        ps.insert(1, healthBarTop);
for(sprite in ps.ratingsGroup.members) {
    if(sprite != null) {
        sprite.y = healthBarBottom.y - 50; // o agrega un offset relativo
    }
}


    
    healthBarBottom.cameras = [ps.camHUD];
    healthBarTop.cameras = [ps.camHUD];
    healthBarBottom.scale.set(0.5, 0.5);
    healthBarTop.scale.set(0.5, 0.5);

    ps.insert(2, bg);
    add(healthBarBottom);
    add(healthBarTop);

    bg.screenCenter();
    bg.y = (ps.healthBar.y / 2) + healthBarBottom.height / 8 + 220;
    if (downscroll) bg.y -= 285;

    healthBarBottom.setPosition(bg.x + 43, bg.y + 35);
    healthBarTop.setPosition(bg.x + 43 , bg.y+ 35);

    
    barClipRect = new FlxRect(0, 0, healthBarTop.width / 2, healthBarTop.height);
    healthBarTop.clipRect = barClipRect;

    healthBarBottom.color = ps.boyfriend.barColor;
    healthBarTop.color = ps.dad.barColor;

    ps.healthBarBG.visible = false;
    ps.healthBar.visible = false;

    var timeBoardOffset:Float = 0;


    if (Options.getData("middlescroll") || ps.ogKeyCount != 4) {
        timeBoardOffset = FlxG.width*0.35 * (ps.ogKeyCount == 4 ? 1 : -1); 
        downscroll = !downscroll;
    }

    timeBoard = new FlxSprite().loadGraphic(Paths.image("ui skins/Matt V3/other/timer"));
    timeBoard.scale.set(0.6, 0.6);
    timeBoard.y = downscroll ? (FlxG.height - 180) : 20; 
    timeBoard.x = FlxG.width / 2 + timeBoardOffset - 148;
    timeBoard.cameras = [ps.camHUD];
    add(timeBoard);
    if (ps.noteTimer != null)
       ps.noteTimer.y = 250;
    

    timeTxt = new FlxText(0, timeBoard.y + 60, FlxG.width, "", 60);
    timeTxt.setFormat(Paths.font("BALLSONTHERAMPAGE.ttf"), 60, 0xffff6600, "center");
    timeTxt.cameras = [ps.camHUD];
    timeTxt.x += 2 + timeBoardOffset;
    timeTxt.alpha = 1;
    timeTxt.visible = true;
    add(timeTxt);

}
function setupVelmaBar(ps:PlayState, baseY:Float) {
    healthBarTop = new FlxSprite(ps.healthBarBG.x - 277, ps.healthBarBG.y - 115);
	healthBarTop.loadGraphic(Paths.image('ui skins/velma/other/main'));
	healthBarTop.updateHitbox();
	healthBarTop.scale.x *= 0.9;
	healthBarTop.scale.y *= 0.9;
	healthBarTop.cameras = [ps.camHUD];
	healthBarTop.antialiasing = true;

	ps.insert(2, healthBarTop);

	ps.healthBarBG.visible = false;

	ps.healthBar.scale.x *= 1.06;
	ps.healthBar.scale.y *= 1.2;

    for (t in [ps.scoreTxt, ps.ratingSuffix, ps.accText, ps.ratingText,ps.rankTxt])
        t.y -= 22;
}

function setupRedemptionBar(ps:PlayState, baseY:Float)
{
    clearCustomObjects();

    for (t in [ps.scoreTxt, ps.accText, ps.rankTxt, ps.ratingSuffix, ps.ratingText]) {
        if (t != null) t.visible = false;
    }

    if (ps.timeBar != null)
        ps.timeBar.visible = false;

    if (ps.ratingsGroup != null) {
        ps.ratingsGroup.visible = false;
    }

    var isDownscroll:Bool = Options.getData("downscroll");
    var skinFolder = Assets.exists(Paths.image("ui skins/redemptiion/other/bar")) ? "redemptiion" : "Redemption";

    if (Assets.exists(Paths.image("ui skins/" + skinFolder + "/other/bar")))
    {
        mvpBarBG = new FlxSprite().loadGraphic(Paths.image("ui skins/" + skinFolder + "/other/bar"));
        mvpBarBG.screenCenter(0x01);
        mvpBarBG.y = isDownscroll ? 0 : 595;
        mvpBarBG.cameras = [ps.camHUD];

        healthBarBottom = new FlxSprite().loadGraphic(Paths.image("ui skins/" + skinFolder + "/other/mask"));
        healthBarBottom.setPosition(mvpBarBG.x, mvpBarBG.y);
        healthBarBottom.cameras = [ps.camHUD];

        healthBarTop = new FlxSprite().loadGraphic(Paths.image("ui skins/" + skinFolder + "/other/mask"));
        healthBarTop.setPosition(mvpBarBG.x, mvpBarBG.y);
        healthBarTop.cameras = [ps.camHUD];

        barClipRect = new FlxRect(0, 0, healthBarTop.frameWidth, healthBarTop.frameHeight);
        healthBarTop.clipRect = barClipRect;

        if (ps.dad != null && ps.dad.barColor != null) healthBarBottom.color = ps.dad.barColor;
        if (ps.boyfriend != null && ps.boyfriend.barColor != null) healthBarTop.color = ps.boyfriend.barColor;

        ps.insert(0, healthBarBottom);
        ps.insert(1, healthBarTop);
        ps.insert(2, mvpBarBG);

        if (ps.iconP1 != null) {
            for (icon in ps.iconP1) {
                if (icon != null) {
                    icon.cameras = [ps.camHUD];
                    ps.remove(icon, true);
                    ps.add(icon);
                }
            }
        }
        if (ps.iconP2 != null) {
            for (icon in ps.iconP2) {
                if (icon != null) {
                    icon.cameras = [ps.camHUD];
                    ps.remove(icon, true);
                    ps.add(icon);
                }
            }
        }
      
        if (ps.healthBarBG != null) ps.healthBarBG.visible = false;
        if (ps.healthBar != null) ps.healthBar.visible = false;
    }

    var fontName = Assets.exists(Paths.font("nose.ttf")) ? Paths.font("nose.ttf") : (Assets.exists(Paths.font("Akira.ttf")) ? Paths.font("Akira.ttf") : Paths.font("droidbold.ttf"));

    inline function makeTxt(x:Float, y:Float, w:Float, text:String, size:Int, align:String):FlxText {
        var t = new FlxText(x, y, w, text, size);
        t.setFormat(fontName, size, FlxColor.WHITE, align, FlxTextBorderStyle.SHADOW, FlxColor.BLACK);
        t.cameras = [ps.camHUD];
        t.updateHitbox();
        ps.add(t);
        return t;
    }

    var hudY:Float = 20;
    var comboY:Float = 150;

    customDisplayedScore = 0;
    lastDisplayedScoreInt = 0;
    lastHpPercent = -1;
    lastAcc = -1;
    redemptionHitNotes = 0.0;
    redemptionTotalNotes = 0;

    customScoreTxt = makeTxt(0, hudY, FlxG.width, "0", 48, "center");
    customComboTxt = makeTxt(0, comboY, FlxG.width, "Sick", 56, "center");
    customComboNum = makeTxt(0, 165, FlxG.width, "0", 28, "center");
    customAccTxt = makeTxt(20, hudY, 0, "Accuracy: 0%", 24, "left");
    customMissesTxt = makeTxt(0, hudY, FlxG.width - 20, "Misses: " + ps.misses, 24, "right");

    customComboTxt.alpha = customComboNum.alpha = 0;
}

function updateMattV3Bar(ps:PlayState) {
    if (healthBarBottom == null || healthBarTop == null) return;

    var hp = (PlayState.characterPlayingAs == 1) ? (1.0 - FlxMath.bound(ps.health / 2, 0, 1)) : FlxMath.bound(ps.health / 2, 0, 1);

    barClipRect.width = healthBarTop.width * (1 - hp);
    if (barClipRect.width < 1) barClipRect.width = 1;

    barClipRect.height = healthBarTop.height;
    healthBarTop.clipRect = barClipRect;

    forceIconPos(ps.iconP2, healthBarBottom.x + (healthBarBottom.width / 4) - 20, healthBarBottom.y + (healthBarBottom.height / 4) - 50, true);
    forceIconPos(ps.iconP1, healthBarBottom.x + (healthBarBottom.width / 1.5) - 55, healthBarBottom.y + (healthBarBottom.height / 1.5) - 100, true);

    if (bg != null)
        bg.alpha = ps.healthBarBG.alpha;

    if (timeTxt == null || timeBoard == null || ps.timeBar == null)
        return;

    timeTxt.alpha = timeBoard.alpha = ps.timeBar.alpha;

    var timeLeft:Float = (ps.songLength - Conductor.songPosition) / 1000;

    var minutes:Int = Std.int(timeLeft / 60);
    var seconds:Int = Std.int(timeLeft % 60);
    var secondsStr:String = if (seconds < 10) "0" + Std.string(seconds) else Std.string(seconds);

    timeTxt.text = Std.string(minutes) + ":" + secondsStr;
}


function update(elapsed:Float)
{
    var ps = PlayState.instance;

    if (healthBarTop != null && ps.healthBar != null)
        healthBarTop.alpha = ps.healthBar.alpha;
    if (healthBarBottom != null && ps.healthBarBG != null)
        healthBarBottom.alpha = ps.healthBarBG.alpha;
    if (mvpBarBG != null && ps.healthBarBG != null)
        mvpBarBG.alpha = ps.healthBarBG.alpha;

    if (ps.SONG.ui_Skin == "Bsides") {
        if (bsidesRatingsMap != null) {
            var rNames = ["marvelous", "sick", "good", "bad", "shit"];
            var dispNames = ["Marvelous", "Crazys", "Cools", "Bads", "Shits"];
            var currentY = ps.ratingText.y;
            for (i in 0...5) {
                var t = bsidesRatingsMap.get(rNames[i]);
                if (t != null) {
                    if (rNames[i] == "marvelous" && !Options.getData("marvelousRatings")) {
                        t.visible = false;
                        continue;
                    }
                    t.visible = true;
                    t.text = dispNames[i] + ": " + ps.ratings.get(rNames[i]);
                    t.x = ps.ratingText.x;
                    t.y = currentY;
                    t.alpha = ps.ratingText.alpha;
                    currentY += 24;
                }
            }
            if (bsidesComboText != null) {
                var totalHits = ps.ratings.get("marvelous") + ps.ratings.get("sick") + ps.ratings.get("good") + ps.ratings.get("bad") + ps.ratings.get("shit");
                bsidesComboText.text = "Combo: " + totalHits;
                bsidesComboText.x = ps.ratingText.x;
                bsidesComboText.y = currentY;
                bsidesComboText.alpha = ps.ratingText.alpha;
            }
        }
    }

    if (perroxd != null)
        perroxd.text = "Health: " + Std.string(FlxMath.roundDecimal(ps.health * 50));
      if (ps.SONG.ui_Skin == "mvp")
    {

        forceIconPos(ps.iconP2, healthBarBottom.x + (healthBarBottom.width / 4) - 305, 0, false);
        forceIconPos(ps.iconP1, healthBarBottom.x + (healthBarBottom.width / 1.5) + 200, 0, false);

        if (healthBarBottom != null && healthBarTop != null) {
            var hp:Float = FlxMath.bound(ps.health, ps.minHealth, ps.maxHealth);
            var maxFrames:Int = 6;
            var percent:Float = (PlayState.characterPlayingAs == 1) ? (1.0 - (hp - ps.minHealth) / (ps.maxHealth - ps.minHealth)) : ((hp - ps.minHealth) / (ps.maxHealth - ps.minHealth));

            var dadFrame:Int = Math.round((1.0 - percent) * maxFrames);
            if (dadFrame < 0) dadFrame = 0;
            if (dadFrame > maxFrames) dadFrame = maxFrames;

            if (hp <= 0) {
                healthBarBottom.color = ps.boyfriend.barColor;
            } else {
                healthBarBottom.color = ps.dad.barColor;
            }
            healthBarTop.color = ps.boyfriend.barColor;

            if (dadFrame <= 0) {
                healthBarBottom.alpha = 0;
            } else {
                healthBarBottom.alpha = ps.healthBarBG.alpha;
                healthBarBottom.animation.play(Std.string(dadFrame), true);
            }
        }

    }
    if (ps.SONG.ui_Skin == "Corrupted" || ps.SONG.ui_Skin == "Corrupted Glitched")
    {
        var hp = (PlayState.characterPlayingAs == 1) ? (1.0 - FlxMath.bound(ps.health / 2, 0, 1)) : FlxMath.bound(ps.health / 2, 0, 1);
  
        barClipRect.width = healthBarTop.width * (1 - hp);
        if (barClipRect.width < 1) barClipRect.width = 1;

        barClipRect.height = healthBarTop.height;
        healthBarTop.clipRect = barClipRect;
        forceIconPos(ps.iconP2, healthBarBottom.x + (healthBarBottom.width / 4) - 15, 0, false);
        forceIconPos(ps.iconP1, healthBarBottom.x + (healthBarBottom.width / 1.5) - 11, 0, false);


        if (shaderp1 != null)
            shaderp1.setFloat("strength", Math.abs(ps.health - 2) / 250 + strength);

        if (shaderp2 != null)
            shaderp2.setFloat("strength", (ps.health / 250) + strength);
    }
            if (ps.SONG.ui_Skin == "Matt V3") {
                updateMattV3Bar(ps);
            }
           

    if (ps.SONG.ui_Skin == "velma")
    {
        if (ps.iconP1 != null && ps.iconP1.length > 0 && ps.iconP1[0] != null)
            forceIconPos(ps.iconP1, 980, ps.healthBar.y - (ps.iconP1[0].height / 2) - 15, true);

        if (ps.iconP2 != null && ps.iconP2.length > 0 && ps.iconP2[0] != null)
            forceIconPos(ps.iconP2, 160, ps.healthBar.y - (ps.iconP2[0].height / 2) - 15, true);
    }

    if (ps.SONG.ui_Skin == "Redemption" || ps.SONG.ui_Skin == "redemptiion")
    {
        var targetAlpha:Float = (ps.healthBarBG != null) ? ps.healthBarBG.alpha : 1.0;

        if (healthBarTop != null && healthBarBottom != null && barClipRect != null)
        {
            if (ps.dad != null && ps.dad.barColor != null) healthBarBottom.color = ps.dad.barColor;
            if (ps.boyfriend != null && ps.boyfriend.barColor != null) healthBarTop.color = ps.boyfriend.barColor;

            var hpPercent = (PlayState.characterPlayingAs == 1) ? (1.0 - FlxMath.bound(ps.health / 2, 0, 1)) : FlxMath.bound(ps.health / 2, 0, 1);

            if (mvpBarBG != null) mvpBarBG.alpha = targetAlpha;
            healthBarBottom.alpha = targetAlpha;
            healthBarTop.alpha = targetAlpha;

            if (lastHpPercent != hpPercent) {
                lastHpPercent = hpPercent;
                barClipRect.width = healthBarTop.frameWidth * hpPercent;
                if (barClipRect.width <= 0) barClipRect.width = 1;
                barClipRect.x = healthBarTop.frameWidth - barClipRect.width;
                barClipRect.y = 0;
                barClipRect.height = healthBarTop.frameHeight;
                healthBarTop.clipRect = barClipRect;
            }

            if (mvpBarBG != null) {
                if (ps.iconP1 != null) {
                    for (icon in ps.iconP1) {
                        if (icon != null) icon.y = mvpBarBG.y + (mvpBarBG.height / 2) - (icon.height / 2);
                    }
                }
                if (ps.iconP2 != null) {
                    for (icon in ps.iconP2) {
                        if (icon != null) icon.y = mvpBarBG.y + (mvpBarBG.height / 2) - (icon.height / 2);
                    }
                }
            }
        }

        if (customScoreTxt != null) {
            customScoreTxt.alpha = targetAlpha;
            if (customAccTxt != null) customAccTxt.alpha = targetAlpha;
            if (customMissesTxt != null) customMissesTxt.alpha = targetAlpha;

            if (customScoreTxt.scale.x != 1 || customScoreTxt.scale.y != 1) {
                var sx = FlxMath.lerp(customScoreTxt.scale.x, 1, 0.1);
                var sy = FlxMath.lerp(customScoreTxt.scale.y, 1, 0.1);
                if (Math.abs(sx - 1) < 0.005) { sx = 1; sy = 1; }
                customScoreTxt.scale.set(sx, sy);
            }
            if (customScoreTxt.angle != 0) {
                customScoreTxt.angle = FlxMath.lerp(customScoreTxt.angle, 0, 0.1);
                if (Math.abs(customScoreTxt.angle) < 0.05) customScoreTxt.angle = 0;
            }

            if (customComboTxt != null && (customComboTxt.scale.x != 1 || customComboTxt.scale.y != 1)) {
                var sx = FlxMath.lerp(customComboTxt.scale.x, 1, 0.1);
                var sy = FlxMath.lerp(customComboTxt.scale.y, 1, 0.1);
                if (Math.abs(sx - 1) < 0.005) { sx = 1; sy = 1; }
                customComboTxt.scale.set(sx, sy);
            }

            if (customComboNum != null) {
                if (customComboNum.scale.x != 1 || customComboNum.scale.y != 1) {
                    var sx = FlxMath.lerp(customComboNum.scale.x, 1, 0.1);
                    var sy = FlxMath.lerp(customComboNum.scale.y, 1, 0.1);
                    if (Math.abs(sx - 1) < 0.005) { sx = 1; sy = 1; }
                    customComboNum.scale.set(sx, sy);
                }
                if (customComboNum.angle != 0) {
                    customComboNum.angle = FlxMath.lerp(customComboNum.angle, 0, 0.1);
                    if (Math.abs(customComboNum.angle) < 0.05) customComboNum.angle = 0;
                }
                if (Math.abs(customComboNum.y - 300) > 0.1) {
                    customComboNum.y = FlxMath.lerp(customComboNum.y, 300, 0.1);
                }
            }

            if (customMissesTxt != null) {
                if (customMissesTxt.scale.x != 1 || customMissesTxt.scale.y != 1) {
                    var sx = FlxMath.lerp(customMissesTxt.scale.x, 1, 0.1);
                    var sy = FlxMath.lerp(customMissesTxt.scale.y, 1, 0.1);
                    if (Math.abs(sx - 1) < 0.005) { sx = 1; sy = 1; }
                    customMissesTxt.scale.set(sx, sy);
                }
                if (customMissesTxt.angle != 0) {
                    customMissesTxt.angle = FlxMath.lerp(customMissesTxt.angle, 0, 0.1);
                    if (Math.abs(customMissesTxt.angle) < 0.05) customMissesTxt.angle = 0;
                }
            }

            if (customAccTxt != null) {
                if (customAccTxt.scale.x != 1 || customAccTxt.scale.y != 1) {
                    var sx = FlxMath.lerp(customAccTxt.scale.x, 1, 0.1);
                    var sy = FlxMath.lerp(customAccTxt.scale.y, 1, 0.1);
                    if (Math.abs(sx - 1) < 0.005) { sx = 1; sy = 1; }
                    customAccTxt.scale.set(sx, sy);
                }
                if (customAccTxt.angle != 0) {
                    customAccTxt.angle = FlxMath.lerp(customAccTxt.angle, 0, 0.1);
                    if (Math.abs(customAccTxt.angle) < 0.05) customAccTxt.angle = 0;
                }
            }

            if (customDisplayedScore != ps.songScore) {
                customDisplayedScore = FlxMath.lerp(customDisplayedScore, ps.songScore, 0.1);
                var curRound = Math.round(customDisplayedScore);
                if (curRound != lastDisplayedScoreInt) {
                    lastDisplayedScoreInt = curRound;
                    customScoreTxt.text = Std.string(curRound);
                }
            }
        }
    }
}

var bopleft:Bool = false;

function beatHit()
{
    if (PlayState.instance.SONG.ui_Skin != "velma" && PlayState.instance.SONG.ui_Skin != "Bsides")
        return;

    bopleft = !bopleft;

    var p1Angle = bopleft ? -5 : 5;
    var p2Angle = bopleft ? 5 : -5;

    bopIcons(PlayState.instance.iconP1, p1Angle);
    bopIcons(PlayState.instance.iconP2, p2Angle);
}

function popUpScore(rating:String, combo:Int) {
    var ps = PlayState.instance;
    if (ps.SONG.ui_Skin == "Bsides") {
        if (bsidesRatingsMap != null) {
            var t = bsidesRatingsMap.get(rating);
            
            function applyBump(txt) {
                if (txt != null) {
                    txt.color = 0xFF00FF00; // Verde
                    FlxTween.cancelTweensOf(txt);
                    FlxTween.color(txt, 0.3, 0xFF00FF00, FlxColor.WHITE, {ease: FlxEase.cubeOut});
                }
            }
            
            applyBump(t);
            applyBump(bsidesComboText);
        }
    }

    var skin = (ps.SONG.ui_Skin != null) ? ps.SONG.ui_Skin.toLowerCase() : "";
    if ((skin == "redemption" || skin == "redemptiion") && customComboTxt != null) {
        var capRating = rating.charAt(0).toUpperCase() + rating.substr(1);
        customComboTxt.text = capRating;
        customComboNum.text = Std.string(combo);

        redemptionTotalNotes++;
        var lowerRating = rating.toLowerCase();
        var weight:Float = 1.0;
        if (lowerRating == "marvelous" || lowerRating == "sick") weight = 1.0;
        else if (lowerRating == "good") weight = 0.8;
        else if (lowerRating == "bad") weight = 0.3;
        else if (lowerRating == "shit") weight = 0.0;

        redemptionHitNotes += weight;

        var curAcc:Float = (redemptionTotalNotes > 0) ? FlxMath.roundDecimal((redemptionHitNotes / redemptionTotalNotes) * 100, 2) : 0;
        if (curAcc > 100) curAcc = 100;
        customAccTxt.text = "Accuracy: " + (redemptionTotalNotes == 0 ? "0%" : (curAcc + "%"));

        for (t in [customScoreTxt, customAccTxt]) {
            t.color = FlxColor.GREEN;
            FlxTween.cancelTweensOf(t);
            FlxTween.color(t, 0.4, FlxColor.GREEN, FlxColor.WHITE, {ease: FlxEase.cubeOut});
        }

        customComboNum.angle = FlxG.random.int(-11, 11);
        customComboTxt.scale.set(1.2, 1.2);
        customComboNum.scale.set(1.1, 1.1);
        customComboNum.y -= 6;
        customScoreTxt.scale.set(1.2, 1.2);

        for (i in [customComboTxt, customComboNum]) {
            FlxTween.cancelTweensOf(i);
            i.alpha = 1;
            FlxTween.tween(i, {alpha: 0}, 1, {startDelay: 1});
        }

        if (combo % 100 == 0 && combo > 0) {
            customComboNum.scale.set(1.5, 1.5);
            customComboNum.color = FlxColor.GREEN;
            FlxTween.color(customComboNum, 0.5, FlxColor.GREEN, FlxColor.WHITE);
        }
    }
}

function playerOneMiss(direction:Int, pos:Float, type:String, isSustain:Bool) {
    var ps = PlayState.instance;
    var skin = (ps.SONG.ui_Skin != null) ? ps.SONG.ui_Skin.toLowerCase() : "";
    if ((skin == "redemption" || skin == "redemptiion") && customMissesTxt != null) {
        customMissesTxt.text = "Misses: " + ps.misses;

        redemptionTotalNotes++;
        var curAcc:Float = (redemptionTotalNotes > 0) ? FlxMath.roundDecimal((redemptionHitNotes / redemptionTotalNotes) * 100, 2) : 0;
        if (curAcc > 100) curAcc = 100;
        customAccTxt.text = "Accuracy: " + (redemptionTotalNotes == 0 ? "0%" : (curAcc + "%"));

        for (t in [customMissesTxt, customAccTxt, customScoreTxt]) {
            t.color = FlxColor.RED;
            FlxTween.cancelTweensOf(t);
            FlxTween.color(t, 0.4, FlxColor.RED, FlxColor.WHITE, {ease: FlxEase.cubeOut});
        }

        customMissesTxt.angle = FlxG.random.int(-4, 4);
        customMissesTxt.scale.set(1, 0.8);
        customAccTxt.angle = FlxG.random.int(-4, 4);
        customAccTxt.scale.set(1, 0.8);
    }
}

function onDestroy()
{
    clearCustomObjects();

    if (bsidesRatingsMap != null) {
        for (key in bsidesRatingsMap.keys()) {
            var t = bsidesRatingsMap.get(key);
            if (t != null) { FlxTween.cancelTweensOf(t); t.destroy(); }
        }
        bsidesRatingsMap.clear();
        bsidesRatingsMap = null;
    }
    if (bsidesComboText != null) { FlxTween.cancelTweensOf(bsidesComboText); bsidesComboText.destroy(); bsidesComboText = null; }
}


