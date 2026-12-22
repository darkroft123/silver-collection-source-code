package states;

#if linux
import hxgamemode.GamemodeClient;
#end
import lime.system.System;
import flixel.system.debug.log.LogStyle;
import flixel.math.FlxMath;
#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end
import utilities.PlayerSettings;
import shaders.NoteColors;
import modding.ModList;
import game.Highscore;
import utilities.PlayerSettings;
import utilities.Options;
import utilities.NoteVariables;
import substates.OutdatedSubState;
import modding.PolymodHandler;
import utilities.MusicUtilities;
import game.Conductor;
import ui.Alphabet;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.FlxSprite;
import flixel.addons.transition.FlxTransitionSprite.GraphicTransTileDiamond;
import flixel.addons.transition.FlxTransitionableState;
import flixel.addons.transition.TransitionData;
import flixel.graphics.FlxGraphic;
import flixel.group.FlxGroup;
import flixel.input.gamepad.FlxGamepad;
import flixel.math.FlxPoint;
import flixel.math.FlxRect;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import lime.app.Application;
import openfl.Assets;
import shaders.ColorSwapHSV;
import shaders.Stars;
import flixel.system.FlxSplash;
import haxe.Http;
using StringTools;

class TitleState extends MusicBeatState {
	public static var initialized:Bool = false;

	public var blackScreen:FlxSprite;
	public var credGroup:FlxGroup;
	public var textGroup:FlxGroup;
	var textPulseTime:Float = 0;
	public var estrellas:Stars;

	public var curWacky:Array<String> = [];

	public static var firstTimeStarting:Bool = false;
	public static var doneFlixelSplash:Bool = false;
	public var swagShader:ColorSwapHSV;

	public static var instance:TitleState = null;

	override public function create():Void {
		call('create');
		MusicBeatState.windowNameSuffix = "";
		instance = this;
		swagShader = new ColorSwapHSV();

		if (!firstTimeStarting) {
			persistentUpdate = true;
			persistentDraw = true;

			FlxG.fixedTimestep = false;

			NoteVariables.init();

			Options.init();
			#if android
			FlxG.android.preventDefaultKeys = [BACK];
			#end

			LogStyle.ERROR.throwException = Options.getData("throwExceptionOnError");

			FlxSprite.defaultAntialiasing = Options.getData("antialiasing");
			FlxG.stage.window.vsync = Options.getData("vSync");

			PlayerSettings.init();
			PlayerSettings.player1.controls.loadKeyBinds();

			Highscore.load();
			NoteColors.load();
			#if MODDING_ALLOWED
			ModList.load();
			#if (desktop || mobile)
			PolymodHandler.loadMods();
			#end

			MusicBeatState.windowNamePrefix = Options.getData("curMod");
			CoolUtil.setWindowIcon("mods/" + Options.getData("curMod") + "/_polymod_icon.png");
			Options.initModOptions();
			#end
			NoteVariables.init();
			Options.fixBinds();
			var fps:Int = Options.getData("maxFPS");
			if (fps > FlxG.drawFramerate) {
				FlxG.updateFramerate = fps;
				FlxG.drawFramerate = fps;
			} else {
				FlxG.drawFramerate = fps;
				FlxG.updateFramerate = fps;
			}

			#if FLX_NO_DEBUG
			if (Options.getData("flixelStartupScreen") && !doneFlixelSplash) {
				doneFlixelSplash = true;
				FlxG.switchState(() -> new FlxSplash(() -> new TitleState()));
				return;
			}
			#end

			if (Options.getData("flashingLights") == null)
				FlxG.switchState(() -> new FlashingLightsMenu());

			curWacky = FlxG.random.getObject(getIntroTextShit());

			super.create();

			#if DISCORD_ALLOWED
			if (Options.getData("discordRPC"))
				DiscordClient.startup();

			DiscordClient.loadModPresence();

			Application.current.onExit.add(function(exitCode) {
				DiscordClient.shutdown();

				#if linux
				if (GamemodeClient.request_end() != 0) {
					trace('Failed to request gamemode end: ${GamemodeClient.error_string()}...', ERROR);
					System.exit(1);
				} else {
					trace('Succesfully requested gamemode to end...');
				}
				#end

				for (key in Options.saves) {
					key?.close();
				}
			}, false, 100);
			#end

			firstTimeStarting = true;
		}

		new FlxTimer().start(1, function(tmr:FlxTimer) startIntro());
		call('createPost');
	}

