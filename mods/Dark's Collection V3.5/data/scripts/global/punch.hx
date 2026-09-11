import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.math.FlxMath;
import flixel.util.FlxColor;
import flixel.text.FlxTextBorderStyle;

var songHasPunches:Bool = false;
var punches:Array<Array<Dynamic>> = [];
var punchEarlyHitTiming:Float = 160;
var punchLateHitTiming:Float = 160;
var dodging:Bool = false;
var dodgeCooldown:Float = 0;
var canBeDodged:Bool = false;
var punchAlphas:Array<Float> = [0, 0.00001, 0.00001, 0.00001];
var spacebarAlpha:Float = 0.00001;
var punchAlphaLerpSpeed:Float = 17;
var punchTime:Float = 0;
var fadeOutDelay:Float = 0;
var healthToRemove:Float = 0.45;
var useOriginalPunch:Bool = false;
var useResortPunch:Bool = false;
var useTricky:Bool = false;
var spacebarYOffset:Float = 125;
var msTextAlpha:Float = 0.00001;
var msTextTimer:Float = 0;
var punchLeftAlpha:Float = 0.00001;

var punch1:FlxSprite;
var punch2:FlxSprite;
var punch3:FlxSprite;
var spacebar:FlxSprite;
var trickyWarn:FlxSprite;
var msText:FlxText;
var punchesLeft:FlxText;

var spacebarOffsets;

function addOffset(name:String, x:Float, y:Float)
{
	if (spacebarOffsets == null)
		spacebarOffsets = new Map();
	spacebarOffsets.set(name, [x, y]);
}

function getOffset(name:String):Array<Dynamic>
{
	if (spacebarOffsets == null) return null;
	return spacebarOffsets.get(name);
}

function onEventLoaded(name:String, position:Float, value1:String, value2:String)
{
	if (name == "punch" || name == "slash")
		useOriginalPunch = true;
	else if (name == "punch-resort" || name == "slash-resort")
		useResortPunch = true;
	else if (name == "tricky-punch")
		useTricky = true;

	if (name == "punch" || name == "slash" || name == "punch-resort" || name == "slash-resort" || name == "tricky-punch")
	{
		if (value1 == null || value1 == "" || value2 == null || value2 == "") return;

		var idx:Int = (name == "punch" || name == "slash") ? getPunchIdx(Std.parseFloat(value1)) : 1;
		punches.push([position, idx, Std.parseFloat(value2), false, Std.parseFloat(value1), 0, name]);
		songHasPunches = true;
	}
}

function getPunchIdx(val:Float):Int
{
	return Std.int((val - 1) % 3) + 1;
}

function createPost()
{
	if (!songHasPunches) return;
	initMec();
}

function update(elapsed:Float)
{
	if (!songHasPunches) return;
	updateMec(elapsed);
}

function goodNoteHit(note:Note, diff:Float)
{
	dodgeCooldown = 0;
}

function getPunchSprite(idx:Int):FlxSprite
{
	if (idx == 1) return punch1;
	if (idx == 2) return punch2;
	if (idx == 3) return punch3;
	return null;
}

function setPunchSprite(idx:Int, spr:FlxSprite):Void
{
	if (idx == 1) punch1 = spr;
	else if (idx == 2) punch2 = spr;
	else if (idx == 3) punch3 = spr;
}

function playSpacebarAnim(name:String)
{
	if (spacebar == null) return;
	spacebar.animation.play(name, true);

	var off = getOffset(name);
	if (off != null)
		spacebar.offset.set(off[0], off[1]);
	else
		spacebar.offset.set(0, 0);
}

