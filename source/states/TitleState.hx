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
import utilities.Options;
import utilities.NoteVariables;
import substates.OutdatedSubState;
import substates.DevBuildSubState;
import modding.PolymodHandler;
import utilities.MusicUtilities;
import game.Conductor;
import ui.Alphabet;
import flixel.FlxG;
import flixel.FlxSprite;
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

import flixel.system.FlxSplash;
import haxe.Http;
import flixel.perspective.PerspectiveSprite;
import flixel.text.FlxText;
import utilities.SpecialDate;
import haxe.Json;
import utilities.GameJoltUtil;
import utilities.MusicTransition;
import utilities.DevList;
import ui.DevWatermark;
using StringTools;

class TitleState extends MusicBeatState {
	public static var initialized:Bool = false;
	public static var firstTimeStarting:Bool = false;
	public static var doneFlixelSplash:Bool = false;

	public static var instance:TitleState = null;
	public var bars:Array<FlxSprite> = [];

	public var logoBl:PerspectiveSprite;
	public var titleText:FlxText;
	public static var version:String = "vnull";
	public var transitioning:Bool = false;
	public var skippedIntro:Bool = false;

	public static inline function playTitleMusic() {
		MusicTransition.to(MusicUtilities.getTitleMusic(), 0.7, false, 4.0);
	}

	function tryAutoLogin():Void
	{
		var savedUser = Options.getData("gjUser", "gamejolt");
		var savedToken = Options.getData("gjToken", "gamejolt");
		if (savedUser == null || savedToken == null || savedUser == "" || savedToken == "") return;

		GameJoltUtil.authUser(savedUser, savedToken, function()
		{
			trace("GameJolt auto-login success: " + savedUser);
		}, function(msg)
		{
			trace("GameJolt auto-login failed: " + msg);
		});
	}

	inline function switchToMainMenu(delay:Float = 2):Void {
		new FlxTimer().start(delay, (_) -> FlxG.switchState(() -> new MainMenuState()));
	}
	

	static var _deferredInitStarted:Bool = false;

	override public function create():Void {

		initialized = false;
		skippedIntro = false;
		transitioning = false;
		bars = [];

		call('create');
		MusicBeatState.windowNameSuffix = "";
		
		instance = this;

		super.create();

		if (DevList.isDevVersion()) {
			if (!DevList.isCurrentUserDev()) {
				FlxG.switchState(() -> new LoginState());
				return;
			} else {
				DevWatermark.show(Options.currentUser);
			}
		}

		if (!firstTimeStarting) {
			firstTimeStarting = true;
			persistentUpdate = true;
			persistentDraw = true;

			FlxG.fixedTimestep = false;

			Options.init();

			LogStyle.ERROR.throwException = Options.getData("throwExceptionOnError");
			FlxSprite.defaultAntialiasing = Options.getData("antialiasing");
			FlxG.stage.window.vsync = Options.getData("vSync");

			PlayerSettings.init();
			PlayerSettings.player1.controls.loadKeyBinds();

			var fps:Int = Options.getData("maxFPS");
			FlxG.updateFramerate = fps;
			FlxG.drawFramerate = fps;

			#if FLX_NO_DEBUG
			if (Options.getData("flixelStartupScreen") && !doneFlixelSplash) {
				doneFlixelSplash = true;
				FlxG.switchState(() -> new FlxSplash(() -> new TitleState()));
				return;
			}
			#end

			if (Options.getData("flashingLights") == null)
				FlxG.switchState(() -> new FlashingLightsMenu());
		}

		GameJoltUtil.init();

		if (!_deferredInitStarted) {
			_deferredInitStarted = true;
			new FlxTimer().start(0, function(_) {
				NoteVariables.init();
				Highscore.load();
				NoteColors.load();

				#if MODDING_ALLOWED
				ModList.load();
				PolymodHandler.loadMods();
				MusicBeatState.windowNamePrefix = Options.getData("curMod");
				CoolUtil.setWindowIcon("mods/" + Options.getData("curMod") + "/_polymod_icon.png");
				Options.initModOptions();
				#end

				Options.fixBinds();

				#if DISCORD_ALLOWED
				if (Options.getData("discordRPC"))
					DiscordClient.startup();

				DiscordClient.loadModPresence();
				#end

				Application.current.onExit.add(function(exitCode) {
					GameJoltUtil.closeSessions();

					#if DISCORD_ALLOWED
					DiscordClient.shutdown();
					#end

					#if linux
					if (GamemodeClient.request_end() != 0) {
						trace('Failed to request gamemode end: ${GamemodeClient.error_string()}...', ERROR);
						System.exit(1);
					}
					#end

					for (key in Options.saves) {
						key?.close();
					}
				}, false, 100);


			});
		}

		new FlxTimer().start(0.05, (_) -> {
			tryAutoLogin();
			startIntro();
		});
		call('createPost');
	}

