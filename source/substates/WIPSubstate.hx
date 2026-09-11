package substates;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;

class WIPSubstate extends MusicBeatSubstate
{
	var bg:FlxSprite;
	var text:FlxText;
	var canClose:Bool = false;
	var _onClose:Void->Void;

	/**
	 * @param onClose  Optional callback executed after the fade-out finishes.
	 *                 Use it to switch state (e.g. to MainMenuState).
	 *                 If null, just closes the substate normally.
	 */
	public function new(?onClose:Void->Void)
	{
		super();
		_onClose = onClose;

		var overlayCams:Array<flixel.FlxCamera> = FlxG.cameras.list.copy();

		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		bg.alpha = 0;
		bg.scrollFactor.set();
		bg.cameras = overlayCams;
		add(bg);

		text = new FlxText(0, 0, FlxG.width, "Menu not available yet.\nPress ENTER to return.");
		text.setFormat(Paths.font("vcr.ttf"), 48, FlxColor.WHITE, CENTER, flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		text.screenCenter();
		text.scrollFactor.set();
		text.alpha = 0;
		text.cameras = overlayCams;
		add(text);

		new flixel.util.FlxTimer().start(0.2, function(_) {
			FlxTween.tween(bg, {alpha: 0.8}, 0.5, {ease: FlxEase.quadOut});
			FlxTween.tween(text, {alpha: 1}, 0.5, {ease: FlxEase.quadOut, onComplete: function(_) {
				canClose = true;
			}});
		});
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (canClose && (controls.ACCEPT || controls.BACK || FlxG.keys.justPressed.ENTER || FlxG.keys.justPressed.ESCAPE))
		{
			canClose = false;
			FlxG.sound.play(Paths.sound('cancelMenu'));
			
			FlxTween.tween(bg, {alpha: 0}, 0.3, {ease: FlxEase.quadIn});
			FlxTween.tween(text, {alpha: 0}, 0.3, {ease: FlxEase.quadIn, onComplete: function(_) {
				close();
				if (_onClose != null) _onClose();
			}});
		}
	}
}
