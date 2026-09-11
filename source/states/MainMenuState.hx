package states;

import sys.io.File;
import sys.FileSystem;
import haxe.Json;
#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end
#if MODDING_ALLOWED
import modding.PolymodHandler;
#end
import modding.scripts.languages.HScript;
import flixel.system.debug.interaction.tools.Tool;
import utilities.Options;
import flixel.util.FlxTimer;
import utilities.MusicUtilities;
import utilities.MusicTransition;
import lime.utils.Assets;
import flixel.FlxG;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.math.FlxMath;
import game.Conductor;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import openfl.display.BlendMode;
import flixel.perspective.PerspectiveSprite;
import flixel.perspective.PerspectiveText;
import game.FreeplaySong;
import flixel.sound.FlxSound;
import utilities.SpecialDate;
using utilities.BackgroundUtil;

typedef MenuOption = {
	var label:String;
	var side:String;
	var color:Int;
	var desc:String;
}

class MainMenuState extends MusicBeatState {
	public static final devBuild:Bool = true;
	public static var instance:MainMenuState = null;
	static var curSelected:Int = 0;

	public var menuItems:FlxTypedGroup<PerspectiveSprite>;
	public var textItems:FlxTypedGroup<PerspectiveText>;
	public var BG2:FlxSprite;

	var descText:FlxText;
	var descBaseY:Float;

	var memeButton:FlxSprite;
	var memeButtonText:FlxText;

	var memeButtonBaseScale:Float = 0.30;

	var memeSounds:Array<String> = [];
	var memeSoundsPlaying:Array<FlxSound> = [];

	public var optionShit:Array<MenuOption> = [
		{ label: "FREEPLAY", side: "right", color: 0x21E7BB, desc: "Play any unlocked song freely." },
		{ label: "OPTIONS", side: "right", color: 0xE72159, desc: "Adjust gameplay, controls and graphics." },
		{ label: "CREDITS", side: "left", color: 0xE76B21, desc: "The people who worked on Dark's Collection V3 - V3.5." },
		{ label: "AWARDS", side: "left", color: 0xE4D101, desc: "Achievements and hidden challenges." },
		{ label: "ONE-\nSHOTS", side: "right", color: 0x7601E4, desc: "One-shot challenges and bonus tracks." },
		{ label: "PRACTICES\nMODES", side: "left", color: 0x0121E4, desc: "Practice difficult sections and master \n hard drops without pressure." }
	];

	public var selectedImage:FlxSprite;
	var navigationOrder:Array<Int> = [];
	var baseX:Array<Float> = [];
	var sideByID:Array<String> = [];
	var baseTextX:Array<Float> = [];
	var baseIconX:Array<Float> = [];
	var chessAngle:Float = 0;

	public var logolol:FlxSprite;
	var selectedSomethin:Bool = false;

	public static var preloadedStyles:Array<Dynamic> = [];
	public static var keysArray:Array<Int> = [];
	public static var namesArray:Array<String> = [];
	public static var groupNames:Array<String> = [];

	override public function call(func:String, ?args:Array<Any>, ?executeOn:Dynamic):Void {
		if (stateScript != null)
			stateScript.call(func, args);
	}

	inline function getMSAA():Dynamic {
		return Options.getData("antialiasing");
	}

	inline function playScrollSound():Void {
		FlxG.sound.play(Paths.sound('scrollMenu'));
	}

	inline function addBar(y:Float, height:Int):Void {
		var b = new FlxSprite(0, y).makeGraphic(FlxG.width, height, 0xFF000000);
		b.scrollFactor.set();
		add(b);
	}

	inline function isMenuItemSelected(id:Int):Bool {
		return id < optionShit.length ? id == curSelected : (id - optionShit.length) == curSelected;
	}

	inline function getSideOffset(side:String, amount:Float, selected:Bool):Float {
		return selected ? (side == "right" ? amount : -amount) : 0;
	}

