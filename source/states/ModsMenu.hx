package states;

#if MODDING_ALLOWED
import modding.ModList;
import modding.PolymodHandler;
import utilities.MusicUtilities;
import ui.Option;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import openfl.display.BitmapData;

using utilities.BackgroundUtil;

class ModsMenu extends MusicBeatState {
	public var curSelected:Int = 0;

	public var page:FlxTypedGroup<ModOption> = new FlxTypedGroup<ModOption>();

	public static var instance:ModsMenu;

	public var descriptionText:FlxText;
	
	public var rightPanelIcon:FlxSprite;
	public var rightPanelName:FlxText;
	public var rightPanelAuthor:FlxText;
	public var rightPanelDesc:FlxText;
	public var rightPanelVersion:FlxText;

	public var cardBgs:Array<FlxSprite> = [];
	public var cardBorders:Array<FlxSprite> = [];
	public var cardBadges:Array<FlxText> = [];

	var bg:FlxSprite;
	var rightPanelGroup:FlxTypedGroup<FlxSprite>;
	var lastSelectedMod:String = "";

	override function create() {
		MusicBeatState.windowNameSuffix = " Mods Menu";
		instance = this;

		// Dark solid background
		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF0A0A14);
		bg.scrollFactor.set();
		add(bg);

		// Header
		var headerBg = new FlxSprite(0, 0).makeGraphic(FlxG.width, 60, 0xFF12122A);
		headerBg.scrollFactor.set();
		add(headerBg);

		var headerBorder = new FlxSprite(0, 60).makeGraphic(FlxG.width, 4, 0xFF6C3FFF);
		headerBorder.scrollFactor.set();
		add(headerBorder);

		var headerTitle = new FlxText(20, 10, 0, "MODS MANAGER", 28);
		headerTitle.setFormat(Paths.font("Ethnocentric-Regular.otf"), 28, 0xFF9D7EFF, LEFT);
		headerTitle.scrollFactor.set();
		add(headerTitle);

		var headerSub = new FlxText(headerTitle.x + headerTitle.width + 15, 22, 0, "Enable or disable content packs", 14);
		headerSub.setFormat(Paths.font("vcr.ttf"), 14, 0xFF6B6B8A, LEFT);
		headerSub.scrollFactor.set();
		add(headerSub);

		// Footer
		var footerBg = new FlxSprite(0, FlxG.height - 40).makeGraphic(FlxG.width, 40, 0xFF09090F);
		footerBg.scrollFactor.set();
		add(footerBg);

		var footerText = new FlxText(0, FlxG.height - 28, FlxG.width, "↑↓ NAVIGATE  |  ENTER TOGGLE  |  ESC BACK", 14);
		footerText.setFormat(Paths.font("vcr.ttf"), 14, 0xFF6B6B8A, CENTER);
		footerText.scrollFactor.set();
		add(footerText);

		super.create();

		if (FlxG.sound.music == null)
			FlxG.sound.playMusic(MusicUtilities.getOptionsMusic(), 0.7, true);

		PolymodHandler.loadModMetadata();

		// Add page group first so cards can go behind text? Wait, cards should be added before page.
		// We'll create a group for cards
		var cardsGroup = new FlxTypedGroup<FlxSprite>();
		add(cardsGroup);
		
		add(page);

		rightPanelGroup = new FlxTypedGroup<FlxSprite>();
		add(rightPanelGroup);

		// Right Panel Elements
		rightPanelIcon = new FlxSprite(390, 90);
		rightPanelIcon.scrollFactor.set();
		rightPanelGroup.add(rightPanelIcon);

		rightPanelName = new FlxText(620, 90, 630, "", 32);
		rightPanelName.setFormat(Paths.font("Ethnocentric-Regular.otf"), 32, FlxColor.WHITE, LEFT);
		rightPanelName.scrollFactor.set();
		rightPanelGroup.add(rightPanelName);

