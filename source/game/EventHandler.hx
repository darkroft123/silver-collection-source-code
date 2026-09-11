package game;

import modding.scripts.languages.LuaScript;
import utilities.NoteVariables;
import game.TimeBar;
import flixel.tweens.FlxTween;
import flixel.FlxCamera;
import states.PlayState;
import flixel.FlxG;
import game.Conductor;
import game.StageGroup;
import game.Character;
import flixel.util.FlxColor;
import utilities.CoolUtil;
class EventHandler {
	static function getEase(ease:String, dir:String):Float->Float {
		var e = ease != null ? ease.toLowerCase().trim() : "linear";
		var d = dir != null ? dir.toLowerCase().trim() : "out";
		switch (e) {
			case "classic" | "smooth": e = "sine";
			case "smoother": e = "smootherstep";
		}
		return CoolUtil.easeFromString(e + d);
	}

static function applyCameraZoom(game:PlayState, zoomStr:String, extraStr:String) {
	var targetZoom:Float = Std.parseFloat(zoomStr);
	if (Math.isNaN(targetZoom)) targetZoom = game.defaultCamZoom;

	var parts = extraStr != null ? extraStr.split(",") : [];
	for (i in 0...parts.length) {
		parts[i] = StringTools.trim(parts[i]);
	}
	if (parts.length > 1 && !Math.isNaN(Std.parseFloat(parts[0]))) {
		var steps:Float = Std.parseFloat(parts[0]);
		var easeName:String = parts[1];
		var easeDir:String = parts.length > 2 ? parts[2] : "In";
		var camName:String = parts.length > 3 ? parts[3].toLowerCase() : "camgame";
		var targetCam = (camName == "camhud") ? game.camHUD : game.camGame;

		var duration:Float = steps * (Conductor.stepCrochet / 1000);
		if (duration > 0) {
			if (targetCam == game.camGame) {
				FlxTween.cancelTweensOf(game, ["defaultCamZoom"]);
				FlxTween.tween(game, {defaultCamZoom: targetZoom}, duration, {ease: getEase(easeName, easeDir)});
			} else if (targetCam == game.camHUD) {
				FlxTween.cancelTweensOf(game, ["defaultHudCamZoom"]);
				FlxTween.tween(game, {defaultHudCamZoom: targetZoom}, duration, {ease: getEase(easeName, easeDir)});
			}
			FlxTween.cancelTweensOf(targetCam, ["zoom"]);
			FlxTween.tween(targetCam, {zoom: targetZoom}, duration, {ease: getEase(easeName, easeDir)});
		} else {
			targetCam.zoom = targetZoom;
			if (targetCam == game.camGame)
				game.defaultCamZoom = targetZoom;
			if (targetCam == game.camHUD)
				game.defaultHudCamZoom = targetZoom;
		}
	} else {
		var hudZoom:Float = Std.parseFloat(extraStr);
		if (Math.isNaN(hudZoom)) hudZoom = 1;
		hudZoom = Math.min(Math.max(hudZoom, 0.7), 1.35);
		game.defaultCamZoom = targetZoom;
		game.defaultHudCamZoom = hudZoom;
	}
}