		var titleText:FlxText;
	var titleBG:FlxSprite;
	var bg:FlxSprite;
	var logo:FlxSprite;
var logoBaseY:Float = 0;
var logoTime:Float = 0;

	public static var version:String = "vnull";

	public static inline function playTitleMusic() {
		FlxG.sound.playMusic(MusicUtilities.getTitleMusic(), 0);
	}

	public function startIntro() {
		if (!initialized) {
			call("startIntro");

			var diamond:FlxGraphic = FlxGraphic.fromClass(GraphicTransTileDiamond);
			diamond.persist = true;
			diamond.destroyOnNoUse = false;

			FlxTransitionableState.defaultTransIn = new TransitionData(FADE, FlxColor.BLACK, 1, new FlxPoint(0, -1), {asset: diamond, width: 32, height: 32},
				new FlxRect(-200, -200, FlxG.width * 1.4, FlxG.height * 1.4));
			FlxTransitionableState.defaultTransOut = new TransitionData(FADE, FlxColor.BLACK, 0.7, new FlxPoint(0, 1),
				{asset: diamond, width: 32, height: 32}, new FlxRect(-200, -200, FlxG.width * 1.4, FlxG.height * 1.4));

			transIn = FlxTransitionableState.defaultTransIn;
			transOut = FlxTransitionableState.defaultTransOut;

			playTitleMusic();
			Conductor.changeBPM(102);

			var now:Date = Date.now();

			if (((now.getDay() == 5 && now.getHours() >= 18) || Options.getData("nightMusic"))) {
				Conductor.changeBPM(117);
			}

			FlxG.sound.music.fadeIn(4, 0, 0.7);

			
			Main.toggleFPS(Options.getData("fpsCounter"));
			Main.toggleMem(Options.getData("memoryCounter"));
			Main.toggleVers(Options.getData("versionDisplay"));
			Main.toggleLogs(Options.getData("developer"));
			Main.changeFont(Options.getData("infoDisplayFont"));
			Main.toggleCommitHash(Options.getData("showCommitHash"));
			Main.toggleDiscord(Options.getData("showDiscord"));

			call("startIntroPost");
		}

		if (FlxG.sound.music == null || !FlxG.sound.music.playing) {
			playTitleMusic();
		}

		version = '${Application.current.meta.get('name')} ${CoolUtil.getCurrentVersion()}';

		call("createTitleAssets");

	
		bg = new FlxSprite().loadGraphic(Paths.gpuBitmap("mainmenu/sky"));
		bg.scale.set(1.5, 1.5);
		bg.updateHitbox();
		bg.screenCenter();
		add(bg);



	titleText = new FlxText(0, 0, 0, "PRESS ENTER TO PLAY", 40);
	titleText.setFormat(Paths.font("Contb___.ttf"), 40, FlxColor.BLACK, CENTER);
	titleText.updateHitbox();

	titleText.x = (FlxG.width - titleText.width) / 2;
	titleText.y = FlxG.height - titleText.height - 100;

	var bgWidth:Int = Std.int(titleText.width + 400);
	var bgHeight:Int = Std.int(titleText.height + 20);

	titleBG = new FlxSprite();

	if (Assets.exists(Paths.gpuBitmap("title/fondotexto")))
	{
		titleBG.loadGraphic(Paths.image("fondotexto"));
		titleBG.setGraphicSize(bgWidth, bgHeight);
		titleBG.updateHitbox();
	}
	else
	{
		titleBG.makeGraphic(bgWidth, bgHeight, FlxColor.WHITE);
	}

	titleBG.x = (FlxG.width - titleBG.width) / 2;
	titleBG.y = titleText.y - 10;



		add(titleBG);
		add(titleText);

		
	    logo = new FlxSprite(0, 0);
		logo.loadGraphic(Paths.gpuBitmap("mainmenu/logo"));
		logo.scale.set(1.25, 1.25);
		logo.updateHitbox();
		logo.screenCenter();
		logo.y -= 120;
		logoBaseY = logo.y;

		add(logo);


		add(titleText);

		credGroup = new FlxGroup();
		add(credGroup);
		textGroup = new FlxGroup();

		blackScreen = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		credGroup.add(blackScreen);

		call("createTitleAssetsPost");

		titleTextData = CoolUtil.coolTextFile(Paths.txt("titleText", "preload"));

		if (initialized) {
			skipIntro();
		}

		FlxG.mouse.visible = false;
		initialized = true;
	}