	inline function updateDescVisual():Void {
		descText.alpha += (1 - descText.alpha) * 0.15;
		descText.y += (descBaseY - descText.y) * 0.15;
	}

	function loadMemeSounds() {
		memeSounds = [];

		var i:Int = 1;
		while (true) {
			var soundName = "lol" + i;
			if (!Assets.exists(Paths.sound(soundName)))
				break;

			memeSounds.push(soundName);
			i++;
		}
	}

	function createMemeButton() {
		memeButton = new FlxSprite();
		memeButton.loadGraphic(Paths.gpuBitmap('mainmenu/Sections'));
		memeButton.scrollFactor.set();
		memeButton.antialiasing = getMSAA();
		memeButton.setGraphicSize(Std.int(memeButton.width * memeButtonBaseScale));
		memeButton.updateHitbox();
		memeButton.color = 0xFFFF0000;

		memeButton.x = (FlxG.width - memeButton.width) / 2;
		memeButton.y = 550;
		add(memeButton);

		memeButtonText = new FlxText(0, 0, 0, "V4 LEAKS", 32);
		memeButtonText.setFormat(
			Paths.font("Ethnocentric-Regular.otf"),
			32,
			FlxColor.WHITE,
			CENTER,
			FlxTextBorderStyle.OUTLINE,
			FlxColor.BLACK
		);
		memeButtonText.scrollFactor.set();
		memeButtonText.x = memeButton.x + (memeButton.width - memeButtonText.width) / 2;
		memeButtonText.y = memeButton.y + (memeButton.height - memeButtonText.height) / 2;
		add(memeButtonText);
	}

	function bumpMemeButton() {
		if (memeButton == null || memeButtonText == null)
			return;

		FlxTween.cancelTweensOf(memeButton.scale);
		FlxTween.cancelTweensOf(memeButtonText.scale);

		memeButton.scale.set(0.5, 0.5);
		memeButtonText.scale.set(1.2, 1.2);

		FlxTween.tween(memeButton.scale, { x: 0.30, y: 0.30 }, 0.1);
		FlxTween.tween(memeButtonText.scale, { x: 1, y: 1 }, 0.1);
	}

	function playRandomMemeSound() {
		if (memeSounds.length <= 0)
			return;

		var soundName = memeSounds[FlxG.random.int(0, memeSounds.length - 1)];
		var s = FlxG.sound.load(Paths.sound(soundName));

		s.onComplete = function() {
			var index = memeSoundsPlaying.indexOf(s);
			if (index != -1)
				memeSoundsPlaying.splice(index, 1);

			s.destroy();
		};

		memeSoundsPlaying.push(s);
		s.play();
	}

	function updateMemeSounds() {
		for (i in memeSoundsPlaying.length - 1...-1) {
			var s = memeSoundsPlaying[i];

			if (s == null || !s.playing) {
				if (s != null) {
					s.stop();
					s.destroy();
				}
				memeSoundsPlaying.splice(i, 1);
			}
		}
	}
	function checkMemeButtonClick() {
		if (memeButton == null || selectedSomethin)
			return;

		if (FlxG.mouse.overlaps(memeButton) && FlxG.mouse.justPressed) {
			bumpMemeButton();
			playRandomMemeSound();
		}
	}

	function getMenuIndexFromItemID(id:Int):Int {
		return id < optionShit.length ? id : id - optionShit.length;
	}

	function triggerCurrentSelection() {
		if (selectedSomethin)
			return;

		selectedSomethin = true;
		FlxG.sound.play(Paths.sound('confirmMenu'));
		FlxG.camera.flash(FlxColor.WHITE, 0.5);

		textItems.forEach(function(txt:FlxText) {
			if (curSelected != txt.ID) {
				FlxTween.tween(txt, { alpha: 0 }, 0.4, {
					ease: FlxEase.quadOut,
					onComplete: (_) -> txt.kill()
				});
			} else {
				if (Options.getData("flashingLights"))
					FlxFlicker.flicker(txt, 1, 0.06, false, false, (_) -> selectCurrent());
				else
					new FlxTimer().start(1, (_) -> selectCurrent(), 1);
			}
		});
	}

