package toolbox.modcharteditor.substates;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.group.FlxGroup;
import flixel.math.FlxMath;
import substates.MusicBeatSubstate;
import toolbox.modcharteditor.EditorUI;
import toolbox.modcharteditor.ModchartEditor;

using StringTools;

class EventEditSubstate extends MusicBeatSubstate {
	var bg:FlxSprite;
	var windowSpr:FlxSprite;
	var titleText:FlxText;
	var stepText:FlxText;
	var valueText:FlxText;
	var easeText:FlxText;
	var durationText:FlxText;

	var windowWidth:Int = 350;
	var windowHeight:Int = 260;
	var curX:Float;
	var curY:Float;

	var currentEvent:Dynamic;
	var useEaseBoxes:Bool = false;
	var easeBoxes:Array<FlxSprite> = [];
	var easeWidth:Float = 300;
	var easeBoxWidth:Float = 5;
	var easeFunc:Float->Float = function(t) return t;

	static var easeList:Array<String> = [
		"linear",
		"quadIn", "quadOut", "quadInOut",
		"cubeIn", "cubeOut", "cubeInOut",
		"quartIn", "quartOut", "quartInOut",
		"quintIn", "quintOut", "quintInOut",
		"sineIn", "sineOut", "sineInOut",
		"bounceIn", "bounceOut", "bounceInOut",
		"circIn", "circOut", "circInOut",
		"expoIn", "expoOut", "expoInOut",
		"backIn", "backOut", "backInOut",
		"elasticIn", "elasticOut", "elasticInOut",
		"smoothStepIn", "smoothStepOut", "smoothStepInOut",
		"smootherStepIn", "smootherStepOut", "smootherStepInOut"
	];

	public function new() {
		trace("[EVENT EDIT SUBSTATE] Constructor STARTED");
		super();
		trace("[EVENT EDIT SUBSTATE] Constructor COMPLETE");
	}

	override function create() {
		trace("========================================");
		trace("[EVENT EDIT SUBSTATE] create() STARTED");
		trace("========================================");
		super.create();

		currentEvent = ModchartEditor.CURRENT_EVENT;
		trace("[EVENT EDIT SUBSTATE] currentEvent=" + (currentEvent != null ? "OK" : "NULL"));
		if (currentEvent == null) {
			trace("[EVENT EDIT SUBSTATE] currentEvent is NULL, closing");
			close();
			return;
		}

		trace("[EVENT EDIT SUBSTATE] event.type=" + currentEvent.type);
		trace("[EVENT EDIT SUBSTATE] event.step=" + currentEvent.step);
		trace("[EVENT EDIT SUBSTATE] event.value=" + currentEvent.value);
		trace("[EVENT EDIT SUBSTATE] event.time=" + currentEvent.time);
		trace("[EVENT EDIT SUBSTATE] event.ease=" + currentEvent.ease);

		trace("[EVENT EDIT SUBSTATE] Creating bg");
		bg = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0x88000000);
		bg.scrollFactor.set();
		add(bg);

		curX = (FlxG.width - windowWidth) / 2;
		curY = (FlxG.height - windowHeight) / 2;

		trace("[EVENT EDIT SUBSTATE] Creating window");
		windowSpr = new FlxSprite(curX, curY).makeGraphic(windowWidth, windowHeight, 0xFF1A1A24);
		windowSpr.scrollFactor.set();
		add(windowSpr);

		trace("[EVENT EDIT SUBSTATE] Creating title");
		titleText = new FlxText(curX + 10, curY + 6, 0, 'Edit Event - ${currentEvent.type}', 14);
		titleText.color = 0xFFFFFF00;
		titleText.scrollFactor.set();
		add(titleText);

		curX += 20;
		curY += 36;

		// Step display
		var stepLabel = new FlxText(curX, curY, 0, "Step:", 12);
		stepLabel.color = 0xFFCCCCCC;
		stepLabel.scrollFactor.set();
		add(stepLabel);
		curY += 18;

		stepText = new FlxText(curX, curY, 0, 'Step: ${currentEvent.step}', 14);
		stepText.color = 0xFFFFFFFF;
		stepText.scrollFactor.set();
		add(stepText);
		curY += 28;

		// Value
		var valLabel = new FlxText(curX, curY, 0, "Value:", 12);
		valLabel.color = 0xFFCCCCCC;
		valLabel.scrollFactor.set();
		add(valLabel);
		curY += 18;

		valueText = new FlxText(curX, curY, 0, 'Value: ${currentEvent.value}', 14);
		valueText.color = 0xFFFFFFFF;
		valueText.scrollFactor.set();
		add(valueText);
		curY += 28;

		// Buttons to change value
		var decBtn = new EditorButton(curX, curY, "< 0.01", function() {
			currentEvent.value = FlxMath.roundDecimal(currentEvent.value - 0.01, 4);
			valueText.text = 'Value: ${currentEvent.value}';
		}, 80, 24);
		add(decBtn);
		decBtn.label.cameras = this.cameras;

		var incBtn = new EditorButton(curX + 84, curY, "> 0.01", function() {
			currentEvent.value = FlxMath.roundDecimal(currentEvent.value + 0.01, 4);
			valueText.text = 'Value: ${currentEvent.value}';
		}, 80, 24);
		add(incBtn);
		incBtn.label.cameras = this.cameras;

		var bigDecBtn = new EditorButton(curX + 168, curY, "<< 0.1", function() {
			currentEvent.value = FlxMath.roundDecimal(currentEvent.value - 0.1, 4);
			valueText.text = 'Value: ${currentEvent.value}';
		}, 80, 24);
		add(bigDecBtn);
		bigDecBtn.label.cameras = this.cameras;