	public function startIntro() {
		var dogEvent:Bool = SpecialDate.matches(4) && Options.getData("???");
		if (!initialized) {
			call("startIntro");

			FlxTransitionableState.defaultTransOut = new TransitionData(
				FADE,
				FlxColor.BLACK,
				1
			);

			FlxTransitionableState.defaultTransIn = new TransitionData(
				FADE,
				FlxColor.BLACK,
				0.7
			);

			transIn = FlxTransitionableState.defaultTransIn;
			transOut = FlxTransitionableState.defaultTransOut;



			if (dogEvent)
			{
				MusicTransition.to(Paths.music("phonksito"), 0.7, false, 4.0);
				Conductor.changeBPM(120);
			}
			else
			{
				playTitleMusic();
				Conductor.changeBPM(102);

				if (SpecialDate.matches(5,22) || Options.getData("nightMusic"))
				{
					Conductor.changeBPM(117);
				}
			}

			Main.toggleFPS(Options.getData("fpsCounter"));
			Main.toggleMem(Options.getData("memoryCounter"));
			Main.toggleVers(Options.getData("versionDisplay"));
			Main.toggleLogs(Options.getData("developer"));
			Main.changeFont(Options.getData("infoDisplayFont"));
			Main.toggleCommitHash(Options.getData("showCommitHash"));
			Main.toggleDiscord(Options.getData("showDiscord"));

			call("startIntroPost");
		}

		if (FlxG.sound.music == null || !FlxG.sound.music.playing)
		{
			if (dogEvent)
				MusicTransition.to(Paths.music("phonksito"), 0.7, false, 4.0);
			else
				playTitleMusic();
		}

		version = '${Application.current.meta.get('name')} ${CoolUtil.getCurrentVersion()}';

		call("createTitleAssets");

		var bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF0D0D15);
		add(bg);

		var orb1 = new FlxSprite(-150, -150);
		orb1.makeGraphic(500, 500, FlxColor.TRANSPARENT);
		flixel.util.FlxSpriteUtil.drawCircle(orb1, 250, 250, 240, 0xFFFF6B35);
		orb1.alpha = 0.08;
		orb1.blend = openfl.display.BlendMode.ADD;
		add(orb1);

		var orb2 = new FlxSprite(FlxG.width - 350, FlxG.height - 350);
		orb2.makeGraphic(500, 500, FlxColor.TRANSPARENT);
		flixel.util.FlxSpriteUtil.drawCircle(orb2, 250, 250, 240, 0xFF00FFD2);
		orb2.alpha = 0.08;
		orb2.blend = openfl.display.BlendMode.ADD;
		add(orb2);

		// Premium gentle drift animations for the orbs
		FlxTween.tween(orb1, {x: -120, y: -120}, 8, {type: PINGPONG, ease: FlxEase.quadInOut});
		FlxTween.tween(orb2, {x: FlxG.width - 380, y: FlxG.height - 380}, 10, {type: PINGPONG, ease: FlxEase.quadInOut});

		logoBl = new PerspectiveSprite(320, 150);
		logoBl.scale.set(0.7, 0.7);

		if (dogEvent)
		{
			logoBl.x += 120;
			logoBl.frames = Paths.getSparrowAtlas("title/Dog");
			logoBl.animation.addByPrefix("bump", "bump", 12);
		}
		else
		{
			logoBl.frames = Paths.getSparrowAtlas("title/logoBumpin");
			logoBl.animation.addByPrefix("bump", "logo bumpin", 24);
		}

		logoBl.animation.play("bump");
		logoBl.updateHitbox();
		logoBl.z = 800;
		logoBl.alpha = 0;
		add(logoBl);