	function updateMouseMenuSelection() {
		if (selectedSomethin)
			return;

		for (item in menuItems) {
			if (item == null || !item.alive || !item.exists)
				continue;

			if (FlxG.mouse.overlaps(item)) {
				var newSelected = getMenuIndexFromItemID(item.ID);

				if (curSelected != newSelected) {
					curSelected = newSelected;
					playScrollSound();
					updateDescText();
					call("changeItem", [0]);
				}

				if (FlxG.mouse.justPressed)
					triggerCurrentSelection();

				break;
			}
		}
	}

	function updateMouseTextSelection() {
		if (selectedSomethin)
			return;

		for (txt in textItems) {
			if (txt == null || !txt.alive || !txt.exists)
				continue;

			if (FlxG.mouse.overlaps(txt)) {
				if (curSelected != txt.ID) {
					curSelected = txt.ID;
					playScrollSound();
					updateDescText();
					call("changeItem", [0]);
				}

				if (FlxG.mouse.justPressed)
					triggerCurrentSelection();

				break;
			}
		}
	}

	public function loadButtons(type:String) {
		selectedImage = new FlxSprite(0, 0);

		switch (type) {
			case "bg":
				var list:Array<String> = ["1", "2", "3", "4"];
				var suffix:String = "_" + list[FlxG.random.int(0, list.length - 1)];
				selectedImage.loadGraphic(Paths.gpuBitmap('mainmenu/' + type.toUpperCase() + suffix));
		}

		selectedImage.setGraphicSize(FlxG.width, FlxG.height);
		selectedImage.scrollFactor.set(0, 0);
		selectedImage.updateHitbox();
		add(selectedImage);
	}

	function createMenuVisuals() {
		menuItems = new FlxTypedGroup<PerspectiveSprite>();
		textItems = new FlxTypedGroup<PerspectiveText>();

		var rightCount:Int = 0;
		var leftCount:Int = 0;
		var msaa = getMSAA();

		for (i in 0...optionShit.length) {
			var option = optionShit[i];
			var right = option.side == "right";
			var posY = 60 + (right ? rightCount++ : leftCount++) * 160;
			var sectionX = right ? -280 : FlxG.width - 220;

			var section = new PerspectiveSprite(sectionX, posY);
			section.loadGraphic(Paths.gpuBitmap('mainmenu/Sections'));
			section.setGraphicSize(Std.int(section.width * 0.7));
			section.updateHitbox();
			section.scrollFactor.set();
			section.antialiasing = msaa;
			section.ID = i;
			section.angleY = right ? 45 : -45;
			section.color = option.color;

			baseX[i] = section.x;
			sideByID[i] = option.side;
			menuItems.add(section);

			var text = new PerspectiveText(0, section.y + section.height * 0.5 - 20, 0, option.label, 42);
			text.setFormat(Paths.font("Ethnocentric-Regular.otf"), 38, FlxColor.BLACK, CENTER);
			text.borderStyle = FlxTextBorderStyle.OUTLINE;
			text.borderColor = FlxColor.WHITE;
			text.borderSize = 2;
			text.scrollFactor.set();
			text.angleY = right ? 45 : -45;
			text.ID = i;

			if (option.label.indexOf("\n") != -1)
				text.y -= 20;

			var textOffsetX = right ? -120 : 120;
			text.x = section.x + section.width * 0.5 - text.width * 0.5 + textOffsetX;

			baseTextX[i] = text.x;
			textItems.add(text);

			var iconName = option.label == "???" ? "SOON" : option.label.replace("\n", "");
			var icon = new PerspectiveSprite();
			icon.loadGraphic(Paths.gpuBitmap('mainmenu/icons/' + iconName));
			icon.scrollFactor.set();
			icon.antialiasing = msaa;
			icon.setGraphicSize(Std.int(icon.width * 0.6));
			icon.angleY = right ? 45 : -45;
			icon.updateHitbox();
			icon.ID = i + optionShit.length;
			icon.y = text.y + text.height * 0.5 - icon.height * 0.5;
			icon.x = right ? section.x + section.width - 220 : section.x - icon.width + 220;

			baseIconX[icon.ID] = icon.x;
			sideByID[icon.ID] = option.side;
			menuItems.add(icon);
		}

		add(menuItems);
		add(textItems);
	}

