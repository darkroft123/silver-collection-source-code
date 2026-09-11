package substates;

import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.FlxG;

class ConfirmSubstate extends MusicBeatSubstate
{
	var yesText:FlxText;
	var noText:FlxText;

	var bg:FlxSprite;
	var onYes:Void->Void;
	var acceptDelay:Float = 0;

	public function new(message:String, onYes:Void->Void, bodyText:String = "")
	{
		FlxG.mouse.visible = true;
		super();

		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		bg.alpha = 0;
		bg.scrollFactor.set();
		add(bg);

		FlxTween.tween(bg, {alpha: 0.85}, 0.5, {ease: FlxEase.circOut});

		var title = new FlxText(0, FlxG.height * 0.25, FlxG.width, message);
		title.setFormat(Paths.font("vcr.ttf"), 48, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		title.borderSize = 2;
		add(title);

		if (bodyText != "") {
			var body = new FlxText(0, title.y + title.height + 30, FlxG.width * 0.9, bodyText);
			body.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
			body.screenCenter(X);
			add(body);
		}

		yesText = new FlxText(0, FlxG.height * 0.7, 0, "YES");
		yesText.setFormat(Paths.font("vcr.ttf"), 48, FlxColor.LIME, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		yesText.borderSize = 2;
		yesText.screenCenter(X);
		yesText.x -= 150;
		add(yesText);

		noText = new FlxText(0, FlxG.height * 0.7, 0, "NO");
		noText.setFormat(Paths.font("vcr.ttf"), 48, FlxColor.RED, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		noText.borderSize = 2;
		noText.screenCenter(X);
		noText.x += 150;
		add(noText);

		this.onYes = onYes;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		acceptDelay += elapsed;
		if (acceptDelay < 0.1) return;

		yesText.alpha = FlxG.mouse.overlaps(yesText) ? 1 : 0.6;
		noText.alpha = FlxG.mouse.overlaps(noText) ? 1 : 0.6;

		if (FlxG.mouse.justPressed)
		{
			if (FlxG.mouse.overlaps(yesText))
			{
				if (onYes != null) onYes();
				close();
			}
			else if (FlxG.mouse.overlaps(noText))
				close();
		}

		if (controls.BACK)
			close();
	}

	override public function destroy() {
		flixel.tweens.FlxTween.cancelTweensOf(bg);
		super.destroy();
	}
}
