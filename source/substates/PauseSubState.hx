package substates;

import states.OptionsMenu;
import flixel.util.FlxStringUtil;
import flixel.FlxCamera;
import game.Conductor;
import states.FreeplayState;
import states.StoryMenuState;
import states.PlayState;
import ui.DesingText;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import openfl.utils.Assets;
import ui.Option;
import flixel.FlxSubState;
import flixel.math.FlxMath;
import states.GroupSelectState;
import states.PracticeState;
import game.FreeplaySong;
import shaders.Shaders.GreyscaleEffect;
import states.LoadingState;
import game.SongLoader;
import substates.BlockedAndErrorSubState;

using StringTools;

class PauseSubState extends MusicBeatSubstate {
	var desingTextStyle:Dynamic = {
		 songFont: "Ethnocentric-Regular.otf",
		outerBorderTop: "#000000",
		outerBorderBot: "#000000",
		midBorderTop: "#a7face",
		midBorderBot: "#32b7a0",
		innerBorderTop: "#393939",
		innerBorderBot: "#2e2d2d",
		outerBorderSize: 6,
		shadowAlpha:0
	};
	
    var greyscale:GreyscaleEffect;
	var grpMenuShit = new FlxTypedGroup<DesingText>();
	var curSelected = 0;
	var menu = "default";
	var warningAmountLols = 0;
	var curTime = Math.max(0, Conductor.songPosition);
	var holdTime = 0.0;
	var justPressedAcceptLol = true;
	var pauseCamera = new FlxCamera();
	var pauseMusic:FlxSound;
	var scoreWarning:FlxText;

	public var MAX_MUSIC_VOLUME = 0.5;
	public var MUSIC_INCREASE_SPEED = 0.02;
	var meta = PlayState.songMetadata;
	var info:Array<String> = [];
	var infoTexts:Array<FlxText> = [];


	var menus = [
		"default" => ['Resume', 'Restart Song', 'Quick Options', 'Play As', 'Edit Keybinds','Change Noteskin', 'Options', 'Exit To Menu'],
		"Quick Options" => ['Back', 'Bot', 'Auto Restart', 'No Miss', 'Ghost Tapping', 'No Death']
	];
	
