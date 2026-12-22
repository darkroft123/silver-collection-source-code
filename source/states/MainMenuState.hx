package states;

#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end
#if MODDING_ALLOWED
import modding.PolymodHandler;
#end
import utilities.Options;
import flixel.util.FlxTimer;
import lime.utils.Assets;
import flixel.FlxG;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;

class MainMenuState extends MusicBeatState {
	/**
		Current instance of `MainMenuState`.
	**/
	public static var instance:MainMenuState = null;
	
	static var curSelected:Int = 0;

	public var menuItems:FlxTypedGroup<FlxSprite>;
	public var menuTexts:FlxTypedGroup<FlxText>;

	public var optionShit:Array<String> = ['PLAY', 'OPTIONS', 'MODS', 'TOOLBOX', 'CREDITS'];

	var train:FlxSprite;
	var trainCooldownTimer:FlxTimer;
	var selectedSomethin:Bool = false;

	public function addButton(buttonName:String, i:Int) {
		var menuItem:FlxSprite = new FlxSprite(0, 30 + (i * 56));
		menuItem.loadGraphic(Paths.gpuBitmap("mainmenu/ThingUnselected"));
		menuItem.scale.set(0.56, 0.56);
		menuItem.updateHitbox();
		menuItem.ID = i;
		menuItem.scrollFactor.set();
		menuItems.add(menuItem);

		var menuText:FlxText = new FlxText(0, 0, 0, buttonName.toUpperCase());
		menuText.setFormat(Paths.font("Contb___.ttf"), 30, FlxColor.BLACK, RIGHT);
		menuText.ID = i;
		menuText.scrollFactor.set();
		menuTexts.add(menuText);
	}

	function updateButtonStates() {
		for (i in 0...menuItems.length) {
			var spr = menuItems.members[i];
			var txt = menuTexts.members[i];
			var isSelected:Bool = (i == curSelected);

			spr.loadGraphic(Paths.gpuBitmap(isSelected ? "mainmenu/Thing" : "mainmenu/ThingUnselected"));
			// Selected pink button stretches in X!
			spr.scale.set(isSelected ? 0.74 : 0.56, 0.56);
			spr.updateHitbox();

			var targetX:Float = isSelected ? -10 : -50;
			spr.x = targetX;

			txt.color = isSelected ? FlxColor.WHITE : FlxColor.BLACK;
			txt.size = isSelected ? 38 : 30;
			txt.updateHitbox();

			txt.x = spr.x + spr.width - txt.width - 45;
			txt.y = spr.y + (spr.height - txt.height) / 2 - 2;
		}
	}

	function startTrain():Void {
		if (train == null) return;
		FlxTween.cancelTweensOf(train);

		// Start completely offscreen to the LEFT
		train.x = -3500;
		// Fast zoom to the RIGHT
		FlxTween.tween(train, {x: FlxG.width + 600}, 1.1, {
			ease: FlxEase.linear,
			onComplete: function(_) {
				if (trainCooldownTimer != null) trainCooldownTimer.cancel();
				trainCooldownTimer = new FlxTimer().start(FlxG.random.float(5, 8), function(_) {
					startTrain();
				});
			}
		});
	}

