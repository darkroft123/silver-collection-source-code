import flixel.FlxSprite;
import flixel.FlxG;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import flixel.util.FlxColor;
import flixel.addons.text.FlxTypeText;
import flixel.math.FlxMath;
import openfl.Assets;
import flixel.text.FlxTextBorderStyle;

var images:Array<FlxSprite> = [];
var bg:FlxSprite;


var dialogueBox:FlxSprite;

var floatTime:Float = 0;
var enableFloat:Bool = true;

var startZoom:Float = 1;
var floatBaseZoom:Float = 0.95;
var endZoom:Float = 0.6;

var dialogueLines = [
	{text: "I'm confident you know why I brought you here.",     anim: "slideRight", x: 90,  y: 600, speed: 0.04, size: 65, color: 0xFF006EFF,   shake: false},
	{text: "You truly do not understand?",                       anim: "slideLeft",  x: 250, y: 600, speed: 0.085, size: 65, color: 0xFF006EFF,  shake: false},
	{text: "Your body possesses an unusual amount of energy.",   anim: "slideTop",   x: 130, y: 590, speed: 0.055, size: 65, color: 0xFF006EFF,  shake: true},
	{text: "If you do not leave...",                             anim: "fadeIn",     x: 350, y: 620, speed: 0.05, size: 65, color: 0xFF006EFF,  shake: false},
	{text: "I'm liking where this is going xD",                  anim: "zoom",       x: 150, y: 620, speed: 0.02, size: 65, color: 0xFFFF88FF,  shake: false}
];

var dialogueText:FlxTypeText = null;
var dialogueActive:Bool = false;
var dialogueIndex:Int = -1;

var pendingClear:Bool = false;
var clearTimer:Float = 0;

function create() {
	FlxG.camera.zoom = startZoom;

	bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
	bg.scale.set(1.5, 1.5);
	bg.updateHitbox();
	bg.scrollFactor.set(0, 0);
	bg.screenCenter();
	add(bg);

	

	for (name in ["mark", "scene1", "scene2", "scene3", "scene4", "scene5"]) {
		var spr = new FlxSprite().loadGraphic(Paths.gpuBitmap("Songs IMGS/Final Destination VIP/" + name));
		spr.scrollFactor.set();
		spr.screenCenter();
		spr.x += 620;
		spr.y -= 320;
		spr.alpha = name == "scene5" ? 0 : 1;
		add(spr);
		images.push(spr);
	}

	images[1].alpha = 0;
	images[1].y -= 150;

	dialogueBox = new FlxSprite().makeGraphic(FlxG.width +300 , 180, FlxColor.BLACK);
	dialogueBox.scrollFactor.set(0, 0);
	dialogueBox.x = -150;
	dialogueBox.y = FlxG.height - 130;
	dialogueBox.alpha = 0.75;
	add(dialogueBox);
}

function startSong() {
	var dur = Conductor.crochet * 0.008;
	FlxTween.tween(images[1], {y: images[1].y + 150, alpha: 1}, dur, {ease: FlxEase.cubeOut});

	triggerDialogue(0);
}

function update(elapsed:Float) {
	if (enableFloat) {
		floatTime += elapsed;

		var t = floatTime * 1.25;
		var zoomT = floatTime;
		var floatX = Math.sin(t) * 40;
		var floatY = Math.sin(t) * Math.cos(t) * 40;

		for (spr in images)
			spr.offset.set(-floatX, -floatY);

		FlxG.camera.zoom = floatBaseZoom + Math.sin(zoomT) * 0.075;
	}

	// pending clear
	if (pendingClear) {
		clearTimer -= elapsed;

		if (clearTimer <= 0) {
			pendingClear = false;

			if (dialogueText != null) {
				FlxTween.tween(dialogueText, {alpha: 0}, 0.5, {
					ease: FlxEase.quadOut,
					onComplete: function(_) {
						clearCutscene();
					}
				});
			} else {
				clearCutscene();
			}
		}
	}
}

// ===================== DIALOGUE =====================