		var bigIncBtn = new EditorButton(curX + 252, curY, ">> 0.1", function() {
			currentEvent.value = FlxMath.roundDecimal(currentEvent.value + 0.1, 4);
			valueText.text = 'Value: ${currentEvent.value}';
		}, 80, 24);
		add(bigIncBtn);
		bigIncBtn.label.cameras = this.cameras;

		curY += 34;

		// Duration (for events with time)
		var hasTime = (currentEvent.time != null);
		if (hasTime) {
			trace("[EVENT EDIT SUBSTATE] Event has time, showing duration controls");
			var durLabel = new FlxText(curX, curY, 0, "Duration (steps):", 12);
			durLabel.color = 0xFFCCCCCC;
			durLabel.scrollFactor.set();
			add(durLabel);
			curY += 18;

			durationText = new FlxText(curX, curY, 0, 'Duration: ${currentEvent.time}', 14);
			durationText.color = 0xFFFFFFFF;
			durationText.scrollFactor.set();
			add(durationText);
			curY += 28;

			var durDecBtn = new EditorButton(curX, curY, "< 1", function() {
				currentEvent.time = Math.max(0, currentEvent.time - 1);
				durationText.text = 'Duration: ${currentEvent.time}';
			}, 80, 24);
			add(durDecBtn);
			durDecBtn.label.cameras = this.cameras;

			var durIncBtn = new EditorButton(curX + 84, curY, "> 1", function() {
				currentEvent.time += 1;
				durationText.text = 'Duration: ${currentEvent.time}';
			}, 80, 24);
			add(durIncBtn);
			durIncBtn.label.cameras = this.cameras;

			curY += 34;
		}

		// Ease visualization
		var hasEase = (currentEvent.ease != null);
		if (hasEase) {
			trace("[EVENT EDIT SUBSTATE] Event has ease, showing ease controls");
			easeText = new FlxText(curX, curY, 0, 'Ease: ${currentEvent.ease}', 12);
			easeText.color = 0xFFCCCCCC;
			easeText.scrollFactor.set();
			add(easeText);
			curY += 18;

			useEaseBoxes = true;
			for (i in 0...Std.int(easeWidth / easeBoxWidth)) {
				var spr = new FlxSprite(curX + (easeWidth / 2 - 150) + (i * easeBoxWidth), curY + 40);
				spr.makeGraphic(Std.int(easeBoxWidth), Std.int(easeBoxWidth), 0xFFFFFFFF);
				spr.scrollFactor.set();
				add(spr);
				easeBoxes.push(spr);
			}

			var prevEaseBtn = new EditorButton(curX, curY + 60, "< Prev Ease", function() {
				var idx = easeList.indexOf(currentEvent.ease);
				idx--;
				if (idx < 0) idx = easeList.length - 1;
				currentEvent.ease = easeList[idx];
				easeText.text = 'Ease: ${currentEvent.ease}';
				easeFunc = function(t) { return CoolUtil.easeFromString(currentEvent.ease)(t); };
			}, 100, 24);
			add(prevEaseBtn);
			prevEaseBtn.label.cameras = this.cameras;

			var nextEaseBtn = new EditorButton(curX + 104, curY + 60, "> Next Ease", function() {
				var idx = easeList.indexOf(currentEvent.ease);
				idx++;
				if (idx >= easeList.length) idx = 0;
				currentEvent.ease = easeList[idx];
				easeText.text = 'Ease: ${currentEvent.ease}';
				easeFunc = function(t) { return CoolUtil.easeFromString(currentEvent.ease)(t); };
			}, 100, 24);
			add(nextEaseBtn);
			nextEaseBtn.label.cameras = this.cameras;

			easeFunc = function(t) { return CoolUtil.easeFromString(currentEvent.ease)(t); };
			curY += 90;
		}

		// Bottom buttons
		var btnY = curY + 10;

		trace("[EVENT EDIT SUBSTATE] Creating bottom buttons");
		var saveBtn = new EditorButton(curX + windowWidth - 140, btnY, "Save & Close", function() {
			trace("[EVENT EDIT SUBSTATE] Save & Close clicked");
			ModchartEditor.EVENT_EDIT_CALLBACK();
			close();
		}, 120, 28);
		add(saveBtn);
		saveBtn.label.cameras = this.cameras;

		var closeBtn = new EditorButton(curX + windowWidth - 270, btnY, "Close", function() {
			trace("[EVENT EDIT SUBSTATE] Close clicked (cancel)");
			ModchartEditor.EVENT_EDIT_CANCEL_CALLBACK();
			close();
		}, 120, 28);
		add(closeBtn);
		closeBtn.label.cameras = this.cameras;

		var deleteBtn = new EditorButton(curX, btnY, "Delete", function() {
			trace("[EVENT EDIT SUBSTATE] Delete clicked");
			ModchartEditor.EVENT_DELETE_CALLBACK();
			close();
		}, 120, 28);
		add(deleteBtn);
		deleteBtn.label.cameras = this.cameras;

		FlxG.mouse.visible = true;
		trace("========================================");
		trace("[EVENT EDIT SUBSTATE] create() COMPLETE");
		trace("========================================");
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (useEaseBoxes) {
			for (i in 0...easeBoxes.length) {
				var spr = easeBoxes[i];
				var value = easeFunc(i / easeBoxes.length) * 100;
				var startValue = 0.0;
				var endValue = currentEvent.value;
				if (endValue < startValue) value = -value + 100;
				spr.offset.y = FlxMath.lerp(spr.offset.y, value - 100, 0.1);
			}
		}

		if (FlxG.keys.justPressed.ESCAPE) {
			trace("[EVENT EDIT SUBSTATE] ESCAPE pressed, canceling");
			ModchartEditor.EVENT_EDIT_CANCEL_CALLBACK();
			close();
		}
	}
}