	public override function create() {
		instance = this;

		call("buttonsAdded");

		MusicBeatState.windowNameSuffix = "";

		#if DISCORD_ALLOWED
		// Updating Discord Rich Presence
		DiscordClient.changePresence("In the Menus", null);
		#end

		transIn = FlxTransitionableState.defaultTransIn;
		transOut = FlxTransitionableState.defaultTransOut;

		if (FlxG.sound.music == null || !FlxG.sound.music.playing || OptionsMenu.playing) {
			OptionsMenu.playing = false;
			TitleState.playTitleMusic();
		}

		persistentUpdate = persistentDraw = true;

		// 1. Sky
		var sky = new FlxSprite(0, 0, Paths.gpuBitmap("mainmenu/sky"));
		sky.setGraphicSize(0, FlxG.height);
		sky.updateHitbox();
		sky.scrollFactor.set(0.1, 0.1);
		add(sky);

		// Target positions for buildings
		var furthestTargetY:Float = 320;
		var middleTargetY:Float = 285;
		var frontTargetY:Float = 290;
		var streetY:Float = FlxG.height - (856 * 0.68) + 190;
		var trainY:Float = streetY + 124;

		// 2. Furthest Buildings (entrance animation: rising up)
		var furthestBuildings = new FlxSprite(-100, furthestTargetY + 160, Paths.gpuBitmap("mainmenu/furthestBuildings"));
		furthestBuildings.scale.set(0.65, 0.65);
		furthestBuildings.updateHitbox();
		furthestBuildings.y = furthestTargetY + 200;
		furthestBuildings.alpha = 0.3;
		furthestBuildings.scrollFactor.set(0.2, 0.2);
		add(furthestBuildings);
		FlxTween.tween(furthestBuildings, {y: furthestTargetY, alpha: 1}, 1.0, {ease: FlxEase.expoOut, startDelay: 0.05});

		// 3. Middle Buildings (entrance animation: rising up)
		var middleBuildings = new FlxSprite(-150, middleTargetY + 200, Paths.gpuBitmap("mainmenu/middleBuildings"));
		middleBuildings.scale.set(0.55, 0.55);
		middleBuildings.updateHitbox();
		middleBuildings.y = middleTargetY + 240;
		middleBuildings.alpha = 0.3;
		middleBuildings.scrollFactor.set(0.3, 0.3);
		add(middleBuildings);
		FlxTween.tween(middleBuildings, {y: middleTargetY, alpha: 1}, 1.15, {ease: FlxEase.expoOut, startDelay: 0.12});

		// 4. Front Buildings (entrance animation: rising up)
		var frontBuildings = new FlxSprite(-150, frontTargetY + 240, Paths.gpuBitmap("mainmenu/frontBuildings"));
		frontBuildings.scale.set(0.55, 0.55);
		frontBuildings.updateHitbox();
		frontBuildings.y = frontTargetY + 280;
		frontBuildings.alpha = 0.3;
		frontBuildings.scrollFactor.set(0.4, 0.4);
		add(frontBuildings);
		FlxTween.tween(frontBuildings, {y: frontTargetY, alpha: 1}, 1.3, {ease: FlxEase.expoOut, startDelay: 0.18});

		// 5. Behind Train (Bridge pylons and cables)
		var behindTrain = new FlxSprite(-50, streetY + 180, Paths.gpuBitmap("mainmenu/behindTrain"));
		behindTrain.scale.set(0.68, 0.68);
		behindTrain.updateHitbox();
		behindTrain.y = streetY + 300;
		behindTrain.scrollFactor.set(0.5, 0.5);
		add(behindTrain);
		FlxTween.tween(behindTrain, {y: streetY}, 1.3, {ease: FlxEase.expoOut, startDelay: 0.22});

		// 6. Train (placed between behindTrain and street - starts offscreen left)
		train = new FlxSprite(-3500, trainY, Paths.gpuBitmap("mainmenu/train"));
		train.scale.set(0.68, 0.68);
		train.updateHitbox();
		train.x = -3500;
		train.y = trainY;
		train.scrollFactor.set(0.5, 0.5);
		add(train);

		// 7. Street (Foreground bridge deck and silhouette - positioned lower down)
		var street = new FlxSprite(-50, streetY + 180, Paths.gpuBitmap("mainmenu/street"));
		street.scale.set(0.68, 0.68);
		street.updateHitbox();
		street.y = streetY + 300;
		street.scrollFactor.set(0.5, 0.5);
		add(street);
		FlxTween.tween(street, {y: streetY}, 1.3, {ease: FlxEase.expoOut, startDelay: 0.22});

		// 8. Logo
		var logo = new FlxSprite(650, -220);
		logo.loadGraphic(Paths.gpuBitmap("mainmenu/logo"));
		logo.scale.set(0.9, 0.9);
		logo.updateHitbox();
		logo.alpha = 0;
		add(logo);
		FlxTween.tween(logo, {y: 75, alpha: 1}, 1.1, {ease: FlxEase.backOut, startDelay: 0.25});

		// Buttons
		menuItems = new FlxTypedGroup<FlxSprite>();
		menuTexts = new FlxTypedGroup<FlxText>();
		add(menuItems);
		add(menuTexts);

		for (i in 0...optionShit.length) {
			addButton(optionShit[i], i);
		}

		var versionShit:FlxText = new FlxText(5, FlxG.height - 18, 0, TitleState.version, 16);
		versionShit.scrollFactor.set();
		versionShit.setFormat(Paths.font('vcr.ttf'), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK);
		add(versionShit);

		#if MODDING_ALLOWED
		final buttonTab:String = 'TAB';
		var switchInfo:FlxText = new FlxText(5, versionShit.y - versionShit.height, 0, 'Hit $buttonTab to switch mods.', 16);
		switchInfo.scrollFactor.set();
		switchInfo.setFormat(Paths.font('vcr.ttf'), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK);
		add(switchInfo);

		var modInfo:FlxText = new FlxText(5, switchInfo.y - switchInfo.height, 0,
			'${modding.PolymodHandler.metadataArrays.length} mods loaded, ${modding.ModList.getActiveMods(modding.PolymodHandler.metadataArrays).length} mods active.',
			16);
		modInfo.scrollFactor.set();
		modInfo.setFormat(Paths.font('vcr.ttf'), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE_FAST, FlxColor.BLACK);
		add(modInfo);
		#end

		changeItem();

		// Initial train run: speeds off from left to right after entrance
		new FlxTimer().start(1.2, function(_) {
			startTrain();
		});

		super.create();

		call("createPost");
	}