		for (i in 0...2) {
			var topBar = i == 0;
			var initialY = topBar ? -150 : FlxG.height;
			var b = new FlxSprite(0, initialY).makeGraphic(FlxG.width, 150, 0xFF000000);
			b.scrollFactor.set();
			add(b);
			bars.push(b);
		}

		titleText = new FlxText(100, FlxG.height * 0.85, 0, "PRESS ENTER TO BEGIN", 48);
		titleText.setFormat("consola.ttf", 48, FlxColor.BLACK, "center");
		titleText.antialiasing = true;
		titleText.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.WHITE, 1.5);
		titleText.updateHitbox();
		titleText.screenCenter(X);

		add(titleText);

		if (initialized) {
			skipIntro();
		}

		FlxG.mouse.visible = false;
		initialized = true;
	}
	public override function update(elapsed:Float) {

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

		for (touch in FlxG.touches.list) {
			if (touch.justPressed) {
				pressedEnter = true;
				break;
			}
		}

		var gamepad:FlxGamepad = FlxG.gamepads.lastActive;
		if (gamepad != null && gamepad.justPressed.START)
			pressedEnter = true;

		if (pressedEnter && !transitioning && skippedIntro) {

			if (Options.getData("flashingLights"))
				FlxG.camera.flash(FlxColor.WHITE, 1);

			FlxG.sound.play(Paths.sound('confirmMenu'), 0.7);
			transitioning = true;

			if (CoolUtil.getCurrentVersion().toLowerCase().contains("dev")) {
				new FlxTimer().start(1, function(_) {
					FlxG.switchState(() -> new DevBuildSubState());
				});
				return;
			}

			call("checkForUpdate");

			#if CHECK_FOR_UPDATES
			if (Options.getData("checkForUpdates")) {
				trace("Checking for updates...");
				new FlxTimer().start(2, function(_) {
					sys.thread.Thread.create(() -> {
						var http:Http = new Http("https://raw.githubusercontent.com/darkroft123/darks-collection-v3.5---source-code/main/version.txt");

						http.onData = function(data:String) {
							if (CoolUtil.getCurrentVersion() != data) {
								trace('Outdated Version Detected! ' + data.trim() + ' != ' + CoolUtil.getCurrentVersion(), WARNING);
								Main.display.version += ' - UPDATE AVALIABLE (${data.trim()})';
								FlxG.switchState(() -> new OutdatedSubState(data.trim()));
							} else {
								switchToMainMenu(0);
							}
						};

						http.onError = function(error:String) {
							trace('HTTP update check failed: ' + error, WARNING);
							switchToMainMenu(0);
						};

						http.request();
					});
				});
			} else {
				switchToMainMenu();
			}
			#else
			switchToMainMenu();
			#end
		}

		if (pressedEnter && !skippedIntro) {
			skipIntro();
		}

		super.update(elapsed);
		call("update", [elapsed]);
	}

	override function beatHit() {
		super.beatHit();

		if (logoBl != null) {
			logoBl.animation.play('bump');
		}

		if (!skippedIntro) {
			skipIntro();
		}

		call("beatHit");
	}

	public function skipIntro():Void {
		call("skipIntro");

		if (skippedIntro) {
			call("skipIntroPost");
			return;
		}

		skippedIntro = true;
		MusicBeatState.windowNameSuffix = "";

		if (Options.getData("flashingLights"))
			FlxG.camera.flash(FlxColor.WHITE, 2);

		if (logoBl != null) {
			FlxTween.tween(logoBl, {z: 0}, 1.5, {ease: FlxEase.quadInOut, startDelay: 0.5});
			FlxTween.tween(logoBl, {alpha: 1}, 2, {ease: FlxEase.cubeIn, startDelay: 0.5});
		}

		if (bars.length > 0 && bars[0] != null)
			FlxTween.tween(bars[0], {y: 0}, 2, {ease: FlxEase.quadInOut});

		if (bars.length > 1 && bars[1] != null)
			FlxTween.tween(bars[1], {y: FlxG.height - 150}, 2, {ease: FlxEase.quadInOut});

		call("skipIntroPost");
	}

	override function destroy() {
		if (instance == this)
			instance = null;
		bars = [];
		super.destroy();
	}
}
