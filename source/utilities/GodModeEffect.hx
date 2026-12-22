package utilities;

import flixel.FlxG;
import flixel.math.FlxMath;
import flixel.util.FlxColor;
import flixel.sound.FlxSound;
import ui.HealthIcon;
import ui.DesingText;
import lime.utils.Assets;

typedef SongIconGroup = {
    var icons:Array<HealthIcon>;
    var parent:DesingText;
}

class GodModeEffect
{
    public var godEffectDone:Map<String, Bool> = new Map();
    public var isCurrentlyGod:Bool = false;

    public var godAlpha:Float = 1.0;
    public var godTargetAlpha:Float = 1.0;
    public var godFadeSpeed:Float = 12.0;

    public var changeGodIconAfter:Bool = false;
    public var pendingGodIconIsGod:Bool = false;
    public var pendingGodSong:String = "";

    public var targetBrightness:Float = 1.2;

    public var cutShader:Dynamic;

    var burstSound:FlxSound;

    public function new(shaderRef:Dynamic)
    {
        cutShader = shaderRef;

        burstSound = new FlxSound().loadEmbedded(Paths.sound("ssj_burst"));
        burstSound.volume = 0.6;
        FlxG.sound.list.add(burstSound);
    }

    public function onChangeDiff(
        curDiffString:String,
        curSelected:Int,
        songDir:String,
        iconGroup:SongIconGroup
    ):Void
    {
        var isGod = ~/god/i.match(curDiffString);
        var key = curSelected + ":" + songDir;
        var wasGod:Bool = godEffectDone.exists(key) ? godEffectDone.get(key) : false;

        if (isGod != wasGod)
        {
            if (isGod && !wasGod)
            {
                if (burstSound != null)
                {
                    burstSound.stop();
                    burstSound.play(true);
                }

                FlxG.camera.flash(FlxColor.WHITE, 0.4);
                FlxG.camera.shake(0.008, 0.22);
            }

            godTargetAlpha = 0.0;
        }

        if (isGod != isCurrentlyGod)
        {
            isCurrentlyGod = isGod;
            targetBrightness = isGod ? 0.5 : 1.2;
        }

        if (isGod != wasGod)
        {
            changeGodIconAfter = true;
            pendingGodIconIsGod = isGod;
            pendingGodSong = songDir;
        }

        godEffectDone.set(key, isGod);
    }

    public function update(
        elapsed:Float,
        iconGroups:Array<SongIconGroup>,
        grpSongs:Array<Dynamic>,
        curSelected:Int
    ):Void
    {

        if (godAlpha != godTargetAlpha)
        {
            godAlpha = FlxMath.lerp(godAlpha, godTargetAlpha, elapsed * godFadeSpeed);

            if (Math.abs(godAlpha - godTargetAlpha) < 0.05)
            {
                godAlpha = godTargetAlpha;
            }
        }

        if (changeGodIconAfter && pendingGodSong != "" && godAlpha <= 0.05)
        {
            var group = iconGroups[curSelected];

            if (group != null)
            {
                for (icon in group.icons)
                {
                    var iconName = pendingGodIconIsGod ? icon.char + "-god" : icon.char;

                    if (!Assets.exists(Paths.image("icons/" + iconName)))
                        iconName = icon.char;

                    icon.setupIcon(iconName);
                }
            }

            changeGodIconAfter = false;
            pendingGodSong = "";
            godTargetAlpha = 1.0;
        }

        if (curSelected < grpSongs.length)
        {
            var txt:DesingText = cast grpSongs[curSelected];

            if (txt != null)
                txt.alpha = godAlpha;

            var group = iconGroups[curSelected];
            if (group != null)
            {
                for (icon in group.icons)
                {
                    icon.alpha = godAlpha;
                }
            }
        }

        if (cutShader != null)
        {
            cutShader.brightness =
                FlxMath.lerp(cutShader.brightness, targetBrightness, 0.15);
        }
    }

    public function destroy():Void
    {
        if (burstSound != null)
        {
            burstSound.stop();
            FlxG.sound.list.remove(burstSound);
            burstSound.destroy();
            burstSound = null;
        }
        godEffectDone.clear();
        cutShader = null;
    }
}