    inline function makePanel(x:Float, y:Float, w:Int, h:Int, color:Int):FlxSprite {
        var s = new FlxSprite(x, y).makeGraphic(w, h, color);
        s.scrollFactor.set();
        s.shader = greyscale.shader;
        add(s);
        return s;
    }
	public function new() {
		super();
		greyscale = new GreyscaleEffect();
		
		if (meta != null) {
			if (meta.composer != null) info.push("Composer: " + meta.composer);
			if (meta.charter != null) info.push("Charter: " + meta.charter);
			if (meta.modcharter != null) info.push("Modcharter: " + meta.modcharter);
			if (meta.originalsong != null) info.push("Original Song: " + meta.originalsong);
		}
		var skin = PlayState.boyfriend.curCharacter;
		var path = Paths.music('breakfast' + (Assets.exists(Paths.music('breakfast-' + skin, 'shared')) ? '-' + skin : ''), 'shared');
		pauseMusic = new FlxSound().loadEmbedded(path, true, true);
		pauseMusic.volume = 0;
		pauseMusic.play();
		FlxG.sound.list.add(pauseMusic);

		pauseCamera.bgColor.alpha = 0;
		FlxG.cameras.add(pauseCamera, false);

		if (PlayState.chartingMode) {
			var opts = menus.get("default");
			opts.insert(opts.length - 1, "Skip Time");
			menus.set("default", opts);
		}


		

		var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		bg.alpha = 0.85;
		bg.scrollFactor.set();
		add(bg);

		
		var song = new FlxText(20, 15, 0, PlayState.SONG.song, 32);
		song.setFormat(Paths.font("Ethnocentric-Regular.otf"), 32, FlxColor.WHITE, RIGHT);
		song.x = FlxG.width - (song.width + 20);

		var diff = new FlxText(20, 47, 0, PlayState.storyDifficultyStr.toUpperCase(), 32);
		diff.setFormat(Paths.font('Ethnocentric-Regular.otf'), 32, FlxColor.WHITE, RIGHT);
		diff.x = FlxG.width - (diff.width + 20);
		
		var blueballedTxt = new FlxText(20, 115, 0, "Blueballed: " + PlayState.deathCounter, 32);
		blueballedTxt.setFormat(Paths.font('Ethnocentric-Regular.otf'), 32, FlxColor.YELLOW, RIGHT);
		blueballedTxt.x = FlxG.width - (blueballedTxt.width + 20);

		var panelWidth:Float = Math.max(song.width, diff.width);
		panelWidth = Math.max(panelWidth, blueballedTxt.width);
		var panelX:Float = FlxG.width - (panelWidth + 30);

		makePanel(
			Std.int(panelX),
			Std.int(song.y - 10),
			Std.int(panelWidth + 50), 
			Std.int((blueballedTxt.y + blueballedTxt.height + 10) - (song.y - 10)),
			FlxColor.BLACK
		);

		add(song);
		add(diff);
		add(blueballedTxt);

	
		scoreWarning = new FlxText(20, 79, 0, "Remember, changing options invalidates your score!", 32);
		scoreWarning.setFormat(Paths.font("Ethnocentric-Regular.otf"), 20, FlxColor.WHITE, RIGHT);
		scoreWarning.screenCenter(X);
		add(scoreWarning);

		

		add(grpMenuShit);
		
		var songData:FreeplaySong = PlayState.currentFreeplaySong;
		var renderKey = PlayState.songRender;

		if (renderKey != null && renderKey.length > 0) {
			var renderPath = Paths.gpuBitmap('freeplay/Renders/' + renderKey);
			if (Assets.exists(renderPath)) {
				var spriteToShow = new FlxSprite().loadGraphic(renderPath);
				spriteToShow.antialiasing = Options.getData("antialiasing");
					spriteToShow.x = FlxG.width - spriteToShow.width + 600;
				spriteToShow.y = 520;
				spriteToShow.scrollFactor.set();
				spriteToShow.alpha = 0;

				insert(members.indexOf(bg) + 1, spriteToShow);

				FlxTween.tween(
					spriteToShow,
					{ alpha: 1, y: 0 },
					1,
					{ ease: FlxEase.backInOut, startDelay: 0.2 }
				);
			}
		}

		
        greyscale.radius = 0.035; greyscale.borderSize = 0.0075; greyscale.smoothness = 0.001;greyscale.bordersEnabled = true; greyscale.update(0);
		var currentSong:FreeplaySong = PlayState.currentFreeplaySong;

		if (currentSong != null
			&& currentSong.difficulties != null
			&& currentSong.difficulties.length > 1)
		{
			var opts = menus.get("default");
			opts.insert(opts.length - 1, "Change Difficulty");
			menus.set("default", opts);
		}


		updateAlphabets();
		makePanel(
			-20,
			FlxG.height - 80,
			FlxG.width + 50,
			180,
			FlxColor.BLACK
		);
		var columnX:Array<Float> = [20, 640];
		var columnY:Array<Float> = [FlxG.height - 70, FlxG.height - 70];

		var enterOffset = 100;

		for (i in 0...info.length) {
			var column = Std.int(i / 2); 

			var txt = new FlxText(
				columnX[column],
				columnY[column] + enterOffset,
				560,
				info[i],
				16
			);

			txt.setFormat(
				Paths.font("Ethnocentric-Regular.otf"),
				16,
				FlxColor.WHITE,
				LEFT
			);

			txt.wordWrap = true;
			txt.alpha = 0;
			add(txt);
			infoTexts.push(txt);
			columnY[column] += txt.height + 5;
		}


		for (t in [song, diff, blueballedTxt, scoreWarning]) t.alpha = 0;
		 FlxTween.tween(bg, {alpha: 0.35}, 0.4, {ease: FlxEase.quartInOut});
		  FlxTween.tween(song, {alpha: 1, y: 20}, 0.4, {ease: FlxEase.quartInOut, startDelay: 0.3});
		   FlxTween.tween(diff, {alpha: 1, y: diff.y + 5}, 0.4, {ease: FlxEase.quartInOut, startDelay: 0.5}); 
		   FlxTween.tween(blueballedTxt, {alpha: 1, y: blueballedTxt.y + 5}, 0.4, {ease: FlxEase.quartInOut, startDelay: 0.6}); 
		   FlxTween.tween(scoreWarning, {alpha: 1, y: scoreWarning.y + 10}, 0.4, {ease: FlxEase.quartInOut, startDelay: 0.7});
		    FlxTween.tween(scoreWarning, {alpha: 0, y: scoreWarning.y - 10}, 0.4, {ease: FlxEase.quartInOut, startDelay: 4});
				for (i in 0...infoTexts.length) {
			var txt = infoTexts[i];

			FlxTween.tween(txt,{alpha: 1,y: txt.y - enterOffset},0.35,
				{
					ease: FlxEase.quartOut,
					startDelay: 0.4 + (i * 0.15)
				}
			);
		}


	

		cameras = PlayState.instance.usedLuaCameras ? [FlxG.cameras.list[FlxG.cameras.list.length - 1]] : [pauseCamera];
	}