	function buildNavigationOrder() {
		navigationOrder = [];

		for (i in 0...optionShit.length)
			if (optionShit[i].side == "right")
				navigationOrder.push(i);

		for (i in 0...optionShit.length)
			if (optionShit[i].side == "left")
				navigationOrder.push(i);

		if (navigationOrder.length > 0)
			curSelected = navigationOrder[0];
	}

	function createBottomTexts() {
		var bottomBarY = FlxG.height - 50;
		var bottomBarH = 50;
		var font = Paths.font('Ethnocentric-Regular.otf');
		var texts:Array<FlxText> = [];

		var versionShit = new FlxText(0, 0, 0, "Dark's Collection V3.5 | Leather Engine Release v1.1.6 Custom", 16);
		versionShit.scrollFactor.set();
		versionShit.setFormat(font, 12, FlxColor.CYAN, LEFT, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK);
		add(versionShit);
		texts.push(versionShit);

		#if MODDING_ALLOWED
		var switchInfo = new FlxText(0, 0, 0, "PRESS TAB: Switch mods", 16);
		switchInfo.scrollFactor.set();
		switchInfo.setFormat(font, 12, FlxColor.LIME, LEFT, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK);
		add(switchInfo);
		texts.push(switchInfo);

		var modInfo = new FlxText(
			0,
			0,
			0,
			'${modding.PolymodHandler.metadataArrays.length} mods | ${modding.ModList.getActiveMods(modding.PolymodHandler.metadataArrays).length} active',
			16
		);
		modInfo.scrollFactor.set();
		modInfo.setFormat(font, 12, FlxColor.LIME, LEFT, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK);
		add(modInfo);
		texts.push(modInfo);
		#end

		var spacing:Float = 20;
		var totalWidth:Float = 0;

		for (txt in texts)
			totalWidth += txt.width;

		totalWidth += spacing * (texts.length - 1);

		var curX:Float = (FlxG.width - totalWidth) * 0.5;
		var baseY:Float = bottomBarY + (bottomBarH * 0.5) - 8;

		for (txt in texts) {
			txt.x = curX;
			txt.y = baseY;
			curX += txt.width + spacing;
		}
	}