	static function applyCameraFocus(game:PlayState, targetStr:String, extraStr:String) {
    var parts = extraStr != null ? extraStr.split(",") : [];
    var c = targetStr != null ? targetStr.toLowerCase().trim() : "";

    var targetX:Float = 0;
    var targetY:Float = 0;
    var steps:Float = 4;
    var easeName:String = "CLASSIC";
    var easeDir:String = "In";
    var doTween:Bool = true;

    if (c == "1" || c == "bf" || c == "boyfriend" || c == "player" || c == "player1") {
        game.lastTurn = "bf";
        game.centerCamera = false;
        if (Options.getData("timeBarStyle").toLowerCase() == "leather engine")
            FlxTween.color(game.timeBar.bar, Conductor.crochet * 0.002, game.timeBar.bar.color, PlayState.boyfriend.barColor);
        steps = parts.length > 0 ? Std.parseFloat(parts[0]) : 4;
        easeName = parts.length > 1 ? parts[1] : "CLASSIC";
        easeDir = parts.length > 2 ? parts[2] : "In";
        var offX = parts.length > 3 ? Std.parseFloat(parts[3]) : 0;
        var offY = parts.length > 4 ? Std.parseFloat(parts[4]) : 0;
        doTween = parts.length > 5 ? (parts[5] == "true" || parts[5] == "1") : true;

        var camTarget = PlayState.boyfriend != null ? PlayState.boyfriend.getCameraCharacter() : null;
        if (camTarget != null) {
            var midPos = camTarget.getMidpoint();
            var stOff = game.stage != null ? game.stage.p1_Cam_Offset : null;
            var stX = stOff != null ? stOff.x : 0;
            var stY = stOff != null ? stOff.y : 0;
            targetX = midPos.x - 100 + camTarget.cameraOffset[0] + stX + ((Math.isNaN(offX)) ? offX : 0);
            targetY = midPos.y - 100 + camTarget.cameraOffset[1] + stY + ((Math.isNaN(offY)) ? offY : 0);
            midPos.put();
        }
        game.call("playerOneTurn", []);
        game.call("onCameraMove", ["bf"]);
    } else if (c == "0" || c == "dad" || c == "opponent" || c == "player2") {
       game.lastTurn = "dad";
        game.centerCamera = false;
        if (Options.getData("timeBarStyle").toLowerCase() == "leather engine")
            FlxTween.color(game.timeBar.bar, Conductor.crochet * 0.002, game.timeBar.bar.color, PlayState.dad.barColor);
        steps = parts.length > 0 ? Std.parseFloat(parts[0]) : 4;
        easeName = parts.length > 1 ? parts[1] : "CLASSIC";
        easeDir = parts.length > 2 ? parts[2] : "In";
        var offX = parts.length > 3 ? Std.parseFloat(parts[3]) : 0;
        var offY = parts.length > 4 ? Std.parseFloat(parts[4]) : 0;
        doTween = parts.length > 5 ? (parts[5] == "true" || parts[5] == "1") : true;

		var camTarget = PlayState.dad != null ? PlayState.dad.getCameraCharacter() : null;
		if (camTarget != null) {
			var midPos = camTarget.getMidpoint();
			var stOff = game.stage != null ? game.stage.p2_Cam_Offset : null;
			var stX = stOff != null ? stOff.x : 0;
			var stY = stOff != null ? stOff.y : 0;
			targetX = midPos.x + 150 + camTarget.cameraOffset[0] + stX + (!Math.isNaN(offX) ? offX : 0);
			targetY = midPos.y - 100 + camTarget.cameraOffset[1] + stY + (!Math.isNaN(offY) ? offY : 0);
			midPos.put();
		}
		game.call("playerTwoTurn", []);
		game.call("onCameraMove", ["dad"]);
} else if (c == "2" || c == "gf" || c == "girlfriend" || c == "player3") {
    game.lastTurn = "gf";
    game.centerCamera = false;
    steps = parts.length > 0 ? Std.parseFloat(parts[0]) : 4;
    easeName = parts.length > 1 ? parts[1] : "CLASSIC";
    easeDir = parts.length > 2 ? parts[2] : "In";
    var offX = parts.length > 3 ? Std.parseFloat(parts[3]) : 0;
    var offY = parts.length > 4 ? Std.parseFloat(parts[4]) : 0;
    doTween = parts.length > 5 ? (parts[5] == "true" || parts[5] == "1") : true;

    var camTarget = PlayState.gf != null ? PlayState.gf.getCameraCharacter() : null;
    if (camTarget != null) {
        var midPos = camTarget.getMidpoint();
        var stOff = (game.stage != null && game.stage.gf_Cam_Offset != null) ? game.stage.gf_Cam_Offset : null;
        var stX = stOff != null ? stOff.x : 0;
        var stY = stOff != null ? stOff.y : 0;
        targetX = midPos.x + camTarget.cameraOffset[0] + stX + (!Math.isNaN(offX) ? offX : 0);
        targetY = midPos.y + camTarget.cameraOffset[1] + stY + (!Math.isNaN(offY) ? offY : 0);
        midPos.put();
    }
    game.call("onCameraMove", ["gf"]);
} else if (c == "3" || c == "center" || c == "middle" || c == "stage" || c == "both" || c == "") {
    game.lastTurn = "center";
    game.centerCamera = true;
    steps = parts.length > 0 ? Std.parseFloat(parts[0]) : 4;
    easeName = parts.length > 1 ? parts[1] : "CLASSIC";
    easeDir = parts.length > 2 ? parts[2] : "In";
    var offX = parts.length > 3 ? Std.parseFloat(parts[3]) : 0;
    var offY = parts.length > 4 ? Std.parseFloat(parts[4]) : 0;
    doTween = parts.length > 5 ? (parts[5] == "true" || parts[5] == "1") : true;

    var bfTarget = PlayState.boyfriend != null ? PlayState.boyfriend.getCameraCharacter() : null;
    var dadTarget = PlayState.dad != null ? PlayState.dad.getCameraCharacter() : null;
    var bfMidPos = bfTarget != null ? bfTarget.getMidpoint() : null;
    var dadMidPos = dadTarget != null ? dadTarget.getMidpoint() : null;
    var p1X = (bfMidPos != null && bfTarget != null) ? (bfMidPos.x - 100 + bfTarget.cameraOffset[0] + (game.stage != null && game.stage.p1_Cam_Offset != null ? game.stage.p1_Cam_Offset.x : 0)) : 0;
    var p1Y = (bfMidPos != null && bfTarget != null) ? (bfMidPos.y - 100 + bfTarget.cameraOffset[1] + (game.stage != null && game.stage.p1_Cam_Offset != null ? game.stage.p1_Cam_Offset.y : 0)) : 0;
    var p2X = (dadMidPos != null && dadTarget != null) ? (dadMidPos.x + 150 + dadTarget.cameraOffset[0] + (game.stage != null && game.stage.p2_Cam_Offset != null ? game.stage.p2_Cam_Offset.x : 0)) : 0;
    var p2Y = (dadMidPos != null && dadTarget != null) ? (dadMidPos.y - 100 + dadTarget.cameraOffset[1] + (game.stage != null && game.stage.p2_Cam_Offset != null ? game.stage.p2_Cam_Offset.y : 0)) : 0;
    if (bfMidPos != null) bfMidPos.put();
    if (dadMidPos != null) dadMidPos.put();

    targetX = (p1X + p2X) * 0.5 + (!Math.isNaN(offX) ? offX : 0);
    targetY = (p1Y + p2Y) * 0.5 + (!Math.isNaN(offY) ? offY : 0);
    game.call("onCameraMove", ["center"]);
} else {
    var posX = Std.parseFloat(targetStr);
    var posY = parts.length > 0 ? Std.parseFloat(parts[0]) : 0;
    if (Math.isNaN(posX) || Math.isNaN(posY)) return;
    steps = parts.length > 1 ? Std.parseFloat(parts[1]) : 4;
    easeName = parts.length > 2 ? parts[2] : "CLASSIC";
    easeDir = parts.length > 3 ? parts[3] : "In";
    doTween = parts.length > 4 ? (parts[4] == "true" || parts[4] == "1") : true;
    var isOffset = parts.length > 5 ? (parts[5] == "true" || parts[5] == "1") : false;
    targetX = isOffset ? (game.camFollow.x + posX) : posX;
    targetY = isOffset ? (game.camFollow.y + posY) : posY;
}

if (!doTween) {
    if (game.cameraSystem != null) game.cameraSystem.setTarget(targetX, targetY, false, true);
    game.camFollow.setPosition(targetX, targetY);
} else if (easeName.toUpperCase() != "CLASSIC" && steps > 0) {
    var duration = steps * (Conductor.stepCrochet / 1000);
    if (duration > 0 && game.cameraSystem != null) {
        game.cameraSystem.tweenTo(targetX, targetY, duration, getEase(easeName, easeDir));
    } else {
        if (game.cameraSystem != null) game.cameraSystem.setTarget(targetX, targetY, Options.getData("vsliceCamera"));
        game.camFollow.setPosition(targetX, targetY);
    }
} else {
    if (game.cameraSystem != null) game.cameraSystem.setTarget(targetX, targetY, false);
    game.camFollow.setPosition(targetX, targetY);
}
}