	public function getIntroTextShit():Array<Array<String>> {
		var fullText:String = Assets.getText(Paths.txt('introText'));

		var firstArray:Array<String> = fullText.split('\n');
		var swagGoodArray:Array<Array<String>> = [];

		for (i in firstArray) {
			swagGoodArray.push(i.split('--'));
		}

		return swagGoodArray;
	}

	public var transitioning:Bool = false;

	public override function update(elapsed:Float) {
		if (estrellas != null)
			estrellas.time += elapsed * 4;
		logoTime += elapsed;

		if (logo != null && !transitioning)
		{
			logo.y = logoBaseY + Math.sin(logoTime * 2) * 50;
			logo.angle = Math.sin(logoTime * 2) * 2.5 - 2.5;
		}

		textPulseTime += elapsed;

	var pulse = (Math.sin(textPulseTime * 2) + 1) / 2;
	var alphaValue = 0.6 + pulse * 0.4;

	if (titleBG != null)
		titleBG.alpha = alphaValue;

	if (titleText != null)
		titleText.alpha = alphaValue;


		if (controls.LEFT)
			swagShader.hue -= elapsed * 0.1;

		if (controls.RIGHT)
			swagShader.hue += elapsed * 0.1;

		#if MODDING_ALLOWED
		if (FlxG.keys.justPressed.TAB && !transitioning) {
			openSubState(new modding.SwitchModSubstate());
			persistentUpdate = false;
		}
		#end

		if (FlxG.sound.music != null)
			Conductor.songPosition = FlxG.sound.music.time;

		if (FlxG.keys.justPressed.F)
			FlxG.fullscreen = !FlxG.fullscreen;

		var pressedEnter:Bool = FlxG.keys.justPressed.ENTER || FlxG.mouse.justPressed;

		var gamepad:FlxGamepad = FlxG.gamepads.lastActive;

		if (gamepad != null)
		{
			if (gamepad.justPressed.START)
				pressedEnter = true;

			#if switch
			if (gamepad.justPressed.B)
				pressedEnter = true;
			#end
		}

		if (pressedEnter && !transitioning && skippedIntro) {
			if (titleText != null && titleText.animation != null && titleText.animation.getByName('press') != null)
				titleText.animation.play('press');

			if (Options.getData("flashingLights"))
				FlxG.camera.flash(FlxColor.WHITE, 1);

			FlxG.sound.play(Paths.sound('confirmMenu'), 0.7);

			transitioning = true;

			FlxTween.tween(FlxG.camera, {zoom: 1.25}, 1.4, {ease: FlxEase.quadInOut});
			if (bg != null)
				FlxTween.tween(bg.scale, {x: 1.9, y: 1.9}, 1.4, {ease: FlxEase.quadInOut});
			if (logo != null)
				FlxTween.tween(logo, {y: logo.y - 450, alpha: 0}, 1.1, {ease: FlxEase.backIn});
			if (titleText != null)
				FlxTween.tween(titleText, {alpha: 0}, 0.5, {ease: FlxEase.quadOut});
			if (titleBG != null)
				FlxTween.tween(titleBG, {alpha: 0}, 0.5, {ease: FlxEase.quadOut});

			call("checkForUpdate");
			#if CHECK_FOR_UPDATES
			if (Options.getData("checkForUpdates")) {
				trace("Checking for updates...");
				new FlxTimer().start(2, (tmr:FlxTimer) -> {
					var http:Http = new Http("https://raw.githubusercontent.com/darkroft123/silver-collection-source-code/main/version.txt");
					http.onData = (data:String) -> {
						data = data.trim();
						var curVer:String = CoolUtil.getCurrentVersion().trim();
						var cleanData:String = data;
						while (cleanData.toLowerCase().startsWith("v") || cleanData.startsWith("-") || cleanData.startsWith(" ")) {
							cleanData = cleanData.substring(1).trim();
						}
						var cleanCurVer:String = curVer;
						while (cleanCurVer.toLowerCase().startsWith("v") || cleanCurVer.startsWith("-") || cleanCurVer.startsWith(" ")) {
							cleanCurVer = cleanCurVer.substring(1).trim();
						}
						var isSemver:Bool = cleanData.length > 0 && cleanData.length <= 20 && !cleanData.contains("<") && !cleanData.contains("404");
						if (isSemver && cleanCurVer.toLowerCase() != cleanData.toLowerCase()) {
							trace('Outdated Version Detected! ' + data + ' != ' + curVer, WARNING);
							Main.display.version += ' - UPDATE AVALIABLE (${data})';
							FlxG.switchState(() -> new OutdatedSubState(data));
						} else {
							FlxG.switchState(() -> new MainMenuState());
						}
					}

					http.onError = (error:String) -> {
						trace(error, ERROR);
						FlxG.switchState(() -> new MainMenuState()); // fail so we go anyway
					}

					http.request();
				});
			} else {
				new FlxTimer().start(2, (tmr:FlxTimer) -> {
					FlxG.switchState(() -> new MainMenuState());
				});
			}
			#else
			new FlxTimer().start(2, (tmr:FlxTimer) -> {
				FlxG.switchState(() -> new MainMenuState());
			});
			#end
		}

		if (pressedEnter && !skippedIntro) {
			skipIntro();
		}

		super.update(elapsed);
		call("update", [elapsed]);
	}

