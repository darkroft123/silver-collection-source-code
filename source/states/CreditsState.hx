package states;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.display.FlxGridOverlay;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import haxe.Json;
import lime.utils.Assets;
import utilities.CoolUtil;
import shaders.Shaders.GreyscaleEffect;
import StringTools;
import ui.InfoBanner;
import ui.HealthIcon;

#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end

typedef CreditsJson =
{
	var credits:Array<CreditPerson>;
}

typedef CreditPerson =
{
	var nombre:String;
	var icon:String;
	var link:String;
	var color:String;
	var roles:Array<String>;
	@:optional var ogdev:Bool;
	@:optional var isIcon:Bool;
}

class CreditsState extends MusicBeatState
{
	public var credits:Array<CreditPerson> = [];
	public var curSelected:Int = 0;

	var greyscale:GreyscaleEffect;

	var bg:FlxSprite;
	var chess:FlxBackdrop;
	var infoPanel:FlxSprite;
	var banner:InfoBanner;

	var leftIcon:HealthIcon;
	var centerIcon:HealthIcon;
	var rightIcon:HealthIcon;

	var nameText:FlxText;
	var ogDevText:FlxText;
	var rolesTitle:FlxText;
	var rolesText:FlxText;
	var linkText:FlxText;

    var currentAccent:FlxColor = FlxColor.WHITE;
    var chessTween:FlxTween;
	var canMove:Bool = true;
    var leftArrow:FlxText;
var rightArrow:FlxText;
	override public function create():Void
	{
		greyscale = new GreyscaleEffect();

		super.create();

		MusicBeatState.windowNameSuffix = " - Credits Menu";

		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		add(bg);

		chess = new FlxBackdrop(
			FlxGridOverlay.createGrid(18, 18, FlxG.width, FlxG.height, true, FlxColor.BLACK, FlxColor.WHITE)
		);
		chess.alpha = 0.2;
		chess.scale.set(1,1);
		chess.velocity.set(-8, -4);
		add(chess);

		loadCreditsJson();

		leftIcon = new HealthIcon();
		centerIcon = new HealthIcon();
		rightIcon = new HealthIcon();

		leftIcon.antialiasing = true;
		centerIcon.antialiasing = true;
		rightIcon.antialiasing = true;

		add(leftIcon);
		add(centerIcon);
		add(rightIcon);

        leftArrow = new FlxText(0, 0, 60, "<", 64);
        leftArrow.setFormat(Paths.font("vcr.ttf"), 64, FlxColor.WHITE, CENTER);
        add(leftArrow);

        rightArrow = new FlxText(0, 0, 60, ">", 64);
        rightArrow.setFormat(Paths.font("vcr.ttf"), 64, FlxColor.WHITE, CENTER);
        add(rightArrow);


		infoPanel = new FlxSprite().makeGraphic(760, 210, FlxColor.BLACK);
		infoPanel.alpha = 0.8;
		infoPanel.shader = greyscale.shader;
		infoPanel.x = Std.int((FlxG.width - infoPanel.width) / 2);
		infoPanel.y = 300;
		add(infoPanel);

		rolesTitle = new FlxText(0, infoPanel.y + 70, FlxG.width, "ROLES", 26);
		rolesTitle.setFormat(Paths.font("vcr.ttf"), 26, FlxColor.WHITE, CENTER);
		add(rolesTitle);

		rolesText = new FlxText(infoPanel.x + 24, infoPanel.y + 100, Std.int(infoPanel.width - 48), "", 22);
		rolesText.setFormat(Paths.font("vcr.ttf"), 22, FlxColor.WHITE, CENTER);
		add(rolesText);

		linkText = new FlxText(infoPanel.x + 24, infoPanel.y + 170, Std.int(infoPanel.width - 48), "", 18);
		linkText.setFormat(Paths.font("vcr.ttf"), 18, FlxColor.WHITE, CENTER);
		linkText.alpha = 0.9;
		linkText.wordWrap = true;
		add(linkText);

        nameText = new FlxText(0, 320, FlxG.width, "", 36);
		nameText.setFormat(Paths.font("vcr.ttf"), 36, FlxColor.WHITE, CENTER);
		add(nameText);

		ogDevText = new FlxText(0, 250, 0, "OG DEV", 20);
		ogDevText.setFormat(Paths.font("vcr.ttf"), 20, FlxColor.YELLOW, LEFT);
		ogDevText.visible = false;
		add(ogDevText);


		if (credits.length > 0)
			refreshDisplay(true);
		else
			nameText.text = "NO HAY CREDITOS";

		#if DISCORD_ALLOWED
		DiscordClient.changePresence("In the Credits Menu", null);
		#end

		banner = new InfoBanner(FlxColor.BLACK, 0.6, 20, Paths.font("Ethnocentric-Regular.otf"), FlxColor.CYAN);
        add(banner);
        banner.show([
            "LEFT / RIGHT to navigate",
            "ENTER to open link",
            "ESC to go back",
            "Check out devs and their roles",
            "Links will open in your browser"
        ], 2.5, true);
		greyscale.radius = 0.035;
		greyscale.borderSize = 0.0075;
		greyscale.smoothness = 0.001;
		greyscale.bordersEnabled = true;
		greyscale.update(0);
	}

