package substates;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.FlxSubState;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

class BlockedMenuSubState extends MusicBeatSubstate
{
    var bg:FlxSprite;
    var titleText:FlxText;
    var descText:FlxText;

    public function new(?menuName:String = "")
    {
        super();

        bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
        bg.alpha = 0;
        bg.scrollFactor.set();
        add(bg);

        var titleStr = "NOT AVAILABLE";
        if (menuName != "") {
            titleStr = menuName.toUpperCase() + " IS NOT AVAILABLE";
        }

        titleText = new FlxText(0, 0, FlxG.width, titleStr, 48);
        titleText.setFormat(Paths.font("Ethnocentric-Regular.otf"), 48, FlxColor.RED, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        titleText.borderSize = 3;
        titleText.screenCenter(Y);
        titleText.y -= 50;
        titleText.alpha = 0;
        titleText.scrollFactor.set();
        add(titleText);

        descText = new FlxText(0, titleText.y + 80, FlxG.width, "Please wait for a future release.\nPress ESCAPE or ENTER to go back.", 24);
        descText.setFormat(Paths.font("Ethnocentric-Regular.otf"), 24, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        descText.borderSize = 2;
        descText.alpha = 0;
        descText.scrollFactor.set();
        add(descText);

        FlxTween.tween(bg, {alpha: 0.8}, 0.4, {ease: FlxEase.quartInOut});
        FlxTween.tween(titleText, {alpha: 1, y: titleText.y + 20}, 0.4, {ease: FlxEase.quartInOut, startDelay: 0.1});
        FlxTween.tween(descText, {alpha: 1, y: descText.y + 20}, 0.4, {ease: FlxEase.quartInOut, startDelay: 0.2});

        cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];
    }

    override function update(elapsed:Float)
    {
        super.update(elapsed);

        if (controls.BACK || controls.ACCEPT || FlxG.keys.justPressed.ESCAPE || FlxG.keys.justPressed.ENTER)
        {
            FlxG.sound.play(Paths.sound('cancelMenu'));
            close();
        }
    }
}
