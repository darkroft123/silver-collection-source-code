package game;

import lime.utils.Assets;
import flixel.FlxG;
import states.PlayState;

class Boyfriend extends Character
{
	public var stunned:Bool = false;

	public function new(x:Float, y:Float, ?char:String = 'bf', ?isDeathCharacter:Bool = false, scaleMult:Float = 1.0)
	{
		if (isDeathCharacter && !Assets.exists(Paths.json('character data/$char/config')))
			char = 'bf-dead';

		super(x, y, char, true, isDeathCharacter, scaleMult);
	}

	override function update(elapsed:Float)
	{
		if (!debugMode && hasAnims())
		{
			var animName = curAnimName();
			if (animName.startsWith('sing'))
				holdTimer += elapsed * (FlxG.state == PlayState.instance ? PlayState.songMultiplier : 1);
			else
				holdTimer = 0;

			if (animName.endsWith('miss') && curAnimFinished())
				dance();

			if (animName == 'firstDeath' && curAnimFinished())
				playAnim('deathLoop');
		}

		super.update(elapsed);
	}
}