	function loadCreditsJson():Void
	{
		var raw:String = null;
		var path = #if MODDING_ALLOWED 'mods/${utilities.Options.getData("curMod")}/data/credits.json'; #else 'assets/data/credits.json'; #end
		
		if (!sys.FileSystem.exists(path))
			path = 'assets/data/credits.json';

		try
		{
			if (sys.FileSystem.exists(path))
				raw = sys.io.File.getContent(path);
			else
				raw = lime.utils.Assets.getText(Paths.json("credits"));
		}
		catch (e:Dynamic) {}

		if (raw == null || raw.trim() == "")
		{
			trace("No se pudo cargar credits.json");
			credits = [];
			return;
		}

		try
		{
			var parsed:CreditsJson = Json.parse(raw);
			credits = parsed.credits;
		}
		catch (e:Dynamic)
		{
			trace("Error leyendo credits.json: " + e);
			credits = [];
			return;
		}

		for (credit in credits)
		{
			if (credit.link != null && credit.link != "")
			{
				if (!StringTools.startsWith(credit.link, "http://") && !StringTools.startsWith(credit.link, "https://"))
					credit.link = "https://" + credit.link;
			}

			if (credit.roles == null)
				credit.roles = [];

			if (credit.color == null || credit.color == "")
				credit.color = "#FFFFFF";
		}
	}

	function refreshDisplay(?instant:Bool = false):Void
	{
		if (credits == null || credits.length == 0)
			return;

		var leftData = credits[getWrappedIndex(curSelected - 1)];
		var centerData = credits[curSelected];
		var rightData = credits[getWrappedIndex(curSelected + 1)];

		var isLeftIcon = leftData.isIcon != null ? leftData.isIcon : false;
		var isCenterIcon = centerData.isIcon != null ? centerData.isIcon : false;
		var isRightIcon = rightData.isIcon != null ? rightData.isIcon : false;

		loadIcon(leftIcon, leftData.icon, isLeftIcon);
		loadIcon(centerIcon, centerData.icon, isCenterIcon);
		loadIcon(rightIcon, rightData.icon, isRightIcon);

		applyIconState(leftIcon, 230, 120, 0.85, 0.55, isLeftIcon);
		applyIconState(centerIcon, 0, 55, 1.25, 1, isCenterIcon);
		applyIconState(rightIcon, 890, 120, 0.85, 0.55, isRightIcon);

		centerIcon.screenCenter(X);
        leftArrow.x = leftIcon.x - 55;
        leftArrow.y = leftIcon.y + (leftIcon.height * 0.5) - 28;

        rightArrow.x = rightIcon.x + rightIcon.width + 10;
        rightArrow.y = rightIcon.y + (rightIcon.height * 0.5) - 28;

		nameText.text = centerData.nombre;
		rolesText.text = formatRoles(centerData.roles);
		linkText.text = (centerData.link == null || centerData.link.trim() == "")
		? "NO EXIST LINKS"
		: centerData.link;	

            var accent:FlxColor = parseCreditColor(centerData.color);

        nameText.color = accent;
        rolesTitle.color = accent;
        rolesText.color = accent;

        updateChessColors(accent, instant);

        if (centerData.ogdev != null && centerData.ogdev)
		{
			ogDevText.visible = true;
			ogDevText.text = "OG DEV";
			ogDevText.color = accent;
			ogDevText.y = nameText.y;
			ogDevText.x = (flixel.FlxG.width / 2) + (nameText.textField.textWidth / 2) + 100;
			ogDevText.angle = 20;
		}
		else
		{
			ogDevText.visible = false;
		}

		if (instant)
		{
			leftIcon.x = 230;
			leftIcon.y = 120;

			centerIcon.screenCenter(X);
			centerIcon.y = 55;

			rightIcon.x = 890;
			rightIcon.y = 120;
		}
	}