	public override function create() {
		super.create();

		instance = this;
		FlxG.mouse.visible = true;
		#if MODDING_ALLOWED
		if (PolymodHandler.metadataArrays.length > 0)
			optionShit.push({ label: "MODS", side: "right", color: 0x71E401, desc: "Manage installed and active mods." });
		#end

		if (Options.getData("developer"))
			optionShit.push({ label: "TOOLBOX", side: "left", color: 0x5A6368, desc: "Developer and debug utilities." });
		else
			optionShit.push({ label: "???", side: "left", color: 0x5A6368, desc: "Unknown content. Come back in other update." });

		call("buttonsAdded");

		MusicBeatState.windowNameSuffix = "";

		#if DISCORD_ALLOWED
		DiscordClient.changePresence("Menu", null);
		#end

		transIn = FlxTransitionableState.defaultTransIn;
		transOut = FlxTransitionableState.defaultTransOut;

		OptionsMenu.playing = false;
		MusicTransition.to(MusicUtilities.getTitleMusic(), 0.8, false, 1.0);

		persistentUpdate = true;
		persistentDraw = true;

		loadButtons("bg");

		addBar(0, 50);
		addBar(FlxG.height - 50, 50);

		var dogEvent:Bool = SpecialDate.matches(4) && Options.getData("???"); 

		logolol = new FlxSprite();
		logolol.x = 370;
		if (dogEvent)
		{
			logolol.x += 130;
			logolol.frames = Paths.getSparrowAtlas('title/Dog');
			logolol.animation.addByPrefix("bump", "bump", 12, true);
			logolol.animation.play("bump");
		}
		else
		{
			logolol.frames = Paths.getSparrowAtlas('title/logoBumpin');
			logolol.animation.addByPrefix("logo bumpin", "logo bumpin", 24, true);
			logolol.animation.play("logo bumpin");
		}
		logolol.scrollFactor.set(0, 0);
		logolol.antialiasing = getMSAA();
		logolol.setGraphicSize(Std.int(logolol.width * 0.6));
		logolol.updateHitbox();
	

		var finalY:Float = 100;
		logolol.y = finalY + 200;
		logolol.alpha = 0;
		add(logolol);

		descText = new FlxText(0, logolol.y + logolol.height + 10, FlxG.width, "", 20);
		descText.setFormat(
			Paths.font("Orbitron Bold.otf"),
			24,
			FlxColor.WHITE,
			CENTER,
			FlxTextBorderStyle.OUTLINE,
			FlxColor.BLACK
		);
		descText.scrollFactor.set(0, 0);
		descText.alpha = 0;
		descBaseY = descText.y - 150;
		add(descText);

		FlxTween.tween(logolol, { y: finalY, alpha: 1 }, 1, {
			ease: FlxEase.quadInOut
		});

		createMenuVisuals();
		buildNavigationOrder();
		createBottomTexts();

		changeItem();

		if (Options.getData("???")) {
			loadMemeSounds();
			createMemeButton();
		}

		call("createPost");
	}

	function updateDescText() {
		var option = optionShit[curSelected];
		descText.text = option.desc;
		descText.color = option.color;
		descText.screenCenter(X);
		descText.alpha = 0;
		descText.y = descBaseY + 8;
	}

	function updateTextItems() {
		var move:Float = FlxG.width * 0.25;

		for (txt in textItems) {
			var selected = txt.ID == curSelected;
			var targetAlpha = selected ? 1.0 : 0.5;
			var offset = getSideOffset(sideByID[txt.ID], move, selected);

			txt.alpha += (targetAlpha - txt.alpha) * 0.15;
			txt.x += ((baseTextX[txt.ID] + offset) - txt.x) * 0.1;
		}
	}

	function updateMenuItems() {
		var move:Float = 250;

		for (item in menuItems) {
			var selected = isMenuItemSelected(item.ID);
			var offset = getSideOffset(sideByID[item.ID], move, selected);

			if (item.ID < optionShit.length)
				item.x += (baseX[item.ID] + offset - item.x) * 0.1;
			else
				item.x += (baseIconX[item.ID] + offset - item.x) * 0.1;
		}
	}

