package utilities;

import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;

import flixel.util.FlxColor;

class RoleBar extends FlxSpriteGroup
{
	public var bg:FlxSprite;
	public var fill:FlxSprite;
	public var label:FlxText;

	public function new(x:Float, y:Float)
	{
		super(x, y);

		bg = new FlxSprite().makeGraphic(420, 14, FlxColor.BLACK);
		bg.alpha = 0.5;
		add(bg);

		fill = new FlxSprite(0, 0).makeGraphic(250, 14, FlxColor.WHITE);
		add(fill);

		label = new FlxText(0, -5, 420, "", 16);
		label.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, CENTER);
		label.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.BLACK, 1);
		add(label);
	}

	public function setData(role:String, color:FlxColor):Void
	{
		label.text = role;

		var widthValue:Int = 140 + Std.int(Math.min(role.length * 10, 240));
		fill.makeGraphic(widthValue, 14, FlxColor.WHITE);
		fill.color = color;
	}

	public function getBarWidth():Float
	{
		return bg.width;
	}
}