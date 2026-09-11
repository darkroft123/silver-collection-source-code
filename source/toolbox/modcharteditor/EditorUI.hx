package toolbox.modcharteditor;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;
import flixel.math.FlxMath;

class EditorWindow extends FlxSpriteGroup {
	public var windowSpr:FlxSprite;
	public var titleText:FlxText;
	public var bWidth:Int;
	public var bHeight:Int;
	public var winTitle:String;

	public function new(X:Float, Y:Float, W:Int, H:Int, ?Title:String) {
		trace("[EDITOR WINDOW] new(" + X + ", " + Y + ", " + W + ", " + H + ", '" + (Title != null ? Title : "null") + "')");
		super(X, Y);
		bWidth = W;
		bHeight = H;
		winTitle = Title != null ? Title : "";

		windowSpr = new FlxSprite(0, 0).makeGraphic(W, H, 0xFF1A1A24);
		add(windowSpr);

		if (winTitle != "") {
			titleText = new FlxText(10, 4, 0, winTitle, 14);
			titleText.color = 0xFFFFFFFF;
			titleText.scrollFactor.set();
			add(titleText);
		}
		trace("[EDITOR WINDOW] Created successfully");
	}

	public function resize(newW:Int, newH:Int) {
		bWidth = newW;
		bHeight = newH;
		windowSpr.makeGraphic(newW, newH, 0xFF1A1A24);
	}
}

class EditorButton extends FlxSprite {
	public var label:FlxText;
	public var bWidth:Int = 0;
	public var bHeight:Int = 0;
	public var selectable:Bool = true;
	public var onClick:Null<Void->Void> = null;

	public function new(X:Float, Y:Float, ?Label:String, ?Callback:Void->Void, W:Int = 100, H:Int = 28) {
		trace("[EDITOR BUTTON] new(" + X + ", " + Y + ", '" + (Label != null ? Label : "null") + "', W=" + W + ", H=" + H + ")");
		super(X, Y);
		bWidth = W;
		bHeight = H;
		onClick = Callback;
		makeGraphic(W, H, 0xFF3A3A4A);

		if (Label != null && Label != "") {
			label = new FlxText(0, 0, W, Label, 12);
			label.alignment = "center";
			label.color = 0xFFFFFFFF;
			label.scrollFactor.set();
		}
	}

	public override function update(elapsed:Float) {
		super.update(elapsed);

		var mouseOver = selectable && FlxG.mouse.x >= x && FlxG.mouse.x <= x + bWidth && FlxG.mouse.y >= y && FlxG.mouse.y <= y + bHeight;

		if (mouseOver) {
			color = 0xFF5A5A6A;
			if (FlxG.mouse.justPressed && onClick != null) {
				trace("[EDITOR BUTTON] Clicked: " + (label != null ? label.text : "unnamed"));
				onClick();
			}
		} else {
			color = 0xFF3A3A4A;
		}
		if (label != null) {
			label.x = x + (bWidth - label.width) / 2;
			label.y = y + (bHeight - label.height) / 2;
		}
	}
}
