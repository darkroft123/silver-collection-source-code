package ui;

import flixel.FlxG;

class TextOption extends BaseTypedText
{
	public function new(x:Float, y:Float, text:String = "", ?bold:Bool = false, typed:Bool = false, ?color:Int = 0xFFFFFFFF)
	{
		var fontSize:Int = 34;
		super(x, y, text, bold, typed, fontSize);

		setFormat(Paths.font("Ethnocentric-Regular.otf"), fontSize, color, "center");
	}

	override function update(elapsed:Float)
	{
		if (isMenuItem)
		{
			var spacing:Int = 90;
			var startY:Float = FlxG.height * 0.2;
			y = startY + (targetY * spacing);
			x = (FlxG.width - width) / 2;
		}
		super.update(elapsed);
	}
}