function triggerDialogue(index:Int) {
	var line = dialogueLines[index];
	if (line == null) return;

	dialogueIndex = index;
	dialogueActive = true;

	if (dialogueText != null) {
		var oldText = dialogueText;
		FlxTween.tween(oldText, {alpha: 0}, 0.3, {
			ease: FlxEase.quadOut,
			onComplete: function(_) {
				remove(oldText);
				oldText.destroy();
			}
		});
		dialogueText = null;
	}

	var startX = line.x;
	var startY = line.y;
	var startAlpha = 1;
	var sx = 1;
	var sy = 1;

	switch (line.anim) {
		case "slideLeft": startX = -800;
		case "slideRight": startX = FlxG.width;
		case "slideTop": startY = 850;
		case "fadeIn": startAlpha = 0;
		case "zoom":
			sx =0.2;
			sy = 0.2;
			startAlpha = 0;
	}

	var alignment = "left";
	switch (line.anim) {
		case "slideRight": alignment = "right";
		case "slideTop": alignment = "center";
		case "zoom": alignment = "center";
	}

	dialogueText = new FlxTypeText(startX, startY, Std.int(FlxG.width * 0.85), "", line.size);
	dialogueText.font = Paths.font("Contb___.ttf");
	dialogueText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.WHITE, 1.5);
	dialogueText.color = line.color;
	dialogueText.alignment = alignment;
	dialogueText.scrollFactor.set(0, 0);
	dialogueText.alpha = startAlpha;
	dialogueText.scale.set(sx, sy);
	dialogueText.resetText(line.text);
	dialogueText.start(line.speed, true);
	add(dialogueText);

	var tweenDur = Conductor.crochet * 0.008;

	if (line.anim == "zoom") {
		FlxTween.tween(dialogueText.scale, {x: 1, y: 1},tweenDur, {ease: FlxEase.backInOut});
		FlxTween.tween(dialogueText, {x: line.x, y: line.y, alpha: 1}, tweenDur, {ease: FlxEase.quadOut});
	} else {
		var ease = FlxEase.cubeOut;
		FlxTween.tween(dialogueText, {x: line.x, y: line.y, alpha: 1}, tweenDur, {ease: ease});
	}

	if (line.shake) FlxG.camera.shake(0.006, 0.4);
}

// ===================== CLEAR =====================

function clearCutscene() {
	if (dialogueText != null) {
		remove(dialogueText);
		dialogueText.destroy();
		dialogueText = null;
	}

	dialogueActive = false;
	dialogueIndex = -1;

	resetScene();
	clearScene();
}

// ===================== VISUAL =====================

function moveAll(dx:Float, dy:Float, dur:Float, ?setAlpha:Float) {
	for (spr in images) {
		var props:Dynamic = {};

		if (dx != 0) props.x = spr.x + dx;
		if (dy != 0) props.y = spr.y + dy;
		if (setAlpha != null) props.alpha = setAlpha;

		FlxTween.tween(spr, props, dur, {ease: FlxEase.quadInOut});
	}
}

function resetScene() {
	enableFloat = false;
	floatTime = 0;

	for (spr in images) {
		FlxTween.cancelTweensOf(spr);
		spr.offset.set(0, 0);
	}

	FlxG.camera.zoom = endZoom;
}

function clearScene() {
	for (spr in images) {
		remove(spr, true);
		spr.destroy();
	}
	images = [];

	if (dialogueBox != null) {
		remove(dialogueBox, true);
		dialogueBox.destroy();
		dialogueBox = null;
	}

	if (bg != null) {
		remove(bg, true);
		bg.destroy();
		bg = null;
	}
}

// ===================== STEP EVENTS =====================

function stepHit() {
	var dur = Conductor.crochet * 0.004;

	switch (curStep) {
		case 54:
			moveAll(-1300, 0, dur);

		case 62:
			triggerDialogue(1);

		case 120:
			moveAll(0, 700, dur);

		case 128:
			triggerDialogue(2);

		case 184:
			moveAll(1300, 0, dur);

		case 192:
			triggerDialogue(3);

		case 208:
			moveAll(-620, -500, Conductor.crochet * 0.003, 1);

		case 224:
			triggerDialogue(4);
			pendingClear = true;
			clearTimer = 1.0;

		case 256:
			if (images.length > 0) {
				resetScene();
				clearScene();
			}
	}
}