	public function createCoolText(textArray:Array<String>) {
		call("createCoolText", textArray);
		for (i in 0...textArray.length) {
			addMoreText(textArray[i]);
		}
		call("createCoolTextPost", textArray);
	}

	public function addMoreText(text:String) {
		call("addMoreText", [text]);
		var coolText:Alphabet = new Alphabet(0, 0, text.toUpperCase(), true, false);
		coolText.screenCenter(X);
		coolText.y += (textGroup.length * 60) + 200;
		credGroup.add(coolText);
		textGroup.add(coolText);
		call("addMoreTextPost", [text]);
	}

	public function deleteCoolText() {
		call("deleteCoolText");
		if (textGroup?.members != null) {
			while (textGroup.members.length > 0) {
				credGroup.remove(textGroup.members[0], true);
				textGroup.remove(textGroup.members[0], true);
			}
		}
		call("deleteCoolTextPost");
	}

	public function textDataText(line:Int) {
		if (titleTextData == null || line < 0) {
			return;
		}

		var lineText:Null<String> = titleTextData[line];
		if (lineText == null) {
			return;
		}

		if (lineText.contains("~")) {
			createCoolText(lineText.split("~"));
		} else {
			addMoreText(lineText);
		}
	}

	public var titleTextData:Array<String>;

	override function beatHit() {
		super.beatHit();



	

		if (skippedIntro) {
			return;
		}

		switch (curBeat) {
			case 1:
				textDataText(0);
			case 3:
				textDataText(1);
			case 4:
				deleteCoolText();
			case 5:
				textDataText(2);
			case 7:
				textDataText(3);
			case 8:
				deleteCoolText();
			case 9:
				if (curWacky[0] != null) {
					createCoolText([curWacky[0]]);
				}
			case 11:
				if (curWacky[1] != null) {
					addMoreText(curWacky[1]);
				}
			case 12:
				deleteCoolText();
			// yipee
			case 13 | 14 | 15:
				textDataText(curBeat - 9);
			case 16:
				skipIntro();
		}

		MusicBeatState.windowNameSuffix = skippedIntro ? "" : " " + Std.string(FlxMath.bound(16 - curBeat, 1, 15));

		call("beatHit");
	}

	public var skippedIntro:Bool = false;

	public function skipIntro():Void {
		call("skipIntro");
		if (!skippedIntro) {
			MusicBeatState.windowNameSuffix = "";

			if (Options.getData("flashingLights"))
				FlxG.camera.flash(FlxColor.WHITE, 4);

			remove(credGroup);
			skippedIntro = true;
		}
		call("skipIntroPost");
	}
}
