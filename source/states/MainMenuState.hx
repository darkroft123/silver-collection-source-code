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
import shaders.Stars;

class MainMenuState extends MusicBeatState {
	/**
		Current instance of `MainMenuState`.
	**/
	public static var instance:MainMenuState = null;
	
	static var curSelected:Int = 0;

	public var menuItems:FlxTypedGroup<FlxSprite>;

	public var optionShit:Array<String> = ['Play','Options'];

	public var bg:FlxSprite;
	public var estrellas:Stars;

	public function addButton(buttonName:String, i:Int) {
		var menuItem:FlxSprite = new FlxSprite(180 + (i * 20), 60 + (i * 60));

		menuItem.loadGraphic(Paths.gpuBitmap("mainmenu/"+buttonName + "ButtonUnselected"));
		
		menuItem.ID = i;
	
		menuItem.scrollFactor.set();

		menuItems.add(menuItem);
	}

	function updateButtonStates() {
		menuItems.forEach(function(spr:FlxSprite) {
			var btnName = optionShit[spr.ID].replace(" ", ""); 
			if (spr.ID == curSelected) {
				spr.loadGraphic(Paths.gpuBitmap("mainmenu/"+btnName + "ButtonSelected"));
			} else {
				spr.loadGraphic(Paths.gpuBitmap("mainmenu/"+btnName + "ButtonUnselected"));
			}
		});
	}

	public override function create() {
		instance = this;

		#if MODDING_ALLOWED
		if (PolymodHandler.metadataArrays.length > 0)
			optionShit.push('Mods');
		#end

		if (Options.getData("developer"))
			optionShit.push('Toolbox');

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

		estrellas = new Stars();
		bg = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		bg.shader = estrellas.shader;
		bg.screenCenter();
		add(bg);

		var black = new FlxSprite(0, 0);
		black.loadGraphic(Paths.gpuBitmap("mainmenu/coso-del-menu-xdd"));
		black.screenCenter();
		add(black);

		var logo = new FlxSprite(0, 30);
		logo.loadGraphic(Paths.gpuBitmap("mainmenu/logo"));
			logo.x = FlxG.width - logo.width - 50; 
		add(logo);

		menuItems = new FlxTypedGroup<FlxSprite>();
		add(menuItems);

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

		super.create();

		call("createPost");
	}

	var selectedSomethin:Bool = false;

	override function update(elapsed:Float) {
		if (estrellas != null)
			estrellas.time += elapsed * 4;

		#if MODDING_ALLOWED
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

				
				menuItems.forEach(function(spr:FlxSprite) {
					if (curSelected != spr.ID) {
						FlxTween.tween(spr, {alpha: 0}, 0.4, {
							ease: FlxEase.quadOut,
							onComplete: (_) -> spr.kill()
						});
					} else {
						if (Options.getData("flashingLights")) {
							FlxFlicker.flicker(spr, 1, 0.06, false, false, (_) -> selectCurrent());
						} else {
							 var spr:FlxSprite = menuItems.members[curSelected];
    var btnName = optionShit[curSelected].replace(" ", "");
    spr.loadGraphic(Paths.gpuBitmap("mainmenu/"+btnName + "ButtonSelected"));
							new FlxTimer().start(1, (_) -> selectCurrent(), 1);
						}
					}
				});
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
		switch (selectedButton) {
			case 'story mode':
				FlxG.switchState(() -> new StoryMenuState());

			case 'Play':
				FlxG.switchState(() -> new FreeplayState());

			case 'Options':
				FlxTransitionableState.skipNextTransIn = true;
				FlxTransitionableState.skipNextTransOut = true;
				FlxG.switchState(() -> new OptionsMenu());

			#if MODDING_ALLOWED
			case 'Mods':
				FlxG.switchState(() -> new ModsMenu());
			#end

			case 'Toolbox':
				FlxG.switchState(() -> new toolbox.ToolboxState("Categories", 0xFF00FF6A));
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