function initMec()
{
	var ps = PlayState.instance;

	if (useOriginalPunch)
	{
		for (i in 1...4)
		{
			var spr:FlxSprite = new FlxSprite();
			spr.frames = Paths.getSparrowAtlas("eventimg/punch" + i);
			spr.animation.addByPrefix("punch" + i, "punch" + i, 24, false);
			spr.animation.play("punch" + i);
			spr.scale.set(1, 1);
			spr.screenCenter();
			spr.alpha = 0.00001;
			spr.cameras = [ps.camOther];
			setPunchSprite(i, spr);
			add(spr);
			ps.remove(spr);
			ps.insert(ps.members.indexOf(ps.strumLineNotes), spr);
		}
	}

	if (useResortPunch)
	{
		spacebar = new FlxSprite();
		spacebar.frames = Paths.getSparrowAtlas("eventimg/spacebar");
		spacebar.animation.addByPrefix("idle", "spacebar0", 24, true);
		spacebar.animation.addByPrefix("punch", "spacebar glove press", 24, false);
		spacebar.animation.addByPrefix("press", "spacebar press0", 24, false);
		spacebar.animation.addByPrefix("slash", "spacebar sword press", 24, false);
		spacebar.scale.set(1.25, 1.25);
		spacebar.screenCenter();
		spacebar.y = spacebar.y + spacebarYOffset;
		spacebar.alpha = 0.00001;
		spacebar.cameras = [ps.camOther];

		addOffset("idle", 0, -12.625 + 30);
		addOffset("press", 0, -12.625 + 30 );
		addOffset("punch", 0, -12.625 + 145 + 30);
		addOffset("slash", 0, -12.625 + 425 + 30);

		playSpacebarAnim("idle");
		add(spacebar);
		ps.remove(spacebar);
		ps.insert(ps.members.indexOf(ps.strumLineNotes), spacebar);
	}

	if (useTricky)
	{
		trickyWarn = new FlxSprite();
		trickyWarn.frames = Paths.getSparrowAtlas("eventimg/tricky1");
		trickyWarn.animation.addByPrefix("warn", "tricky1", 24, false);
		trickyWarn.animation.play("warn");
		trickyWarn.scale.set(1, 1);
		trickyWarn.screenCenter();
		trickyWarn.alpha = 0.00001;
		trickyWarn.cameras = [ps.camOther];
		add(trickyWarn);
		ps.remove(trickyWarn);
		ps.insert(ps.members.indexOf(ps.strumLineNotes), trickyWarn);
	}

	msText = new FlxText(0, 0, 0, "", 32);
	msText.setFormat(Paths.font("Contb___.ttf"), 32, FlxColor.WHITE);
	msText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 1);
	msText.screenCenter();
	msText.x = msText.x + 50;
	msText.alpha = 0.00001;
	msText.cameras = [ps.camOther];
	add(msText);
	ps.remove(msText);
	ps.insert(ps.members.indexOf(ps.strumLineNotes), msText);

	punchesLeft = new FlxText(0, 0, 0, "", 64);
	punchesLeft.setFormat(Paths.font("Contb___.ttf"), 64, FlxColor.WHITE);
	punchesLeft.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 1);
	punchesLeft.screenCenter();
	punchesLeft.y = punchesLeft.y - 40;
	punchesLeft.alpha = 0.00001;
	punchesLeft.cameras = [ps.camOther];
	add(punchesLeft);
	ps.remove(punchesLeft);
	ps.insert(ps.members.indexOf(ps.strumLineNotes), punchesLeft);
}

function updateMec(elapsed:Float)
{
	var ps = PlayState.instance;
	var songPos = Conductor.songPosition;
	canBeDodged = false;

	if (punches.length > 0)
	{
		var time:Float = punches[0][0];
		var beatTiming:Float = punches[0][2] * (Conductor.stepCrochet * 4);

		if (time - 800 < songPos)
		{
			punchAlphas[punches[0][1]] = 1;
			spacebarAlpha = 1;
		}

		if (time - beatTiming < songPos)
		{
			fadeOutDelay = 0;
			punchTime = time + punches[0][5] * beatTiming;

			if (punchesLeft != null)
			{
				punchesLeft.text = Std.string(punches[0][4]);
				punchesLeft.color = FlxColor.WHITE;
				punchesLeft.alpha = 1;
			}
			punchLeftAlpha = 1;

			if (msTextTimer <= 0)
				msTextAlpha = 0.00001;

			if (punchTime - punchEarlyHitTiming < songPos && songPos < punchTime + punchLateHitTiming)
			{
				if (punchesLeft != null)
					punchesLeft.color = 0xFF00FF00;
				canBeDodged = true;

				if (!punches[0][3] && punchTime - 100 <= songPos)
				{
					punches[0][3] = true;
					var ev:String = punches[0][6];

					if (ev == "punch-resort" || ev == "slash-resort")
					{
						playSpacebarAnim("press");
						recenterSpacebar();
						spacebarAlpha = 1;
					}
					else if (ev == "tricky-punch")
					{
						if (trickyWarn != null)
						{
							trickyWarn.animation.play("warn", true);
							trickyWarn.screenCenter();
							trickyWarn.alpha = 1;
						}
					}
					else
					{
						var idx:Int = punches[0][1];
						punchAlphas[idx] = 1;
						var p = getPunchSprite(idx);
						if (p != null)
						{
							p.animation.play("punch" + idx, true);
							p.screenCenter();
						}
					}
				}

				if (punchTime <= songPos)
				{
					if (Options.getData("botplay") || PlayState.characterPlayingAs == 1)
						tryDodge(true);
				}
			}

			if (songPos > punchTime + punchLateHitTiming)
			{
				if (PlayState.characterPlayingAs == 0)
					ps.health = ps.health - healthToRemove;
				punchRemove();
			}
		}
	}

	if (msTextTimer > 0)
	{
		msTextTimer = msTextTimer - 1000 * elapsed;
		if (msTextTimer <= 0)
		{
			msTextTimer = 0;
			msTextAlpha = 0.00001;
			if (msText != null)
				msText.text = "";
		}
	}

	if (!dodging)
	{
		if (FlxG.keys.justPressed.SPACE && !Options.getData("botplay"))
			tryDodge(false);
	}
	else
	{
		dodgeCooldown = dodgeCooldown - 1000 * elapsed;
		if (dodgeCooldown <= 0)
		{
			dodgeCooldown = 0;
			dodging = false;
		}
	}

	if (fadeOutDelay > 0)
	{
		fadeOutDelay = fadeOutDelay - 1000 * elapsed;
	}
	else
	{
		if (useOriginalPunch)
		{
			for (i in 1...4)
			{
				var p = getPunchSprite(i);
				if (p != null)
					p.alpha = FlxMath.lerp(p.alpha, punchAlphas[i], elapsed * punchAlphaLerpSpeed);
			}
		}
		if (useResortPunch && spacebar != null)
			spacebar.alpha = FlxMath.lerp(spacebar.alpha, spacebarAlpha, elapsed * punchAlphaLerpSpeed);
	}

	if (useTricky && trickyWarn != null)
		trickyWarn.alpha = FlxMath.lerp(trickyWarn.alpha, 0.00001, elapsed * 12);

	if (msText != null)
		msText.alpha = FlxMath.lerp(msText.alpha, msTextAlpha, elapsed * 8);
	if (punchesLeft != null)
		punchesLeft.alpha = FlxMath.lerp(punchesLeft.alpha, punchLeftAlpha, elapsed * 8);
}