	public static function processEvent(game:PlayState, event:Array<Dynamic>) {
		switch (event[0].toLowerCase()) {
		
			case "hey!":
				var charString:String = event[2].toLowerCase();

				var char:Int = 0;

				if (charString == "bf" || charString == "boyfriend" || charString == "player" || charString == "player1")
					char = 1;

				if (charString == "gf" || charString == "girlfriend" || charString == "player3")
					char = 2;

				switch (char) {
					case 0:
						PlayState.boyfriend.playAnim("hey", true);
						PlayState.gf.playAnim("cheer", true);
					case 1:
						PlayState.boyfriend.playAnim("hey", true);
					case 2:
						PlayState.gf.playAnim("cheer", true);
				}
			case "set gf speed":
				if (Std.parseInt(event[2]) != null)
					game.gfSpeed = Std.parseInt(event[2]);
			case "character will idle":
				var char = PlayState.getCharFromEvent(event[2]);

				var funny = Std.string(event[3]).toLowerCase() == "true";

				char.shouldDance = funny;
			case "set camera zoom" | "camera zoom" | "zoomcamera":
				applyCameraZoom(game, event[2], event[3]);
			case "change character alpha":
				var char = PlayState.getCharFromEvent(event[2]);

				var alphaVal:Float = Std.parseFloat(event[3]);

				if (Math.isNaN(alphaVal))
					alphaVal = 0.5;

				char.alpha = alphaVal;
			case "play character animation":
				var character:Character = PlayState.getCharFromEvent(event[2]);

				var anim:String = "idle";

				if (event[3] != "")
					anim = event[3];

				character.playAnim(anim, true);
			case "camera flash":
				var time = Std.parseFloat(event[3]);

				if (Math.isNaN(time))
					time = 1;

				if (Options.getData("flashingLights"))
					game.camGame.flash(FlxColor.fromString(event[2].toLowerCase()), time, () -> {}, true);
				case "set camera position" | "camera position" | "focuscamera" | "camera movement":
					applyCameraFocus(game, Std.string(event[2]), Std.string(event[3]));
				case "camera follow pos":
					if ((event[2] == null || event[2] == "") && (event[3] == null || event[3] == "")) {
						game.turnChange(game.lastTurn != "" ? game.lastTurn : "dad");
					} else {
						applyCameraFocus(game, Std.string(event[2]), Std.string(event[3]));
					}
				case "center camera" | "camera center" | "center_camera":
					var val = Std.string(event[2]).toLowerCase().trim();
					var enable = (val == "" || val == "true" || val == "1" || val == "on");
					game.centerCamera = enable;
					if (enable) {
						applyCameraFocus(game, "center", Std.string(event[3]));
					} else {
						game.turnChange(game.lastTurn != "" ? game.lastTurn : "dad");
					}
				case "health drain":
					var drain:Float = Std.parseFloat(event[2]);
					if (!Math.isNaN(drain)) {
						game.healthDrainAmount = drain;
					}
			case "camera fade":
				var time = Std.parseFloat(event[3]);

				if (Math.isNaN(time))
					time = 1;

				if (Options.getData("flashingLights"))
					game.camGame.fade(FlxColor.fromString(event[2].toLowerCase()), time, false, () -> {}, true);
			
			case "add camera zoom":
				if (game.cameraZooms && ((FlxG.camera.zoom < 1.35 && game.camZooming) || !game.camZooming)) {
					var addGame:Float = Std.parseFloat(event[2]);
					var addHUD:Float = Std.parseFloat(event[3]);

					if (Math.isNaN(addGame))
						addGame = 0.015;

					if (Math.isNaN(addHUD))
						addHUD = 0.03;

					FlxG.camera.zoom = Math.min(FlxG.camera.zoom + addGame * game.cameraZoomStrength, 1.35);
					game.camHUD.zoom = Math.min(Math.max(game.camHUD.zoom + addHUD * game.cameraZoomStrength, 0.7), 1.35);
				}
			case "screen shake":
				if (Options.getData("screenShakes")) {
					var valuesArray:Array<String> = [event[2], event[3]];
					var targetsArray:Array<FlxCamera> = [game.camGame, game.camHUD];

					for (i in 0...targetsArray.length) {
						var split:Array<String> = valuesArray[i].split(',');
						var duration:Float = 0;
						var intensity:Float = 0;

						if (split[0] != null)
							duration = Std.parseFloat(split[0].trim());
						if (split[1] != null)
							intensity = Std.parseFloat(split[1].trim());
						if (Math.isNaN(duration))
							duration = 0;
						if (Math.isNaN(intensity))
							intensity = 0;

						if (duration > 0 && intensity != 0)
							targetsArray[i].shake(intensity, duration);
					}
				}
			case "change scroll speed":
				var duration:Float = Std.parseFloat(event[3]);

				if (Math.isNaN(duration))
					duration = 0;

				var funnySpeed = Std.parseFloat(event[2]);

				if (!Math.isNaN(funnySpeed)) {
					if (duration > 0)
						FlxTween.tween(game, {speed: funnySpeed}, duration);
					else
						game.speed = funnySpeed;
				}
			case "change camera speed":
				var speed:Float = Std.parseFloat(event[2]);
				if (Math.isNaN(speed))
					speed = 1;
				game.cameraSpeed = speed;
			case "change camera zoom speed":
				var speed:Float = Std.parseFloat(event[2]);
				if (Math.isNaN(speed))
					speed = 1;
				game.cameraZoomSpeed = speed;
			case "change camera zoom strength":
				var strength:Float = Std.parseFloat(event[2]);
				if (Math.isNaN(strength))
					strength = 1;
				game.cameraZoomStrength = strength;
				var rate:Float = Std.parseFloat(event[3]);
				if (Math.isNaN(rate))
					rate = 1;
				game.cameraZoomRate = rate;
			case "character will idle?":
				var char = PlayState.getCharFromEvent(event[2]);

				var funny = Std.string(event[3]).toLowerCase() == "true";

				char.shouldDance = funny;
			case "change character":
				if (Options.getData("charsAndBGs"))
					game.cacheEventCharacter(event);
			case "change stage":
				if (Options.getData("charsAndBGs")) {
					game.removeBgStuff();

					if (game.scripts.exists(game.stage.stage)) {
						game.scripts.get(game.stage.stage).call("onDestroy", []);
						game.scripts.remove(game.stage.stage);
					}

					game.stage.active = false;

					game.stage.visible = false;
					game.stage.foregroundSprites.visible = false;
					game.stage.infrontOfGFSprites.visible = false;

					game.stage = game.stageMap.get(event[2]);

					if (game.stage.stageScript != null) {
						game.stage.stageScript.executeOn = STAGE;
						game.scripts.set(game.stage.stage, game.stage.stageScript);
					}

					game.stage.visible = true;
					game.stage.foregroundSprites.visible = true;
					game.stage.infrontOfGFSprites.visible = true;
					game.stage.active = true;

					game.defaultCamZoom = game.stage.camZoom;

					game.camGame.bgColor = FlxColor.fromString(game.stage.stageData.backgroundColor ?? "#000000");

					game.call("create", [game.stage.stage], STAGE);
					game.call("createStage", [game.stage.stage]);

					#if LUA_ALLOWED
					if (game.stage.stageScript != null) {
						if (game.stage.stageScript is LuaScript)
							game.stage.stageScript.setup();
					}
					#end

					game.call("start", [game.stage.stage], STAGE);

					game.addBgStuff();
				}
			case "change keycount":
				var newPlayerKeyCount:Int = Std.parseInt(event[2]);
				var newKeyCount:Int = Std.parseInt(event[3]);
				if (newPlayerKeyCount < 1 || Math.isNaN(newPlayerKeyCount))
					newPlayerKeyCount = 1;

				if (newKeyCount < 1 || Math.isNaN(newKeyCount))
					newKeyCount = 1;

				PlayState.SONG.keyCount = newKeyCount;
				PlayState.SONG.playerKeyCount = newPlayerKeyCount;
				PlayState.playerStrums.clear();
				PlayState.enemyStrums.clear();
				PlayState.strumLineNotes.clear();

				#if MODCHARTING_TOOLS
				if (game.playfieldRenderer != null) {
					game.playfieldRenderer = new modcharting.PlayfieldRenderer(PlayState.strumLineNotes, game.notes, game);
					game.playfieldRenderer.setMirrored(PlayState.characterPlayingAs == 1);
				}
				#end

				game.splash_group.clear();
				game.binds = Options.getData("binds", "binds")[PlayState.SONG.playerKeyCount - 1];
				if (Options.getData("middlescroll")) {
					game.generateStaticArrows(50, false);
					game.generateStaticArrows(0.5, true);
				} else {
					if (PlayState.characterPlayingAs == 0) {
						game.generateStaticArrows(0, false);
						game.generateStaticArrows(1, true);
					} else {
						game.generateStaticArrows(1, false);
						game.generateStaticArrows(0, true);
					}
				}
				#if MODCHARTING_TOOLS
				modcharting.NoteMovement.getDefaultStrumPos(game);
				#end
				#if LUA_ALLOWED
				game.set("playerKeyCount", newPlayerKeyCount);
				game.set("keyCount", newKeyCount);
				for (i in 0...PlayState.strumLineNotes.length) {
					var member = PlayState.strumLineNotes.members[i];

					game.set("defaultStrum" + i + "X", member.x);
					game.set("defaultStrum" + i + "Y", member.y);
					game.set("defaultStrum" + i + "Angle", member.angle);

					game.set("defaultStrum" + i, {
						x: member.x,
						y: member.y,
						angle: member.angle,
					});

					if (PlayState.enemyStrums.members.contains(member)) {
						game.set("enemyStrum" + i % PlayState.SONG.keyCount, {
							x: member.x,
							y: member.y,
							angle: member.angle,
						});
					} else {
						game.set("playerStrum" + i % PlayState.SONG.playerKeyCount, {
							x: member.x,
							y: member.y,
							angle: member.angle,
						});
					}
				}
				#end
			case "change ui skin":
				var noteskin:String = Std.string(event[2]);
				PlayState.SONG.ui_Skin = noteskin;
				game.setupUISkinConfigs(noteskin);
				var oldTimeBar = game.timeBar;
				game.timeBar = new TimeBar(PlayState.SONG, PlayState.storyDifficultyStr);
				game.timeBar.cameras = oldTimeBar.cameras;
				game.timeBar.x = oldTimeBar.x;
				game.timeBar.y = oldTimeBar.y;
				game.timeBar.alpha = oldTimeBar.alpha;
				game.insert(game.members.indexOf(oldTimeBar), game.timeBar);
				game.remove(oldTimeBar, true);
				oldTimeBar.destroy();

				PlayState.playerStrums.clear();
				PlayState.enemyStrums.clear();
				PlayState.strumLineNotes.clear();
				game.splash_group.clear();
				if (Options.getData("middlescroll")) {
					game.generateStaticArrows(50, false, false);
					game.generateStaticArrows(0.5, true, false);
				} else {
					if (PlayState.characterPlayingAs == 0) {
						game.generateStaticArrows(0, false, false);
						game.generateStaticArrows(1, true, false);
					} else {
						game.generateStaticArrows(1, false, false);
						game.generateStaticArrows(0, true, false);
					}
				}

				for (note in game.notes.members) {
					var oldAnim:String = note.animation.curAnim != null ? note.animation.curAnim.name : "default";
					note.frames = Note.getFrames(note);

					var lmaoStuff:Float = Std.parseFloat(game.ui_settings[0]) * (Std.parseFloat(game.ui_settings[2])
						- (Std.parseFloat(game.mania_size[(note.mustPress ? PlayState.SONG.playerKeyCount : PlayState.SONG.keyCount) - 1])));

					if (note.isSustainNote)
						note.scale.set(lmaoStuff,
							Std.parseFloat(game.ui_settings[0]) * (Std.parseFloat(game.ui_settings[2]) - (Std.parseFloat(game.mania_size[3]))));
					else
						note.scale.set(lmaoStuff, lmaoStuff);

					note.updateHitbox();

					note.antialiasing = game.ui_settings[3] == "true" && Options.getData("antialiasing");

					var localKeyCount:Int = note.mustPress ? note.song.playerKeyCount : note.song.keyCount;

					note.setupNoteAnimations(NoteVariables.animationDirections[localKeyCount - 1][note.noteData]);

					note.shader = note.affectedbycolor ? note.colorSwap.shader : null;

					if (note.animation.getByName(oldAnim) != null)
    					note.animation.play(oldAnim);
				}

				for (note in game.unspawnNotes) {
					var oldAnim:String = note.animation.curAnim != null ? note.animation.curAnim.name : "default";
					note.frames = Note.getFrames(note);

					var lmaoStuff:Float = Std.parseFloat(game.ui_settings[0]) * (Std.parseFloat(game.ui_settings[2])
						- (Std.parseFloat(game.mania_size[(note.mustPress ? PlayState.SONG.playerKeyCount : PlayState.SONG.keyCount) - 1])));

					if (note.isSustainNote)
						note.scale.set(lmaoStuff,
							Std.parseFloat(game.ui_settings[0]) * (Std.parseFloat(game.ui_settings[2]) - (Std.parseFloat(game.mania_size[3]))));
					else
						note.scale.set(lmaoStuff, lmaoStuff);

					note.updateHitbox();

					note.antialiasing = game.ui_settings[3] == "true" && Options.getData("antialiasing");

					var localKeyCount:Int = note.mustPress ? note.song.playerKeyCount : note.song.keyCount;

					
					note.setupNoteAnimations(NoteVariables.animationDirections[localKeyCount - 1][note.noteData]);

					note.shader = note.affectedbycolor ? note.colorSwap.shader : null;

					if (note.animation.getByName(oldAnim) != null)
    					note.animation.play(oldAnim);
				}
				game.set_speed(game.speed);
			// FNFC stuff
			case 'hscript call':
				var funcName:String = event[2];
				var funcArgs:String = event[3];
				var argsArray:Array<Dynamic> = (funcArgs != null && funcArgs != "") ? funcArgs.split(',') : [];
				game.call(funcName, argsArray);
			case 'playanimation':
				var character:Character = PlayState.getCharFromEvent(event[2]);

				var anim:String = "idle";

				var splitShit:Array<String> = event[3].split(',');

				if (splitShit[0] != "")
					anim = splitShit[0];

				character.playAnim(anim, splitShit[1] == "true");
			case 'scrollspeed':
				var splitValue1:Array<String> = event[2].split(',');
				var splitValue2:Array<String> = event[3].split(',');
				var duration:Float = Std.parseFloat(splitValue1[0]);

				if (duration == Math.NaN)
					duration = 0;

				var speed:Float = Std.parseFloat(splitValue1[1]);
				var absolute:Bool = splitValue2[2] == "true";

				for (notes in [game.notes.members, game.unspawnNotes]) {
					for (note in notes) {
						if (!absolute) {
							FlxTween.tween(note, {speed: note.originalSpeed * speed}, duration, {ease: CoolUtil.easeFromString(splitValue2[1])});
						} else {
							FlxTween.tween(note, {speed: speed}, duration, {ease: CoolUtil.easeFromString(splitValue2[1])});
						}
					}
				}
		}
	}
}