	override function update(elapsed:Float) {
		if (pauseMusic != null && pauseMusic.volume < MAX_MUSIC_VOLUME)
			pauseMusic.volume += MUSIC_INCREASE_SPEED * elapsed;

		super.update(elapsed);

		if (!controls.ACCEPT) justPressedAcceptLol = false;
		if (controls.UP_P) changeSelection(-1);
		if (controls.DOWN_P) changeSelection(1);
		if (FlxG.mouse.wheel != 0) changeSelection(-Math.floor(FlxG.mouse.wheel));

		if (FlxG.keys.justPressed.F6) PlayState.instance.toggleBotplay();

		if (menus.get(menu)[curSelected].toLowerCase().contains("skip time"))
			handleSkipTime(elapsed);

		if (controls.ACCEPT && !justPressedAcceptLol) {
			justPressedAcceptLol = true;
			handleSelection(menus.get(menu)[curSelected].toLowerCase());
		}
	}

	function handleSkipTime(elapsed:Float) {
		if (controls.LEFT_P) {
			curTime -= 1000;
			holdTime = 0;
			updateAlphabets(false);
		}
		if (controls.RIGHT_P) {
			curTime += 1000;
			holdTime = 0;
			updateAlphabets(false);
		}

		if (controls.LEFT || controls.RIGHT) {
			holdTime += elapsed;
			if (holdTime > 0.5)
				curTime += 45000 * elapsed * (controls.LEFT ? -1 : 1);

			if (curTime >= FlxG.sound.music.length)
				curTime -= FlxG.sound.music.length;
			else if (curTime < 0)
				curTime += FlxG.sound.music.length;

			updateAlphabets(false);
		}
	}

	function handleSelection(sel:String) {
		var s = sel.toLowerCase().trim();
		if (s == "resume") { closePause(); return; }
		if (s == "restart song") { restartSong(); return; }
		if (s == "quick options") { switchMenu("Quick Options"); return; }
		if (s == "edit keybinds") { openSub(new ControlMenuSubstate()); return; }
		if (s == "change noteskin") { openSub(new UISkinSelect()); return;}
		if (s == "options") { openOptions(); return; }
		if (s == "back") { switchMenu("default"); return; }
		if (s == "exit to menu") { exitToMenu(); return; }
		if (s == "bot") { toggleOption("botplay", true); return; }
		if (s == "auto restart") { toggleOption("quickRestart"); return; }
		if (s == "no miss") { toggleOption("noHit"); return; }
		if (s == "ghost tapping") { toggleOption("ghostTapping", true); return; }
		if (s == "no death") { toggleOption("noDeath", true); return; }
		if (s == "skip time") { skipTimeAction(); return; }
		if (s.startsWith("play as")) {
			var current:Dynamic = utilities.Options.getData("playAs");
			var cur:String = Std.string(current).toLowerCase().trim();
			if (cur == "" || cur == "null") cur = "bf";

			if (cur == "bf")
				utilities.Options.setData("opponent", "playAs");
			else
				utilities.Options.setData("bf", "playAs");


			updateAlphabets(false);
			return;
		}
		if (s == "change difficulty") {
			openDifficultyMenu();
			return;
		}
			if (menu == "diffMenu" && s == "back") {
				menu = "default";
				updateAlphabets();
				return;
			}
		if (menu == "diffMenu") {
			var selected = menus.get("diffMenu")[curSelected];

			if (selected.toLowerCase() == "back") {
				menu = "default";
				curSelected = 0;
				updateAlphabets();
				return;
			}

			applyDifficulty(selected);
			return;
		}

	}
	function openDifficultyMenu() {
		var currentSong:FreeplaySong = PlayState.currentFreeplaySong;
		if (currentSong == null) return;

		var diffs = currentSong.difficulties;
		if (diffs == null || diffs.length <= 1) return;

		menu = "diffMenu";
		menus.set("diffMenu", ["Back"].concat(diffs));
		curSelected = 0;
		updateAlphabets(false);
	}

