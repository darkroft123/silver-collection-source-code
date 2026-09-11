package toolbox.modcharteditor;

import flixel.FlxG;
import flixel.FlxCamera;
import states.PlayState;
import lime.utils.Assets;
import haxe.xml.Printer;
import Xml;
import game.Conductor;

using StringTools;

@:access(PlayState)
class ModchartXmlLoader {
	public static var modcharts:Bool = true;
	public static var camOther:FlxCamera;

	public static var eventTypes:Array<String> = [];
	public static var itemTypes:Array<String> = [];

	public static var modchartItems:Array<Dynamic> = [];
	public static var events:Array<Dynamic> = [];

	public static function createModchartItem(name:String, property:String, type:String, value:Float, ?object:Dynamic):Dynamic {
		var item = {
			name: name,
			property: property,
			type: type,
			value: value,
			object: object,
			defaultValue: value,
			currentValue: value
		};
		modchartItems.push(item);
		return item;
	}

	public static function loadEvents() {
		if (!modcharts) return;

		eventTypes = [];
		itemTypes = [];
		modchartItems = [];
		events = [];

		// Load event types from built-in list (no script system needed)
		eventTypes = ["addCameraZoom", "addHUDZoom"];
		itemTypes = ["addCameraZoom", "addHUDZoom"];

		// Find modchart XML
		var songLower = PlayState.SONG.song.toLowerCase();
		var xmlPath:String = null;
		var diffStr = PlayState.storyDifficultyStr.toLowerCase();
		var modDir = 'mods/${utilities.Options.getData("curMod")}/data/song data/$songLower';

		if (sys.FileSystem.exists('$modDir/modchart-$diffStr.xml')) {
			xmlPath = '$modDir/modchart-$diffStr.xml';
		} else if (sys.FileSystem.exists('$modDir/modchart.xml')) {
			xmlPath = '$modDir/modchart.xml';
		} else {
			var assetPath1 = 'data/song data/$songLower/modchart-$diffStr.xml';
			var assetPath2 = 'data/song data/$songLower/modchart.xml';
			if (Assets.exists(assetPath1)) xmlPath = assetPath1;
			else if (Assets.exists(assetPath2)) xmlPath = assetPath2;
		}
		if (xmlPath == null) return;

		var xmlText:String = null;
		if (sys.FileSystem.exists(xmlPath)) {
			xmlText = sys.io.File.getContent(xmlPath);
		} else {
			xmlText = Assets.getText(xmlPath);
		}
		if (xmlText == null) return;
		var xml = Xml.parse(xmlText).firstElement();

		// Setup init items (basic setup for built-in events)
		for (list in xml.elementsNamed("Init")) {
			for (child in list.elements()) {
				// Init items define runtime parameters
				var name = child.get("name") != null ? child.get("name") : "unknown";
				var type = child.get("type") != null ? child.get("type") : "none";
				createModchartItem(name, "", type, 0.0, null);
			}
		}

		// Parse events
		for (list in xml.elementsNamed("Events")) {
			for (eventNode in list.elementsNamed("Event")) {
				var eventType = eventNode.get("type");
				if (eventType == null || eventType == "") continue;

				var stepStr = eventNode.get("step");
				var valueStr = eventNode.get("value");
				var timeStr = eventNode.get("time");
				var easeStr = eventNode.get("ease");
				var diStr = eventNode.get("DI_value");

				var step = stepStr != null ? Std.parseFloat(stepStr) : 0.0;
				var value = valueStr != null ? Std.parseFloat(valueStr) : 0.0;
				var time = timeStr != null ? Std.parseFloat(timeStr) : null;
				var ease = easeStr != null ? easeStr : "linear";
				var diValue = diStr == "true";

				var e:Dynamic = {
					type: eventType,
					step: step,
					value: value,
					time: time,
					ease: ease,
					easeIndex: ModchartConstants.SHADER_EASE_LIST.indexOf(ease),
					triggered: false,
					lastValue: 0.0,
					timelineIndex: -1,
					lastIndex: -1,
					nextIndex: -1,
					DI_value: diValue
				};
				events.push(e);
			}
		}

		// Sort events by step
		events.sort(function(a, b) {
			return (a.step < b.step) ? -1 : (a.step > b.step) ? 1 : 0;
		});

		// Build indexes
		refreshEventTimingsGame();
	}

	static function refreshEventTimingsGame() {
		for (item in modchartItems) {
			item.currentValue = item.defaultValue;
		}

		for (e in events) {
			e.lastIndex = -1;
			e.nextIndex = -1;
			e.lastValue = 0.0;
			e.timelineIndex = -1;

			// Find matching item
			for (i => item in modchartItems) {
				if (item.name == e.type) {
					e.timelineIndex = i;
					e.lastValue = item.currentValue;
					break;
				}
			}
		}

		// Build linked list
		for (i in 0...events.length) {
			var e = events[i];
			if (e.timelineIndex < 0) continue;

			// Find previous event of same type
			for (j in (i - 1)...-1) {
				var prev = events[j];
				if (prev.timelineIndex == e.timelineIndex) {
					e.lastIndex = j;
					e.lastValue = prev.value;
					break;
				}
			}

			// Find next event of same type
			for (j in (i + 1)...events.length) {
				var next = events[j];
				if (next.timelineIndex == e.timelineIndex) {
					e.nextIndex = j;
					break;
				}
			}
		}
	}

	public static function updateGameEvents(elapsed:Float) {
		if (!modcharts || FlxG.sound.music == null) return;
		if (!FlxG.sound.music.playing) return;

		var curStepFloat = Conductor.getStep(Conductor.songPosition);

		for (e in events) {
			if (curStepFloat < e.step) break;

			if (curStepFloat >= e.step) {
				executeGameEvent(curStepFloat, e);
			}
		}
	}

	static function executeGameEvent(curStepFloat:Float, e:Dynamic) {
		var songPos = Conductor.songPosition;

		switch (e.type) {
			case "addCameraZoom":
				if (!e.triggered) {
					FlxG.camera.zoom += e.value;
					e.triggered = true;
				}
				if (Math.floor(curStepFloat) != Math.floor(e.step)) e.triggered = false;

			case "addHUDZoom":
				if (!e.triggered) {
					// HUD zoom applied in PlayState
					PlayState.instance.camHUD.zoom += e.value;
					e.triggered = true;
				}
				if (Math.floor(curStepFloat) != Math.floor(e.step)) e.triggered = false;

			default:
				// Unknown event type, skip
				null;
		}
	}

	public static function destroy() {
		for (e in modchartItems) e = null;
		modchartItems.splice(0, modchartItems.length);
		for (e in events) e = null;
		events.splice(0, events.length);
		eventTypes = [];
		itemTypes = [];
	}
}