	override function update(elapsed:Float) {
		#if MODDING_ALLOWED
		if (!selectedSomethin && FlxG.keys.justPressed.TAB) {
			openSubState(new modding.SwitchModSubstate());
			persistentUpdate = false;
		}
		#end

		#if (flixel < "6.0.0")
		FlxG.camera.followLerp = elapsed * 3.6;
		#end

		if (FlxG.sound.music != null && FlxG.sound.music.volume < 0.8)
			FlxG.sound.music.volume += 0.5 * FlxG.elapsed;

		if (!selectedSomethin) {
			if (-1 * Math.floor(FlxG.mouse.wheel) != 0) {
				FlxG.sound.play(Paths.sound('scrollMenu'));
				changeItem(-1 * Math.floor(FlxG.mouse.wheel));
			}

			if (controls.UP_P) {
				FlxG.sound.play(Paths.sound('scrollMenu'));
				changeItem(-1);
			}

			if (controls.DOWN_P) {
				FlxG.sound.play(Paths.sound('scrollMenu'));
				changeItem(1);
			}

			if (controls.ACCEPT) {
				selectedSomethin = true;
				FlxG.sound.play(Paths.sound('confirmMenu'));

				for (i in 0...menuItems.length) {
					var spr = menuItems.members[i];
					var txt = menuTexts.members[i];

					if (i != curSelected) {
						FlxTween.tween(spr, {alpha: 0}, 0.3, {ease: FlxEase.quadOut});
						FlxTween.tween(txt, {alpha: 0}, 0.3, {ease: FlxEase.quadOut});
					} else {
						if (Options.getData("flashingLights")) {
							FlxFlicker.flicker(spr, 1, 0.06, false, false, (_) -> selectCurrent());
							FlxFlicker.flicker(txt, 1, 0.06, false, false);
						} else {
							new FlxTimer().start(0.8, (_) -> selectCurrent());
						}
					}
				}
			}

			if (controls.BACK) {
				FlxG.sound.play(Paths.sound('cancelMenu'));
				FlxG.switchState(() -> new TitleState());
			}
		}

		call("update", [elapsed]);

		super.update(elapsed);

		call("updatePost", [elapsed]);
	}

	function selectCurrent() {
		var selectedButton:String = optionShit[curSelected];

		call("buttonSelected", [selectedButton]);
		switch (selectedButton.toUpperCase()) {
			case 'PLAY':
				FlxG.switchState(() -> new FreeplayState());

			case 'OPTIONS':
				FlxTransitionableState.skipNextTransIn = true;
				FlxTransitionableState.skipNextTransOut = true;
				FlxG.switchState(() -> new OptionsMenu());

			case 'MODS':
				#if MODDING_ALLOWED
				FlxG.switchState(() -> new ModsMenu());
				#end

			case 'TOOLBOX':
				FlxG.switchState(() -> new toolbox.ToolboxState("Categories", 0xFF00FF6A));

			case 'CREDITS':
				FlxG.switchState(() -> new CreditsState());
		}
		call("buttonSelectedPost", [selectedButton]);
	}

	function changeItem(itemChange:Int = 0) {
		curSelected += itemChange;

		if (curSelected >= menuItems.length)
			curSelected = 0;
		if (curSelected < 0)
			curSelected = menuItems.length - 1;

		updateButtonStates();
	}
}