	function applyDifficulty(newDiff:String) {
		newDiff = newDiff.toLowerCase();
		if (PlayState.storyDifficultyStr.toLowerCase() == newDiff) return;

		var songName:String = PlayState.SONG.song.toLowerCase();

		if (!CoolUtil.songExists(songName, newDiff)) {
			var sub = new BlockedAndErrorSubState(
				"Chart for difficulty '" + newDiff.toUpperCase() + "' does not exist!",
				"Leather Engine's No Crash, We Help Fix Stuff Tool"
			);
			sub.cameras = cameras;
			openSubState(sub);
			return;
		}

		var newSong = SongLoader.loadFromJson(newDiff, songName);

		if (!Assets.exists(Paths.inst(newSong.song, newDiff))) {
			var sub2 = new BlockedAndErrorSubState(
				"Your song seems to not have an Inst.ogg for this difficulty!",
				"Leather Engine's No Crash, We Help Fix Stuff Tool"
			);
			sub2.cameras = cameras;
			openSubState(sub2);
			return;
		}

		PlayState.SONG = newSong;
		PlayState.storyDifficultyStr = newDiff;

		stopPauseMusic();
		LoadingState.loadAndSwitchState(() -> new PlayState());
	}

	function toggleOption(opt:String, invalidate:Bool = false) {
		utilities.Options.setData(!utilities.Options.getData(opt), opt);
		if (invalidate || opt != "quickRestart") PlayState.SONG.validScore = false;
		showWarning();
	}

	function showWarning() {
		FlxTween.tween(scoreWarning, {alpha: 1}, 0.4, {ease: FlxEase.quartInOut});
		FlxTween.tween(scoreWarning, {alpha: 0}, 0.4, {ease: FlxEase.quartInOut, startDelay: 3});
		warningAmountLols++;
	}

	function closePause() {
		stopPauseMusic();
		PlayState.instance.call("onResume", []);
		close();
	}

	function restartSong() {
		resetSongValues();
		if (PlayState.practiceMode) {
			PlayState.SONG.speed = PlayState.previousScrollSpeed;
			PlayState.startOnTime = PlayState.practiceStartTime;
		}

		stopPauseMusic();
		PlayState.deathCounter++;
		FlxG.resetState();
		
	}

	function openOptions() {
		stopPauseMusic();
		FlxG.switchState(() -> new PauseOptions());
		PlayState.chartingMode = false;
	}

	function exitToMenu() {
		stopPauseMusic();

		if (PlayState.chartingMode) {
			PlayState.chartingMode = PlayState.modchartingMode = false;
			PlayState.botUsed = PlayState.noDeathUsed = PlayState.tooSlow = false;
			FlxG.switchState(() -> new toolbox.CharterSelectionState());
			return;
		}

		PlayState.chartingMode = PlayState.modchartingMode = false;
		PlayState.botUsed = PlayState.noDeathUsed = PlayState.tooSlow = false;

		if (PlayState.practiceMode) {
			PlayState.practiceMode = false; 
			FlxG.switchState(new PracticeState());
		}
		else {
			FlxG.switchState(
				PlayState.isStoryMode
				? () -> new StoryMenuState()
				: new FreeplayState(GroupSelectState.groupID, GroupSelectState.groupSongs)
			);
		}
	}