	function loadIcon(spr:HealthIcon, iconPath:String, isIcon:Bool):Void
	{
		if (isIcon)
		{
			spr.setupIcon(iconPath);
		}
		else
		{
			try
			{
				spr.loadGraphic(Paths.gpuBitmap(iconPath));
			}
			catch (e:Dynamic)
			{
				try
				{
					spr.loadGraphic(Paths.image(iconPath));
				}
				catch (e2:Dynamic)
				{
					spr.makeGraphic(260, 260, FlxColor.GRAY);
				}
			}
		}

		spr.updateHitbox();
	}

	function applyIconState(spr:HealthIcon, xPos:Float, yPos:Float, scaleValue:Float, alphaValue:Float, isIcon:Bool):Void
	{
		var baseScale:Float = 1.0;
		if (!isIcon)
		{
			if (spr.frameWidth > 150 || spr.frameHeight > 150)
			{
				baseScale = Math.min(150 / spr.frameWidth, 150 / spr.frameHeight);
			}
		}

		spr.scale.set(baseScale * scaleValue, baseScale * scaleValue);
		spr.updateHitbox();
		spr.x = xPos;
		spr.y = yPos;
		spr.alpha = alphaValue;
	}

	override public function update(elapsed:Float):Void
	{
		super.update(elapsed);

		chess.x += chess.velocity.x * elapsed;
		chess.y += chess.velocity.y * elapsed;

		if (controls.BACK)
			FlxG.switchState(new MainMenuState());

		if (credits.length > 1 && canMove)
		{
			if (controls.LEFT_P)
				moveSelection(-1);

			if (controls.RIGHT_P)
				moveSelection(1);
		}

		if (controls.ACCEPT && credits.length > 0)
		{
			var link = credits[curSelected].link;

			if (link != null && link.trim() != "")
			{
				#if desktop
				lime.system.System.openURL(link);
				#end
			}
		}
	}

