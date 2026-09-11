package toolbox.modcharteditor;

import flixel.FlxSprite;
import flixel.math.FlxMath;
import flixel.FlxG;

class UIScrollBarHorizontal extends FlxSprite {
	public var length:Float = 0;
	public var start:Float = 0;
	public var size:Float = 0;

	public var thumb:FlxSprite;
	public var value:Float = 0;
	public var onChange:Null<Float->Void> = null;
	public var isDragging:Bool = false;

	public function new() {
		trace("[SCROLLBAR] Constructor STARTED");
		super();
		trace("[SCROLLBAR] Constructor COMPLETE");
	}

	public function setup(X:Float, Y:Float, Length:Float, Start:Float, Size:Float, w:Int, h:Int):Void {
		trace("[SCROLLBAR] setup(" + X + ", " + Y + ", L=" + Length + ", S=" + Start + ", Sz=" + Size + ", w=" + w + ", h=" + h + ")");
		x = X;
		y = Y;
		this.length = Length;
		this.start = Start;
		this.size = Size;

		makeGraphic(w, h, 0xFF1A1A24);
		alpha = 0.5;

		thumb = new FlxSprite(X, Y);
		thumb.makeGraphic(40, h, 0xFF545454);
		trace("[SCROLLBAR] setup COMPLETE, thumb=" + (thumb != null ? "OK" : "NULL"));
	}

	public override function update(elapsed:Float) {
		super.update(elapsed);

		if (thumb == null) return;

		thumb.x = x + FlxMath.remapToRange(start, -(size / 2), length + size, 0, width);
		thumb.y = y;
		thumb.scale.x = FlxMath.remapToRange(size, -(size / 2), length + size, 0, width) / thumb.width;
		thumb.updateHitbox();
		thumb.cameras = cameras;

		var mouseOver = FlxG.mouse.x >= x && FlxG.mouse.x <= x + width && FlxG.mouse.y >= y && FlxG.mouse.y <= y + height;
		var thumbOver = FlxG.mouse.x >= thumb.x && FlxG.mouse.x <= thumb.x + thumb.width && FlxG.mouse.y >= thumb.y && FlxG.mouse.y <= thumb.y + thumb.height;

		if ((mouseOver || thumbOver) && FlxG.mouse.pressed) {
			isDragging = true;
			var yPos = FlxMath.bound(FlxMath.remapToRange(FlxG.mouse.x, x, x + width, -(size / 2), length + size), 0, length);
			if (yPos >= 0 && yPos < length) {
				value = yPos;
				if (onChange != null)
					onChange(value);
			}
		} else {
			if (!FlxG.mouse.pressed) isDragging = false;
		}
	}

	public function destroyExtra() {
		if (thumb != null) {
			thumb.destroy();
			thumb = null;
		}
	}
}