	function skipTimeAction() {
		if (curTime < Conductor.songPosition) {
			PlayState.startOnTime = curTime;
			PlayState.SONG.speed = PlayState.previousScrollSpeed;
			PlayState.playCutscenes = true;
			PlayState.SONG.keyCount = PlayState.instance.ogKeyCount;
			PlayState.SONG.playerKeyCount = PlayState.instance.ogPlayerKeyCount;
			stopPauseMusic();
			FlxG.resetState();
		} else {
			if (curTime != Conductor.songPosition) {
				PlayState.instance.clearNotesBefore(curTime);
				PlayState.instance.setSongTime(curTime);
			}
			stopPauseMusic();
			close();
		}
	}

	function stopPauseMusic() {
		if (pauseMusic != null) {
			pauseMusic.stop();
			pauseMusic.destroy();
			FlxG.sound.list.remove(pauseMusic);
			pauseMusic = null;
		}
		if (pauseCamera != null) {
			if (FlxG.cameras != null && FlxG.cameras.list.contains(pauseCamera)) {
				FlxG.cameras.remove(pauseCamera, true);
			}
			pauseCamera = null;
		}
	}

	function switchMenu(newMenu:String) {
		menu = newMenu;
		updateAlphabets();
	}

	function openSub(sub:FlxSubState) {
		sub.cameras = [pauseCamera];
		openSubState(sub);
	}

	function resetSongValues() {
		PlayState.SONG.speed = PlayState.previousScrollSpeed;
		PlayState.SONG.keyCount = PlayState.instance.ogKeyCount;
		PlayState.SONG.playerKeyCount = PlayState.instance.ogPlayerKeyCount;
		PlayState.SONG.validScore = true;
	}
	var normalScale:Float = 0.85;
	var selectedScale:Float = 1.1; 

	function updateAlphabets(?jump:Bool = true) {
		grpMenuShit.clear();

		var playAs = utilities.Options.getData("playAs");
		if (playAs == null || playAs == "") {
			playAs = "bf";
			utilities.Options.setData("bf", "playAs");
		}

		var playAsText = playAs == "bf" ? "BF" : "Opponent";

		for (i in 0...menus.get(menu).length) {
			var item = menus.get(menu)[i];
			var displayText = item;

			if (item.toLowerCase().startsWith("play as")) {
				displayText = "Play As: " + playAsText;
			}

			var finalText = displayText;

			if (item.toLowerCase().contains("skip time")) {
				finalText =
					"Skip Time "
					+ FlxStringUtil.formatTime(Math.max(0, Math.floor(curTime / 1000)), false)
					+ " / "
					+ FlxStringUtil.formatTime(
						Math.max(0, Math.floor(FlxG.sound.music.length / 1000)),
						false
					);
			}

			var songText:DesingText = DesingText.createSongText(
				0,
				(70 * i) + 30,
				finalText,
				56,
				0,
				desingTextStyle,
				1.0
			);

			songText.scale.set(normalScale, normalScale);
			songText.isMenuItem = true;
			songText.targetY = i;
			songText.ID = i; 
			songText.updateHitbox();

			grpMenuShit.add(songText);
		}

		if (jump)
			curSelected = 0;
		else
			FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);

		changeSelection();
	}
	function changeSelection(change:Int = 0) {
		FlxG.sound.play(Paths.sound("scrollMenu"));

		curSelected = (curSelected + change + menus.get(menu).length) % menus.get(menu).length;

		var i = 0;
		for (item in grpMenuShit.members) {
			item.targetY = i - curSelected;

			var targetScale = (item.targetY == 0) ? selectedScale : normalScale;

			var centerX = item.x + item.width * 0.5;
			var centerY = item.y + item.height * 0.5;

			item.scale.set(targetScale, targetScale);
			item.updateHitbox();
			item.x = centerX - item.width * 0.5;
			item.y = centerY - item.height * 0.5;

			i++;
		}
	}

	override function destroy() {
		stopPauseMusic();
		super.destroy();
	}
}

class PauseOptions extends OptionsMenu {
	override public function goBack() {
		if (pageName != "Categories") {
			loadPage(cast(page.members[0], PageOption).pageName);
			return;
		}
		FlxG.switchState(() -> new PlayState());
	}
}