function punchRemove()
{
	punches[0][4] = punches[0][4] - 1;
	punches[0][5] = punches[0][5] + 1;

	if (punches[0][4] <= 0)
	{
		fadeOutDelay = 500;
		if (punchesLeft != null)
		{
			punchesLeft.text = "";
			punchesLeft.alpha = 0.00001;
		}
		punchLeftAlpha = 0.00001;
		msTextAlpha = 0.00001;
		msTextTimer = 0;
		if (msText != null)
			msText.text = "";

		var ev:String = punches[0][6];

		if (ev == "punch-resort" || ev == "slash-resort")
		{
			spacebarAlpha = 0.00001;
			playSpacebarAnim("idle");
			recenterSpacebar();
		}
		else if (ev == "tricky-punch")
		{
			if (trickyWarn != null)
				trickyWarn.alpha = 0.00001;
		}
		else
		{
			for (i in 1...4) punchAlphas[i] = 0.00001;
		}

		punches.shift();
	}
	else
	{
		punches[0][3] = false;
		if (punchesLeft != null)
			punchesLeft.text = Std.string(punches[0][4]);
		punchLeftAlpha = 1;
	}
}

function tryDodge(bot:Bool)
{
	var ps = PlayState.instance;
	dodging = true;
	dodgeCooldown = 500;
	playDodge();

	if (canBeDodged)
	{
		var ev:String = punches[0][6];
		var ms = -Std.int(punchTime - Conductor.songPosition);
		msTextAlpha = 1;
		if (msText != null)
		{
			msText.text = ms + "ms" + (bot ? " (BOT)" : "");
			msText.color = FlxColor.WHITE;
		}
		msTextTimer = 750;
		punchRemove();
		dodging = false;
		dodgeCooldown = 0;

		if (ev == "punch-resort")
			playSpacebarAnim("punch");
		else if (ev == "slash-resort")
			playSpacebarAnim("slash");

		if (ev == "punch-resort" || ev == "slash-resort")
			recenterSpacebar();
	}
}

var dodgeAnim:Int = 0;
function playDodge()
{
	var ps = PlayState.instance;
	var dodgeMap:Array<Array<String>> = [
		["singLEFT", "dodgeLEFT"],
		["singDOWN", "dodgeDOWN"],
		["singUP", "dodgeUP"],
		["singRIGHT", "dodgeRIGHT"]
	];

	dodgeAnim = dodgeAnim + 1;
	var animIndex = dodgeAnim % 4;
	var dodgeName = dodgeMap[animIndex][1];

	ps.boyfriend.playAnim(dodgeName, true);
	if (ps.boyfriend.animation.curAnim == null || ps.boyfriend.animation.curAnim.name != dodgeName)
		ps.boyfriend.playAnim("dodge", true);

	ps.boyfriend.preventDanceForAnim = true;
}

function recenterSpacebar()
{
	if (spacebar == null) return;
	spacebar.screenCenter();
	spacebar.y = spacebar.y + spacebarYOffset;
}
