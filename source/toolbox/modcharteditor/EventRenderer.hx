package toolbox.modcharteditor;

import flixel.FlxG;
import flixel.FlxSprite;
import openfl.geom.ColorTransform;
import toolbox.modcharteditor.ModchartConstants;

class EventRenderer extends FlxSprite {
	public var conductorPos:Float = 0;
	public var gridSizeX:Float = 20;
	public var gridSizeY:Float = 20;
	public var _timelineScrollY:Float = 0;

	public var events:Array<Dynamic> = [];

	public var easeSpritesUp:Array<FlxSprite> = [];
	public var easeSpritesDown:Array<FlxSprite> = [];

	public var arrows:Array<FlxSprite> = [];
	public var arrowsSelected:Array<FlxSprite> = [];

	public function new() {
		trace("[EVENT RENDERER] Constructor STARTED");
		super();
		makeGraphic(1, 1, 0x00000000);

		for (a in 0...4) {
			var arr = new FlxSprite();
			arr.makeGraphic(20, 20, getArrowColor(a));
			arrows.push(arr);

			var arrS = new FlxSprite();
			arrS.makeGraphic(20, 20, getSelectedArrowColor(a));
			arrowsSelected.push(arrS);
		}

		for (_ in ModchartConstants.SHADER_EASE_LIST) {
			var up = new FlxSprite();
			up.makeGraphic(1, 1, 0xFFFFFFFF);
			easeSpritesUp.push(up);

			var down = new FlxSprite();
			down.makeGraphic(1, 1, 0xFFFFFFFF);
			easeSpritesDown.push(down);
		}
		trace("[EVENT RENDERER] Constructor COMPLETE, arrows=" + arrows.length + " easeSprites=" + easeSpritesUp.length);
	}

	function getArrowColor(dir:Int):Int {
		return switch (dir) {
			case 0: 0xFFFF0000;
			case 1: 0xFF00FF00;
			case 2: 0xFF0000FF;
			default: 0xFFFFFF00;
		}
	}

	function getSelectedArrowColor(dir:Int):Int {
		return switch (dir) {
			case 0: 0xFFCC0000;
			case 1: 0xFF00CC00;
			case 2: 0xFF0000CC;
			default: 0xFFCCCC00;
		}
	}

	public function getVarForEachAdd(e:Dynamic):Float {
		return e.step + (e.time != null ? e.time : 0);
	}

	public function getVarForEachRemove(e:Dynamic):Float {
		return e.step - (e.time != null ? e.time : 0);
	}

	public function getVisibleStartIndex():Int {
		return SortedArrayHelper.binarySearch(events, conductorPos - 1, getVarForEachAdd);
	}

	public function getVisibleEndIndex():Int {
		var w:Float = FlxG.width;
		return SortedArrayHelper.binarySearch(events, conductorPos + ((w - 250) / gridSizeX), getVarForEachRemove);
	}

	override public function draw() {
		var begin = getVisibleStartIndex();
		var end = getVisibleEndIndex();

		var minTimelineIndex = Math.floor(_timelineScrollY / gridSizeY) - 1;
		var h:Float = FlxG.height;
		var maxTimelineIndex = minTimelineIndex + Math.ceil(h / 2 / gridSizeY) + 1;

		for (i in begin...end) {
			var e = events[i];
			if (e == null) continue;

			if (e.timelineIndex != null && e.timelineIndex >= minTimelineIndex && e.timelineIndex < maxTimelineIndex) {
				var arrowIndex = 0;

				var ex = e.step * gridSizeX;
				var ey = e.timelineIndex * gridSizeY;

				if (e.time != null && e.time > 0) {
					var sus = (e.value > e.lastValue) ? easeSpritesUp[e.easeIndex] : easeSpritesDown[e.easeIndex];
					arrowIndex = e.value > e.lastValue ? 2 : 1;
					sus.x = ex;
					sus.y = ey;
					sus.scale.set((e.time * gridSizeX), gridSizeY);
					sus.updateHitbox();
					sus.cameras = this.cameras;
					sus.draw();
				}

				var arrow = e.selected ? arrowsSelected[arrowIndex] : arrows[arrowIndex];
				arrow.x = ex;
				arrow.y = ey;
				arrow.cameras = this.cameras;
				arrow.draw();
			}
		}
	}
}