	function moveSelection(dir:Int):Void
	{
		if (credits.length <= 1)
			return;

		canMove = false;
        FlxG.sound.play(Paths.sound("scrollMenu"));

		if (dir > 0)
		{
			FlxTween.tween(centerIcon, {x: 70, y: 120, alpha: 0.55}, 0.18, {ease: FlxEase.cubeOut});
			FlxTween.tween(rightIcon, {x: (FlxG.width - rightIcon.width) / 2, y: 55, alpha: 1}, 0.18, {ease: FlxEase.cubeOut});
			FlxTween.tween(leftIcon, {x: -leftIcon.width - 60, alpha: 0}, 0.18, {ease: FlxEase.cubeOut,
				onComplete: function(twn)
				{
					curSelected = getWrappedIndex(curSelected + 1);
					refreshDisplay();
					canMove = true;
				}
			});
		}
		else
		{
			FlxTween.tween(centerIcon, {x: 890, y: 120, alpha: 0.55}, 0.18, {ease: FlxEase.cubeOut});
			FlxTween.tween(leftIcon, {x: (FlxG.width - leftIcon.width) / 2, y: 55, alpha: 1}, 0.18, {ease: FlxEase.cubeOut});
			FlxTween.tween(rightIcon, {x: FlxG.width + 60, alpha: 0}, 0.18, {
				ease: FlxEase.cubeOut,
				onComplete: function(twn)
				{
					curSelected = getWrappedIndex(curSelected - 1);
					refreshDisplay();
					canMove = true;
				}
			});
		}
	}
function formatRoles(roles:Array<String>):String
{
	if (roles == null || roles.length == 0)
		return "";

	if (roles.length <= 3)
		return roles.join("\n");

	var splitIndex:Int = Std.int(Math.ceil(roles.length / 2));
	var left:Array<String> = roles.slice(0, splitIndex);
	var right:Array<String> = roles.slice(splitIndex, roles.length);

	var maxRows:Int = Std.int(Math.max(left.length, right.length));
	var lines:Array<String> = [];
	var pad:Int = 22;

	for (i in 0...maxRows)
	{
		var l:String = i < left.length ? left[i] : "";
		var r:String = i < right.length ? right[i] : "";

		while (l.length < pad)
			l += " ";

		lines.push(l + r);
	}

	return lines.join("\n");
}

function parseCreditColor(colorString:String):FlxColor
{
	if (colorString == null || colorString.trim() == "")
		return FlxColor.WHITE;

	var fixed = colorString.trim();

	if (!StringTools.startsWith(fixed, "#"))
		fixed = "#" + fixed;

	var parsed = FlxColor.fromString(fixed);
	return parsed == null ? FlxColor.WHITE : parsed;
}

function multiplyColor(color:FlxColor, factor:Float):FlxColor
{
	factor = FlxMath.bound(factor, 0, 2);

	return FlxColor.fromRGB(
		Std.int(FlxMath.bound(color.red * factor, 0, 255)),
		Std.int(FlxMath.bound(color.green * factor, 0, 255)),
		Std.int(FlxMath.bound(color.blue * factor, 0, 255))
	);
}

function mixColors(a:FlxColor, b:FlxColor, t:Float):FlxColor
{
	t = FlxMath.bound(t, 0, 1);

	return FlxColor.fromRGB(
		Std.int(a.red + (b.red - a.red) * t),
		Std.int(a.green + (b.green - a.green) * t),
		Std.int(a.blue + (b.blue - a.blue) * t)
	);
}

function applyChessColors(accent:FlxColor):Void
{
	var darkTile:FlxColor = multiplyColor(accent, 0.35);
	var lightTile:FlxColor = mixColors(accent, FlxColor.WHITE, 0.65);
	var bgColor:FlxColor = multiplyColor(accent, 0.12);

	bg.makeGraphic(FlxG.width, FlxG.height, bgColor);

	chess.loadGraphic(
		FlxGridOverlay.createGrid(20, 20, FlxG.width, FlxG.height, true, darkTile, lightTile)
	);

	chess.scale.set(2, 2);
	chess.velocity.set(-8, -4);
}

function updateChessColors(accent:FlxColor, ?instant:Bool = false):Void
{
	if (instant)
	{
		currentAccent = accent;
		applyChessColors(accent);
		return;
	}

	if (chessTween != null)
		chessTween.cancel();

	var startColor:FlxColor = currentAccent;
	var data = {value: 0.0};

	chessTween = FlxTween.tween(data, {value: 1.0}, 0.5, {
		ease: FlxEase.cubeOut,
		onUpdate: function(_)
		{
			applyChessColors(mixColors(startColor, accent, data.value));
		},
		onComplete: function(_)
		{
			currentAccent = accent;
		}
	});
}

	inline function getWrappedIndex(value:Int):Int
	{
		if (credits.length == 0)
			return 0;

		return FlxMath.wrap(value, 0, credits.length - 1);
	}
}