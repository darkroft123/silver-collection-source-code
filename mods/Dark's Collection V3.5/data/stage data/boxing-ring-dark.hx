import flixel.tweens.FlxTween;
import openfl.display.BlendMode;
import flixel.math.FlxRandom;

public var canFlash:Bool = true;
public var lightsOn:Bool = false;
private var flashing:Bool = false;

function create() {
	lights.blend = BlendMode.ADD;
	over.blend = BlendMode.ADD;
}



function beatHit(curBeat:Int) {
	if (canFlash && lightsOn) {
		if (curBeat % 4 == 0) {
			if (FlxG.random.bool(25))
				flicker(lights, 0.4 + FlxG.random.int(0, 0.4));
		}
	}
}

function flicker(target:FlxObject, value:Float) {
	FlxTween.tween(target, {alpha: value}, 0.025, {
		onComplete: function() {
			FlxTween.tween(target, {alpha: 1}, 0.025);
		}
	});
}

public function flash(target:FlxObject, value:Float, steps:Float) {
	var step:Float = Conductor.stepCrochet / 1000;
	flashing = true;
	target.alpha = value;

	FlxTween.cancelTweensOf(target);
	FlxTween.tween(target, {alpha: 0}, step * steps, {ease: FlxEase.linear, onComplete: function(){
		flashing = false;
	}
	});
}