		rightPanelAuthor = new FlxText(620, 140, 630, "", 18);
		rightPanelAuthor.setFormat(Paths.font("vcr.ttf"), 18, 0xFF6B6B8A, LEFT);
		rightPanelAuthor.scrollFactor.set();
		rightPanelGroup.add(rightPanelAuthor);

		rightPanelVersion = new FlxText(620, 170, 630, "", 16);
		rightPanelVersion.setFormat(Paths.font("vcr.ttf"), 16, 0xFF6B6B8A, LEFT);
		rightPanelVersion.scrollFactor.set();
		rightPanelGroup.add(rightPanelVersion);

		rightPanelDesc = new FlxText(390, 320, 860, "", 18);
		rightPanelDesc.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, LEFT);
		rightPanelDesc.scrollFactor.set();
		rightPanelGroup.add(rightPanelDesc);

		descriptionText = rightPanelDesc;

		loadMods();

		for (i in 0...page.members.length) {
			var member = page.members[i];
			member.alphabetText.isMenuItem = false;
			member.alphabetText.size = 18;
			member.alphabetText.fieldWidth = 200;
			
			var spacing:Float = 100;
			var startY:Float = 100;
			var initialY:Float = startY + (i * spacing);

			var bg = new FlxSprite(10, initialY).makeGraphic(340, 80, 0xFF13132A);
			bg.scrollFactor.set();
			cardBgs.push(bg);
			cardsGroup.add(bg);

			var border = new FlxSprite(10, initialY).makeGraphic(2, 80, 0xFF444444);
			border.scrollFactor.set();
			cardBorders.push(border);
			cardsGroup.add(border);

			var badge = new FlxText(280, initialY + 30, 60, "OFF", 16);
			badge.setFormat(Paths.font("vcr.ttf"), 16, 0xFFFF4466, RIGHT);
			badge.scrollFactor.set();
			cardBadges.push(badge);
			cardsGroup.add(badge);
		}
	}

	public function loadMods() {
		page.forEachExists(function(option:ModOption) {
			page.remove(option);
			option.kill();
			option.destroy();
		});

		var optionLoopNum:Int = 0;

		for (modId in PolymodHandler.metadataArrays) {
			if (ModList.modMetadatas.get(modId).metadata.get('canBeDisabled') != 'false') {
				var modOption = new ModOption(ModList.modMetadatas.get(modId).title, modId);
				page.add(modOption);
				optionLoopNum++;
			}
		}
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (-1 * Math.floor(FlxG.mouse.wheel) != 0) {
			curSelected -= 1 * Math.floor(FlxG.mouse.wheel);
			FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
		}

		if (controls.UP_P) {
			curSelected--;
			FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
		}

		if (controls.DOWN_P) {
			curSelected++;
			FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
		}

		if (controls.BACK) {
			PolymodHandler.loadMods();
			Options.initModOptions();
			FlxG.switchState(() -> new MainMenuState());
		}

		if (curSelected < 0)
			curSelected = page.length - 1;

		if (curSelected >= page.length)
			curSelected = 0;

		var bruh = 0;

		for (x in page.members) {
			x.alphabetText.targetY = bruh - curSelected;

			var spacing:Float = 100;
			var startY:Float = 100;
			var targetCardY:Float = startY + (x.alphabetText.targetY * spacing);

			// Smooth scroll for cards
			cardBgs[bruh].y = flixel.math.FlxMath.lerp(cardBgs[bruh].y, targetCardY, elapsed * 12);

			var cardY = cardBgs[bruh].y;
			cardBorders[bruh].y = cardY;
			cardBadges[bruh].y = cardY + 30;

			// Position text option inside card
			x.alphabetText.isMenuItem = false;
			x.alphabetText.size = 18;
			x.alphabetText.fieldWidth = 200;
			x.alphabetText.x = 85;
			x.alphabetText.y = cardY + 28;

			// Position mini mod icon manually
			if (x.modIcon != null) {
				x.modIcon.sprTracker = null;
				x.modIcon.x = 25;
				x.modIcon.y = cardY + 15;
				x.modIcon.setGraphicSize(50, 50);
				x.modIcon.updateHitbox();
			}

			// Card visual update
			if (x.alphabetText.targetY == 0) {
				cardBgs[bruh].color = 0xFF1E1E3F;
				cardBorders[bruh].color = 0xFF9D7EFF;
			} else {
				cardBgs[bruh].color = 0xFF13132A;
				cardBorders[bruh].color = x.modEnabled ? 0xFF6C3FFF : 0xFF444444;
			}

			if (x.modEnabled) {
				cardBadges[bruh].text = "ON";
				cardBadges[bruh].color = 0xFF00FF8C;
			} else {
				cardBadges[bruh].text = "OFF";
				cardBadges[bruh].color = 0xFFFF4466;
			}

			if (x.alphabetText.targetY == 0) {
				var targetMod = x.optionValue;
				if (lastSelectedMod != targetMod) {
					lastSelectedMod = targetMod;
					updateRightPanel(targetMod);
				}

				var metaRef = ModList.modMetadatas.get(x.optionValue);
				if (metaRef != null) {
					@:privateAccess {
						var apiVer = metaRef.apiVersion != null ? Std.string(metaRef.apiVersion) : "?";
						var modVer = metaRef.modVersion != null ? Std.string(metaRef.modVersion) : "?";
						var authorVal = metaRef._author != null ? metaRef._author : "Unknown";
						descriptionText.text = (metaRef.description ?? "") + "\n\nAuthor: " + authorVal
							+ "\nLeather Engine Version: " + apiVer + "\nMod Version: "
							+ modVer;
					}
				}
			}

			bruh++;
		}
	}

	function updateRightPanel(modId:String) {
		if (modId == null) return;

		FlxTween.cancelTweensOf(rightPanelIcon);
		FlxTween.cancelTweensOf(rightPanelName);
		FlxTween.cancelTweensOf(rightPanelAuthor);
		FlxTween.cancelTweensOf(rightPanelVersion);
		FlxTween.cancelTweensOf(rightPanelDesc);

		rightPanelIcon.alpha = 0;
		rightPanelName.alpha = 0;
		rightPanelAuthor.alpha = 0;
		rightPanelVersion.alpha = 0;
		rightPanelDesc.alpha = 0;

		var meta = ModList.modMetadatas.get(modId);
		if (meta == null) return;

		var apiVer = meta.apiVersion != null ? Std.string(meta.apiVersion) : "?";
		var modVer = meta.modVersion != null ? Std.string(meta.modVersion) : "?";
		var authorVal = "";
		@:privateAccess {
			authorVal = meta._author != null ? meta._author : "Unknown";
		}

		rightPanelName.text = meta.title ?? modId;
		rightPanelAuthor.text = "By " + authorVal;
		rightPanelVersion.text = "Mod v" + modVer + " | API v" + apiVer;
		
		try {
			var bd = BitmapData.fromFile("mods/" + modId + "/_polymod_icon.png");
			if (bd != null) {
				rightPanelIcon.loadGraphic(bd);
				rightPanelIcon.setGraphicSize(200, 200);
				rightPanelIcon.updateHitbox();
			}
		} catch(e:Dynamic) {}

		FlxTween.tween(rightPanelIcon, {alpha: 1}, 0.2, {ease: FlxEase.quadOut});
		FlxTween.tween(rightPanelName, {alpha: 1}, 0.2, {ease: FlxEase.quadOut});
		FlxTween.tween(rightPanelAuthor, {alpha: 1}, 0.2, {ease: FlxEase.quadOut});
		FlxTween.tween(rightPanelVersion, {alpha: 1}, 0.2, {ease: FlxEase.quadOut});
		FlxTween.tween(rightPanelDesc, {alpha: 1}, 0.2, {ease: FlxEase.quadOut});
	}

	override function destroy() {
		if (instance == this)
			instance = null;
		super.destroy();
	}
}
#end