	function handleMenuInput() {
		checkMemeButtonClick();
		updateMouseMenuSelection();
		updateMouseTextSelection();

		var wheel = -1 * Math.floor(FlxG.mouse.wheel);
		if (wheel != 0) {
			playScrollSound();
			changeItem(wheel);
		}

		if (controls.UP_P) {
			playScrollSound();
			changeItem(-1);
		}

		if (controls.DOWN_P) {
			playScrollSound();
			changeItem(1);
		}

		if (controls.LEFT_P) {
			playScrollSound();
			changeSide("right");
		}

		if (controls.RIGHT_P) {
			playScrollSound();
			changeSide("left");
		}

		if (controls.ACCEPT)
			triggerCurrentSelection();

		if (controls.BACK) {
			FlxG.sound.play(Paths.sound('cancelMenu'));
			FlxG.switchState(() -> new TitleState());
		}
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		chessAngle += elapsed * 2;

		updateDescVisual();
		updateTextItems();
		updateMenuItems();

		updateMemeSounds();
		#if sys
		if (!selectedSomethin && FlxG.keys.justPressed.TAB) {
			openSubState(new modding.SwitchModSubstate());
			persistentUpdate = false;
		}
		#end

		#if (flixel < "6.0.0")
		FlxG.camera.followLerp = elapsed * 3.6;
		#end

		if (FlxG.sound.music.volume < 0.8)
			FlxG.sound.music.volume += 0.5 * FlxG.elapsed;

		if (!selectedSomethin)
			handleMenuInput();

		call("update", [elapsed]);
		call("updatePost", [elapsed]);
	}

	function selectCurrent() {
		var selectedButton:String = optionShit[curSelected].label;

		switch (selectedButton) {
			case 'story mode':
				FlxG.switchState(() -> new StoryMenuState());

			case 'FREEPLAY':
				FlxG.switchState(new GroupSelectState(
					keysArray,
					namesArray,
					function(selectedGroup:Int) {
						FlxG.switchState(() -> new FreeplayState(selectedGroup));
					}
				));

			case 'OPTIONS':
				FlxG.switchState(() -> new OptionsMenu());

			#if MODDING_ALLOWED
			case 'MODS':
				FlxG.switchState(() -> new ModsMenu());
			#end

			case 'CREDITS':
				FlxG.switchState(() -> new CreditsState());

			case 'PRACTICES\nMODES':
				FlxG.switchState(() -> new PracticeState());

			case 'ONE-\nSHOTS':
				FlxTransitionableState.skipNextTransIn = true;
				FlxG.switchState(() -> new OneShotsState());

			case 'AWARDS':
				FlxTransitionableState.skipNextTransIn = true;
				FlxG.switchState(() -> new AwardsState());

			case '???':
				FlxG.switchState(() -> new LolState());

			case 'TOOLBOX':
				FlxG.switchState(() -> new toolbox.ToolboxState());
		}

		call("changeState");
	}

	function changeItem(itemChange:Int = 0) {
		var curIndex = navigationOrder.indexOf(curSelected);

		if (curIndex == -1)
			curIndex = 0;

		curIndex += itemChange;

		if (curIndex >= navigationOrder.length)
			curIndex = 0;
		else if (curIndex < 0)
			curIndex = navigationOrder.length - 1;

		curSelected = navigationOrder[curIndex];
		updateDescText();
		call("changeItem", [itemChange]);
	}

	function changeSide(side:String) {
		var currentSide = optionShit[curSelected].side;
		if (currentSide == side)
			return;

		var currentRow:Int = 0;
		var row:Int = 0;

		for (i in 0...optionShit.length) {
			if (optionShit[i].side == currentSide) {
				if (i == curSelected) {
					currentRow = row;
					break;
				}
				row++;
			}
		}

		var targetIndex:Int = -1;
		row = 0;

		for (i in 0...optionShit.length) {
			if (optionShit[i].side == side) {
				if (row == currentRow) {
					targetIndex = i;
					break;
				}
				row++;
			}
		}

		if (targetIndex == -1) {
			for (i in 0...optionShit.length) {
				if (optionShit[i].side == side) {
					targetIndex = i;
					break;
				}
			}
		}

		if (targetIndex != -1) {
			curSelected = targetIndex;
			updateDescText();
			call("changeItem", [0]);
		}
	}

	override function destroy() {
		if (instance == this)
			instance = null;

		for (snd in memeSoundsPlaying) {
			if (snd != null) {
				snd.stop();
				snd.destroy();
			}
		}
		memeSoundsPlaying.resize(0);

		super.destroy();
	}
}