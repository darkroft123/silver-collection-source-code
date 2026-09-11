package toolbox.modcharteditor;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxCamera;
import flixel.text.FlxText;
import flixel.group.FlxGroup;
import flixel.math.FlxMath;
import flixel.addons.display.FlxBackdrop;
import states.MusicBeatState;
import states.PlayState;
import game.Conductor;
import game.Note;
import Paths;
import game.Character;
import game.Boyfriend;
import lime.utils.Assets;
import haxe.xml.Printer;
import Xml;

import toolbox.modcharteditor.SortedArrayHelper;
import toolbox.modcharteditor.EventRenderer;
import toolbox.modcharteditor.UIScrollBarHorizontal;
import toolbox.modcharteditor.EditorUI;

using StringTools;

@:access(Conductor)
class ModchartEditor extends MusicBeatState {
	public static var CURRENT_EVENT:Dynamic = null;
	public static var EVENT_EDIT_CALLBACK:Null<Void->Void> = null;
	public static var EVENT_EDIT_CANCEL_CALLBACK:Null<Void->Void> = null;
	public static var EVENT_DELETE_CALLBACK:Null<Void->Void> = null;

	public static function destroyStatic() {
		CURRENT_EVENT = null;
		EVENT_EDIT_CALLBACK = null;
		EVENT_EDIT_CANCEL_CALLBACK = null;
		EVENT_DELETE_CALLBACK = null;
	}

	// Timeline
	public var timelineItems:Array<Dynamic> = [];
	public var timelineIndexMap:Map<String, Int> = new Map();
	public var timelineList:Array<String> = [];
	public var timelineGroups:Array<Dynamic> = [];
	public var events:Array<Dynamic> = [];
	public var eventIndexList:Array<Int> = [];

	var timelineUIBG:FlxGroup;
	var timelineUINameText:FlxGroup;
	var timelineUIValueText:FlxGroup;
	var timelineUIList:Array<{bg:FlxSprite, nameText:FlxText, valueText:FlxText}> = [];

	// Stage preview
	var dad:Character;
	var boyfriend:Boyfriend;
	var gf:Character;
	var strumLineNotes:FlxGroup;
	var notesGroup:FlxGroup;
	var stagePreviewGroup:FlxGroup;

	var defaultCamZoom:Float = 1;

	var conductorSprY:Float = 0.0;
	var vocals:flixel.sound.FlxSound;
	var songPosText:FlxText;
	var headerText:FlxText;

	var camEditor:FlxCamera;
	var camEditorTop:FlxCamera;
	var camTimelineList:FlxCamera;
	var camTimelineValueList:FlxCamera;
	var camTimeline:FlxCamera;
	var camGame:FlxCamera;
	var camHUD:FlxCamera;
	var camOther:FlxCamera;

	var scrollBar:UIScrollBarHorizontal;
	var timelineWindow:EditorWindow;
	var beatSeparator:FlxBackdrop;
	var sectionSeparator:FlxBackdrop;
	var hoverBox:FlxSprite;
	var selectionBox:FlxSprite;
	var eventRenderer:EventRenderer;

	var ROW_SIZE_X:Float = 20.0;
	var ROW_SIZE_Y:Float = 20.0;
	var targetRowSizeX:Float = 20.0;
	var targetRowSizeY:Float = 20.0;

	public var quant:Int = 16;
	public var quants:Array<Int> = [4, 8, 12, 16, 20, 24, 32, 48, 64, 192];

	var selectedEvents:Array<Dynamic> = [];
	var clipboard:Array<Dynamic> = [];
	var _timelineScrollY:Float = 0;
	var __crochet:Float = 0;
	var __firstFrame:Bool = true;
	var isDragging:Bool = false;
	var dragStartPos:flixel.math.FlxPoint = null;

	var xml:Xml;

	override function create() {
		trace("========================================");
		trace("[MODCHART EDITOR] create() STARTED");
		trace("========================================");
		super.create();

		FlxG.camera.visible = false;
		FlxG.camera.active = false;

		timelineUIBG = new FlxGroup();
		timelineUINameText = new FlxGroup();
		timelineUIValueText = new FlxGroup();
		stagePreviewGroup = new FlxGroup();
		strumLineNotes = new FlxGroup();
		notesGroup = new FlxGroup();

		camGame = new FlxCamera();
		camGame.bgColor = 0;
		FlxG.cameras.add(camGame);

		camHUD = new FlxCamera();
		camHUD.bgColor = 0;
		FlxG.cameras.add(camHUD);

		camOther = new FlxCamera();
		camOther.bgColor = 0;
		FlxG.cameras.add(camOther);

		camEditor = new FlxCamera();
		camEditor.bgColor = 0xFF222222;
		FlxG.cameras.add(camEditor);

		camEditorTop = new FlxCamera();
		camEditorTop.bgColor = 0;
		FlxG.cameras.add(camEditorTop);

		camTimelineList = new FlxCamera(0, Std.int(FlxG.height / 2), 200, Std.int(FlxG.height / 2));
		camTimelineList.bgColor = 0xFF1A1A24;
		FlxG.cameras.add(camTimelineList);

		camTimelineValueList = new FlxCamera(200, Std.int(FlxG.height / 2), 50, Std.int(FlxG.height / 2));
		camTimelineValueList.bgColor = 0xFF1A1A24;
		FlxG.cameras.add(camTimelineValueList);

		camTimeline = new FlxCamera(250, Std.int(FlxG.height / 2), FlxG.width - 250, Std.int(FlxG.height / 2));
		camTimeline.bgColor = 0xFF222222;
		FlxG.cameras.add(camTimeline);

		trace("[MODCHART EDITOR] Cameras created");

		// ── Header bar ──────────────────────────────────────────────
		var headerBG = new FlxSprite(0, 0).makeGraphic(FlxG.width, 32, 0xFF2A2A3A);
		headerBG.cameras = [camEditor];
		add(headerBG);

		headerText = new FlxText(10, 6, 0, "Modchart Editor - " + (PlayState.SONG != null ? PlayState.SONG.song : "Unknown"), 16);
		headerText.color = 0xFFFFFF00;
		headerText.cameras = [camEditor];
		add(headerText);

		songPosText = new FlxText(FlxG.width - 300, 6, 300, "00:00 / 00:00  |  Step: 0  |  Beat: 0  |  BPM: 0", 14);
		songPosText.alignment = RIGHT;
		songPosText.cameras = [camEditor];
		add(songPosText);

		trace("[MODCHART EDITOR] Header created");

		// ── Stage preview characters ────────────────────────────────
		trace("[MODCHART EDITOR] Creating stage preview");
		createStagePreview();

		// ── Load song ───────────────────────────────────────────────
		trace("[MODCHART EDITOR] Calling loadSong()");
		loadSong();
		trace("[MODCHART EDITOR] loadSong() returned");

		// ── Timeline window ─────────────────────────────────────────
		trace("[MODCHART EDITOR] Creating timelineWindow");
		timelineWindow = new EditorWindow(0, FlxG.height / 2, FlxG.width, Std.int(FlxG.height / 2), "Timeline");
		timelineWindow.cameras = [camEditor];
		add(timelineWindow);

		trace("[MODCHART EDITOR] Creating scrollBar");
		scrollBar = new UIScrollBarHorizontal();
		scrollBar.setup(250, timelineWindow.y + 5, 1000, 0, 10, FlxG.width - 270, 20);
		scrollBar.cameras = [camEditor];
		scrollBar.onChange = function(v:Float) {
			if (vocals != null && !vocals.playing)
				Conductor.songPosition = getTimeForStep(v) + Conductor.offset;
		};
		add(scrollBar);
		if (scrollBar.thumb != null) scrollBar.thumb.cameras = [camEditor];

		// Set scrollbar length (needs scrollBar created + music loaded)
		if (FlxG.sound.music != null) {
			scrollBar.length = Conductor.getStep(FlxG.sound.music.length);
		}

		// ── Hover box ───────────────────────────────────────────────
		hoverBox = new FlxSprite(-100, 0);
		hoverBox.makeGraphic(1, 1, 0x44FFFFFF);
		hoverBox.setGraphicSize(Std.int(ROW_SIZE_X), Std.int(ROW_SIZE_Y));
		hoverBox.updateHitbox();
		hoverBox.cameras = [camTimeline];

		// ── Load events ─────────────────────────────────────────────
		trace("[MODCHART EDITOR] Calling loadEvents(false)");
		loadEvents(false);
		trace("[MODCHART EDITOR] loadEvents() returned, timelineList.length=" + timelineList.length + " events.length=" + events.length);

		trace("[MODCHART EDITOR] Calling buildXMLFromEvents()");
		buildXMLFromEvents();

		// ── Timeline UI ─────────────────────────────────────────────
		trace("[MODCHART EDITOR] Creating timeline UI");
		var valueBG = new FlxSprite(0, 0);
		valueBG.makeGraphic(1, 1);
		valueBG.setGraphicSize(50, 1280);
		valueBG.updateHitbox();
		valueBG.color = 0xff302e32;
		valueBG.cameras = [camTimelineValueList];
		valueBG.scrollFactor.set();
		add(valueBG);

		timelineUIBG.cameras = [camTimeline, camTimelineList, camTimelineValueList];
		add(timelineUIBG);
		timelineUINameText.cameras = [camTimelineList];
		add(timelineUINameText);
		timelineUIValueText.cameras = [camTimelineValueList];
		add(timelineUIValueText);
		createTimelineUI();

		// ── Separator lines ─────────────────────────────────────────
		var line = new FlxSprite(200 - 2, 0);
		line.makeGraphic(1, 1);
		line.setGraphicSize(2, 1280);
		line.updateHitbox();
		line.cameras = [camTimelineList];
		line.scrollFactor.set();
		add(line);

		var line2 = new FlxSprite(50 - 2, 0);
		line2.makeGraphic(1, 1);
		line2.setGraphicSize(2, 1280);
		line2.updateHitbox();
		line2.cameras = [camTimelineValueList];
		line2.scrollFactor.set();
		add(line2);

		// ── Beat/section separators ─────────────────────────────────
		sectionSeparator = new FlxBackdrop(null, X, 0, 0);
		sectionSeparator.x = -2;
		beatSeparator = new FlxBackdrop(null, X, 0, 0);
		beatSeparator.x = -1;

		for (sep in [sectionSeparator, beatSeparator]) {
			sep.makeSolid(1, 1, -1);
			sep.alpha = 0.5;
			sep.scrollFactor.set(1, 0);
			sep.scale.set(sep == sectionSeparator ? 4 : 2, FlxG.height / 2);
			sep.cameras = [camTimeline];
			sep.updateHitbox();
		}
		add(beatSeparator);
		add(sectionSeparator);
		add(hoverBox);

		// ── Event renderer ──────────────────────────────────────────
		trace("[MODCHART EDITOR] Creating eventRenderer");
		eventRenderer = new EventRenderer();
		eventRenderer.cameras = [camTimeline];
		add(eventRenderer);

		// ── Selection box ───────────────────────────────────────────
		selectionBox = new FlxSprite(0, 0);
		selectionBox.makeGraphic(2, 2, 0x44FFFFFF);
		selectionBox.visible = false;
		selectionBox.scrollFactor.set(1, 1);
		selectionBox.cameras = [camTimeline];
		add(selectionBox);

		// ── Quant buttons ───────────────────────────────────────────
		trace("[MODCHART EDITOR] Creating quant buttons");
		var qx = 0;
		for (q in quants) {
			var btn = new EditorButton(qx, 2, Std.string(q), function() { quant = q; }, 40, 24);
			btn.cameras = [camEditorTop];
			btn.label.cameras = [camEditorTop];
			add(btn);
			qx += 44;
		}

		FlxG.mouse.visible = true;

		trace("========================================");
		trace("[MODCHART EDITOR] create() COMPLETE");
		trace("========================================");
	}

	function createStagePreview() {
		trace("[MODCHART EDITOR] createStagePreview() STARTED");

		if (PlayState.SONG == null) {
			trace("[MODCHART EDITOR]   No SONG, skipping stage preview");
			return;
		}

		defaultCamZoom = 0.9;

		// Create characters
		var gfChar:String = PlayState.SONG.gf != null ? PlayState.SONG.gf : "gf";
		var dadChar:String = PlayState.SONG.player2 != null ? PlayState.SONG.player2 : "dad";
		var bfChar:String = PlayState.SONG.player1 != null ? PlayState.SONG.player1 : "bf";

		trace("[MODCHART EDITOR]   GF=" + gfChar + " Dad=" + dadChar + " BF=" + bfChar);

		gf = new Character(400, 130, gfChar);
		dad = new Character(100, 100, dadChar);
		boyfriend = new Boyfriend(770, 450, bfChar);

		gf.cameras = [camGame];
		dad.cameras = [camGame];
		boyfriend.cameras = [camGame];

		gf.scrollFactor.set();
		dad.scrollFactor.set();
		boyfriend.scrollFactor.set();

		stagePreviewGroup.add(gf);
		stagePreviewGroup.add(dad);
		stagePreviewGroup.add(boyfriend);
		add(stagePreviewGroup);

		trace("[MODCHART EDITOR]   Characters added to stage preview");

		// Create strumlines
		for (i in 0...2) {
			var strumOffset:Float = i == 0 ? 0.25 : 0.75;
			var strumX:Float = (FlxG.width * strumOffset) - ((Note.swagWidth * 2) / 2);
			var strumY:Float = 50;

			for (dir in 0...4) {
				var babyArrow = new FlxSprite(strumX + (Note.swagWidth * dir), strumY);
				babyArrow.makeGraphic(Std.int(Note.swagWidth * 0.7), Std.int(Note.swagWidth * 0.7), getStrumColor(dir));
				babyArrow.scrollFactor.set();
				babyArrow.cameras = [camHUD];
				babyArrow.ID = dir;
				babyArrow.alpha = 0.7;
				strumLineNotes.add(babyArrow);
			}
		}
		add(strumLineNotes);
		trace("[MODCHART EDITOR]   Strumlines added");

		// Create notes group
		notesGroup.cameras = [camGame];
		add(notesGroup);

		trace("[MODCHART EDITOR] createStagePreview() COMPLETE");
	}

	function getStrumColor(dir:Int):Int {
		return switch (dir) {
			case 0: 0xFFFF0000;
			case 1: 0xFF00FF00;
			case 2: 0xFF0000FF;
			default: 0xFFFFFF00;
		}
	}

	function loadSong() {
		trace("[MODCHART EDITOR] loadSong() STARTED");
		var hasSong = PlayState.SONG != null;
		trace("[MODCHART EDITOR]   hasSong=" + hasSong);

		var bpm:Float = 100;
		if (hasSong) {
			trace("[MODCHART EDITOR]   song=" + PlayState.SONG.song);
			trace("[MODCHART EDITOR]   difficulty=" + PlayState.storyDifficultyStr);
			if (PlayState.SONG.bpm != null) bpm = PlayState.SONG.bpm;
		}
		trace("[MODCHART EDITOR]   bpm=" + bpm);

		Conductor.changeBPM(bpm);
		Conductor.songPosition = 0;
		trace("[MODCHART EDITOR]   Conductor BPM=" + bpm + " songPosition=0");

		if (!hasSong) {
			trace("[MODCHART EDITOR]   No song data, skipping audio load");
			return;
		}

		var songName = PlayState.SONG.song;
		var diffStr = PlayState.storyDifficultyStr;

		var instPath = Paths.inst(songName, diffStr);
		trace("[MODCHART EDITOR]   instPath=" + instPath);
		trace("[MODCHART EDITOR]   inst exists=" + Assets.exists(instPath));

		if (Assets.exists(instPath)) {
			FlxG.sound.music = new flixel.sound.FlxSound().loadEmbedded(instPath);
			FlxG.sound.music.time = 0;
			FlxG.sound.music.pause();
			trace("[MODCHART EDITOR]   Instrumental loaded, time=0, paused");
		} else {
			trace("[MODCHART EDITOR]   WARNING: Instrumental NOT found");
		}

		var voicePath = Paths.voices(songName, diffStr);
		trace("[MODCHART EDITOR]   voicePath=" + voicePath);
		trace("[MODCHART EDITOR]   voice exists=" + Assets.exists(voicePath));

		if (Assets.exists(voicePath)) {
			vocals = new flixel.sound.FlxSound().loadEmbedded(voicePath);
			vocals.time = 0;
			vocals.pause();
			trace("[MODCHART EDITOR]   Vocals loaded, time=0, paused");
		} else {
			vocals = new flixel.sound.FlxSound();
			trace("[MODCHART EDITOR]   No vocals found");
		}

		if (FlxG.sound.music != null) {
			trace("[MODCHART EDITOR]   music.length=" + FlxG.sound.music.length);
		}
		trace("[MODCHART EDITOR] loadSong() COMPLETE");
	}

	function loadEvents(reload:Bool) {
		trace("[MODCHART EDITOR] loadEvents(" + reload + ") STARTED");

		// ALWAYS create default timeline items FIRST
		trace("[MODCHART EDITOR]   Step 1: Creating default timeline items");
		createTimelineItem("addCameraZoom", "addCameraZoom", null);
		createTimelineItem("addHUDZoom", "addHUDZoom", null);
		trace("[MODCHART EDITOR]   Step 1 DONE, timelineList.length=" + timelineList.length);

		if (!reload) {
			var songLower = PlayState.SONG.song.toLowerCase();
			var xmlPath:String = null;
			var diffStr = PlayState.storyDifficultyStr.toLowerCase();
			var curMod:String = utilities.Options.getData("curMod");
			var modDir:String = "mods/" + curMod + "/data/song data/" + songLower;

			trace("[MODCHART EDITOR]   Step 2: Looking for XML");
			trace("[MODCHART EDITOR]   songLower=" + songLower);
			trace("[MODCHART EDITOR]   diffStr=" + diffStr);
			trace("[MODCHART EDITOR]   curMod=" + curMod);
			trace("[MODCHART EDITOR]   modDir=" + modDir);
			trace("[MODCHART EDITOR]   modDir exists=" + sys.FileSystem.exists(modDir));

			var pathA:String = modDir + "/modchart-" + diffStr + ".xml";
			var pathB:String = modDir + "/modchart.xml";
			trace("[MODCHART EDITOR]   Checking mod: " + pathA + " exists=" + sys.FileSystem.exists(pathA));
			trace("[MODCHART EDITOR]   Checking mod: " + pathB + " exists=" + sys.FileSystem.exists(pathB));

			if (sys.FileSystem.exists(pathA)) {
				xmlPath = pathA;
				trace("[MODCHART EDITOR]   Found mod XML (difficulty)");
			} else if (sys.FileSystem.exists(pathB)) {
				xmlPath = pathB;
				trace("[MODCHART EDITOR]   Found mod XML (default)");
			} else {
				var assetPath1:String = "data/song data/" + songLower + "/modchart-" + diffStr + ".xml";
				var assetPath2:String = "data/song data/" + songLower + "/modchart.xml";
				trace("[MODCHART EDITOR]   Checking assets: " + assetPath1 + " exists=" + Assets.exists(assetPath1));
				trace("[MODCHART EDITOR]   Checking assets: " + assetPath2 + " exists=" + Assets.exists(assetPath2));
				if (Assets.exists(assetPath1)) xmlPath = assetPath1;
				else if (Assets.exists(assetPath2)) xmlPath = assetPath2;
			}

			if (xmlPath == null) {
				trace("[MODCHART EDITOR]   No modchart XML found, creating empty");
				xml = Xml.createElement("Modchart");
				xml.addChild(Xml.createElement("Init"));
				xml.addChild(Xml.createElement("Events"));
			} else {
				var xmlText:String = null;
				if (sys.FileSystem.exists(xmlPath)) {
					xmlText = sys.io.File.getContent(xmlPath);
					var l1:Int = xmlText == null ? 0 : xmlText.length;
					trace("[MODCHART EDITOR]   Read XML from filesystem, length=" + l1);
				} else {
					xmlText = Assets.getText(xmlPath);
					var l2:Int = xmlText == null ? 0 : xmlText.length;
					trace("[MODCHART EDITOR]   Read XML from assets, length=" + l2);
				}

				if (xmlText != null) {
					xml = Xml.parse(xmlText).firstElement();
					trace("[MODCHART EDITOR]   XML parsed, root=" + xml.nodeName);

					// Parse events
					for (list in xml.elementsNamed("Events")) {
						for (event in list.elementsNamed("Event")) {
							var eventType:String = event.get("type");
							trace("[MODCHART EDITOR]   Parsing event type=" + eventType);
							var e:Dynamic = parseEventFromXML(eventType, event);
							if (e != null) {
								var n:String = e.getItemName != null ? e.getItemName() : eventType;
								if (timelineIndexMap.exists(n)) {
									events.push(e);
									trace("[MODCHART EDITOR]     Added event step=" + e.step + " value=" + e.value);
								} else {
									trace("[MODCHART EDITOR]     Skipping event for " + n);
								}
							}
						}
					}
				} else {
					xml = Xml.createElement("Modchart");
					xml.addChild(Xml.createElement("Init"));
					xml.addChild(Xml.createElement("Events"));
					trace("[MODCHART EDITOR]   Could not read XML text, created empty");
				}
			}
		} else {
			timelineGroups = [];
			events = [];
		}

		trace("[MODCHART EDITOR]   Step 3: Final state");
		trace("[MODCHART EDITOR]   timelineList=" + timelineList);
		trace("[MODCHART EDITOR]   events.length=" + events.length);

		for (item in timelineItems) {
			item.currentValue = item.defaultValue;
		}

		resetValuesToDefault();
		refreshEventTimings();

		if (reload) createTimelineUI();
		trace("[MODCHART EDITOR] loadEvents() COMPLETE, events.length=" + events.length);
	}

	function parseEventFromXML(type:String, node:Xml):Dynamic {
		return switch (type) {
			case "addCameraZoom":
				{type: type, step: Std.parseFloat(node.get("step")), value: Std.parseFloat(node.get("value")), triggered: false, getItemName: function() return type};
			case "addHUDZoom":
				{type: type, step: Std.parseFloat(node.get("step")), value: Std.parseFloat(node.get("value")), triggered: false, getItemName: function() return type};
			default: null;
		}
	}

	function getItemNameFromEvent(e:Dynamic):String {
		return e.type;
	}

	public function createTimelineItem(name:String, type:String, ?object:Dynamic) {
		trace("[MODCHART EDITOR] createTimelineItem START: name=" + name);
		if (timelineIndexMap.exists(name)) {
			trace("[MODCHART EDITOR] createTimelineItem SKIP: " + name + " already exists");
			return null;
		}
		var timelineItem = {
			name: name,
			type: type,
			defaultValue: 0.0,
			currentValue: 0.0,
			lastValue: Math.NEGATIVE_INFINITY,
			property: "",
			object: object
		};
		timelineItems.push(timelineItem);
		timelineList.push(name);
		timelineIndexMap.set(name, timelineItems.length - 1);
		trace("[MODCHART EDITOR] createTimelineItem OK: " + name + " idx=" + (timelineItems.length - 1) + " listLen=" + timelineList.length);
		return timelineItem;
	}

	function resetValuesToDefault() {
		for (item in timelineItems) {
			item.currentValue = item.defaultValue;
			item.lastValue = Math.NEGATIVE_INFINITY;
		}
	}

	function createTimelineUI() {
		trace("[MODCHART EDITOR] createTimelineUI() STARTED, items=" + timelineList.length);
		timelineUIBG.clear();
		timelineUINameText.clear();
		timelineUIValueText.clear();
		timelineUIList = [];

		for (i => name in timelineList) {
			var bg = new FlxSprite(0, ROW_SIZE_Y * i);
			bg.makeGraphic(1, 1);
			bg.setGraphicSize(FlxG.width, Std.int(ROW_SIZE_Y));
			bg.updateHitbox();
			bg.cameras = [camTimeline, camTimelineList, camTimelineValueList];
			bg.scrollFactor.set(0, 1);
			bg.color = i % 2 == 1 ? 0xFF272727 : 0xFF545454;
			timelineUIBG.add(bg);

			var text = new FlxText(10, ROW_SIZE_Y * i, 0, name, 15);
			text.color = 0xFFFFFFFF;
			text.cameras = [camTimelineList];
			timelineUINameText.add(text);

			var valueText = new FlxText(10, ROW_SIZE_Y * i, 0, "-", 15);
			valueText.color = 0xFFAAAAAA;
			valueText.cameras = [camTimelineValueList];
			timelineUIValueText.add(valueText);

			timelineUIList.push({bg: bg, nameText: text, valueText: valueText});
			trace("[MODCHART EDITOR]   Timeline item " + i + ": " + name);
		}

		for (grp in timelineGroups) {
			grp.bg = new FlxSprite(0, ROW_SIZE_Y * grp.startIndex);
			grp.bg.makeGraphic(1, 1);
			grp.bg.setGraphicSize(FlxG.width, Std.int(ROW_SIZE_Y * (grp.endIndex - grp.startIndex)));
			grp.bg.updateHitbox();
			grp.bg.cameras = [camTimeline, camTimelineList, camTimelineValueList];
			grp.bg.scrollFactor.set(0, 1);
			grp.bg.color = grp.color;
			grp.bg.alpha = 0.15;
			timelineUIBG.add(grp.bg);
		}
		trace("[MODCHART EDITOR] createTimelineUI() COMPLETE, timelineUIList.length=" + timelineUIList.length);
	}

	function refreshEventTimings() {
		eventIndexList = [];

		for (item in timelineItems) {
			item.currentValue = item.defaultValue;
			item.lastValue = Math.NEGATIVE_INFINITY;
			eventIndexList.push(-1);
		}

		for (i in 0...events.length) {
			var e = events[i];
			e.lastIndex = -1;
			e.nextIndex = -1;

			var n = getItemNameFromEvent(e);
			var itemIndex = timelineIndexMap.get(n);
			if (itemIndex == null) continue;
			e.lastValue = timelineItems[itemIndex].currentValue;
			e.timelineIndex = itemIndex;
			if (e.time != null) e.easeIndex = ModchartConstants.SHADER_EASE_LIST.indexOf(e.ease);
			if (e.selected == null) e.selected = false;

			if (eventIndexList[itemIndex] == -1) {
				eventIndexList[itemIndex] = i;
			} else {
				var lastIndex = eventIndexList[itemIndex];
				events[lastIndex].nextIndex = i;
				e.lastIndex = lastIndex;
				e.lastValue = events[lastIndex].value;
				if (events[lastIndex].DI_value != null && events[lastIndex].DI_value)
					e.lastValue = -e.lastValue;
				eventIndexList[itemIndex] = i;
			}
		}

		var curStepFloat = Conductor.getStep(Conductor.songPosition);
		var currentStep = curStepFloat;
		if (vocals != null && !vocals.playing) {
			currentStep = conductorSprY / ROW_SIZE_X;
		}
		for (itemIndex => index in eventIndexList) {
			var i = index;
			if (i < 0 || i >= events.length || events[i] == null) continue;

			if (events[i].nextIndex != -1) {
				while (true) {
					var nextIndex = events[i].nextIndex;
					if (nextIndex < 0 || nextIndex >= events.length) break;
					if (currentStep >= events[nextIndex].step) {
						i = nextIndex;
						if (events[i].nextIndex == -1) break;
					} else break;
				}
			}
			if (events[i].lastIndex != -1) {
				while (true) {
					var lastI = events[i].lastIndex;
					if (lastI < 0 || lastI >= events.length) break;
					if (currentStep < events[lastI].step + (events[lastI].time != null ? events[lastI].time : 0.0)) {
						i = lastI;
						if (events[i].lastIndex == -1) break;
					} else break;
				}
			}
			if (i != index) eventIndexList[itemIndex] = i;
		}
	}

	var lastStep:Float = Math.NEGATIVE_INFINITY;

	function updateEvents(?forceStep:Float = null) {
		var currentStep = Conductor.getStep(Conductor.songPosition);
		if (vocals != null && !vocals.playing) {
			currentStep = conductorSprY / ROW_SIZE_X;
		}
		if (forceStep != null) currentStep = forceStep;

		for (itemIndex => index in eventIndexList) {
			var i = index;
			if (i < 0 || i >= events.length || events[i] == null) continue;

			if (lastStep != currentStep) {
				if (currentStep > lastStep) {
					if (events[i].nextIndex != -1) {
						while (true) {
							var nextIndex = events[i].nextIndex;
							if (nextIndex < 0 || nextIndex >= events.length) break;
							if (currentStep >= events[nextIndex].step) {
								i = nextIndex;
								if (events[i].nextIndex == -1) break;
							} else break;
						}
					}
				} else {
					if (events[i].lastIndex != -1) {
						while (true) {
							var lastI = events[i].lastIndex;
							if (lastI < 0 || lastI >= events.length) break;
							if (currentStep < events[lastI].step + (events[lastI].time != null ? events[lastI].time : 0.0)) {
								i = lastI;
								if (events[i].lastIndex == -1) break;
							} else break;
						}
					}
				}
			}

			if (i != index) eventIndexList[itemIndex] = i;

			var e = events[i];
			if (currentStep >= e.step) {
				var item = timelineItems[itemIndex];
				executeEventEditor(currentStep, e, item);
			} else {
				timelineItems[itemIndex].currentValue = e.lastValue;
			}
		}

		for (i => item in timelineItems) {
			if (item.currentValue != item.lastValue) {
				item.lastValue = item.currentValue;
				if (i < timelineUIList.length) {
					timelineUIList[i].valueText.text = Std.string(FlxMath.roundDecimal(item.currentValue, 2));
				}
			}
		}

		lastStep = currentStep;
	}

	function executeEventEditor(currentStep:Float, e:Dynamic, item:Dynamic) {
		switch (e.type) {
			case "addCameraZoom":
				if (!e.triggered && Math.floor(currentStep) == Math.floor(e.step)) {
					camGame.zoom += e.value;
					e.triggered = true;
				}
				if (Math.floor(currentStep) != Math.floor(e.step)) e.triggered = false;
			case "addHUDZoom":
				if (!e.triggered && Math.floor(currentStep) == Math.floor(e.step)) {
					camHUD.zoom += e.value;
					e.triggered = true;
				}
				if (Math.floor(currentStep) != Math.floor(e.step)) e.triggered = false;
		}
	}

	function buildXMLFromEvents(?newInitEvents:Xml = null, ?packaged:Bool = false):Xml {
		var newXml = Xml.createElement("Modchart");
		var initEvents = newInitEvents == null ? Xml.createElement("Init") : newInitEvents;
		var xmlEvents = Xml.createElement("Events");

		if (xml != null && newInitEvents == null) {
			for (list in xml.elementsNamed("Init")) {
				for (child in list.elements()) {
					initEvents.addChild(Xml.parse(child.toString()));
				}
			}
		}

		for (i in 0...events.length) {
			var e = events[i];
			var node = Xml.createElement("Event");
			node.set("type", e.type);
			node.set("step", Std.string(e.step));
			node.set("value", Std.string(e.value));
			xmlEvents.addChild(node);
		}

		newXml.addChild(initEvents);
		newXml.addChild(xmlEvents);
		refreshEventTimings();
		return newXml;
	}

	function _save() {
		xml = buildXMLFromEvents();
		var songLower = PlayState.SONG.song.toLowerCase();
		var path = "mods/" + utilities.Options.getData("curMod") + "/data/song data/" + songLower + "/modchart.xml";
		var dir = "mods/" + utilities.Options.getData("curMod") + "/data/song data/" + songLower;
		if (!sys.FileSystem.exists(dir)) sys.FileSystem.createDirectory(dir);
		sys.io.File.saveContent(path, Printer.print(xml, true));
		trace("[MODCHART EDITOR] Saved to " + path);
	}

	function _exit() {
		destroyStatic();
		FlxG.switchState(() -> new toolbox.ToolboxState());
	}

	function quantStep(step:Float):Float {
		var stepMulti:Float = 1 / (quant / 16);
		return Math.floor(step / stepMulti) * stepMulti;
	}

	function addEvent(step:Float, item:Dynamic) {
		updateEvents(step);
		var e:Dynamic = switch (item.type) {
			case "addCameraZoom":
				{type: "addCameraZoom", step: step, value: 0.01, triggered: false, time: null, ease: "linear", easeIndex: 0, lastValue: 0.0, selected: false, timelineIndex: -1, lastIndex: -1, nextIndex: -1, getItemName: function() return "addCameraZoom"};
			case "addHUDZoom":
				{type: "addHUDZoom", step: step, value: 0.01, triggered: false, time: null, ease: "linear", easeIndex: 0, lastValue: 0.0, selected: false, timelineIndex: -1, lastIndex: -1, nextIndex: -1, getItemName: function() return "addHUDZoom"};
			default: null;
		}
		if (e != null) {
			SortedArrayHelper.addSorted(events, e, function(n) { return n.step; });
			refreshEventTimings();
			editEvent(e, true);
		}
		resetSelection();
	}

	function editEvent(e:Dynamic, justPlaced:Bool) {
		CURRENT_EVENT = e;
		EVENT_EDIT_CALLBACK = function() { refreshEventTimings(); };
		EVENT_EDIT_CANCEL_CALLBACK = function() {
			if (justPlaced) { events.remove(e); e = null; }
			refreshEventTimings();
		};
		EVENT_DELETE_CALLBACK = function() {
			if (selectedEvents.contains(e)) selectedEvents.remove(e);
			events.remove(e);
			e = null;
			refreshEventTimings();
		};
		if (vocals != null) vocals.pause();
		FlxG.switchState(() -> new toolbox.modcharteditor.substates.EventEditSubstate());
	}

	function selectEvent(e:Dynamic, reset:Bool) {
		if (reset) resetSelection();
		SortedArrayHelper.addSorted(selectedEvents, e, function(n) { return n.step; });
		e.selected = true;
	}

	function resetSelection() {
		for (event in selectedEvents) event.selected = false;
		selectedEvents = [];
	}

	function _edit_copy() {
		clipboard = [];
		for (event in selectedEvents) {
			clipboard.push(copyEvent(event));
		}
		clipboard.sort(function(a, b) {
			if (a.step < b.step) return -1;
			else if (a.step > b.step) return 1;
			return 0;
		});
	}

	function copyEvent(e:Dynamic):Dynamic {
		return {
			type: e.type, step: e.step, value: e.value, triggered: false,
			time: e.time, ease: e.ease, easeIndex: e.easeIndex,
			lastValue: e.lastValue, selected: false, timelineIndex: e.timelineIndex,
			lastIndex: -1, nextIndex: -1, getItemName: e.getItemName
		};
	}

	function _edit_paste() {
		resetSelection();
		if (clipboard.length > 0) {
			var curStep = Std.int(Conductor.getStep(Conductor.songPosition));
			var diff = curStep - clipboard[0].step;
			for (event in clipboard) {
				var e = copyEvent(event);
				e.step += diff;
				SortedArrayHelper.addSorted(events, e, function(n) { return n.step; });
				selectEvent(e, false);
			}
			refreshEventTimings();
		}
	}

	function _edit_cut() { _edit_copy(); _edit_delete(); }
	function _edit_delete() {
		for (e in selectedEvents) events.remove(e);
		selectedEvents = [];
		refreshEventTimings();
	}
	function _edit_shiftleft() {
		for (event in selectedEvents) { event.step -= 1; if (event.step < 0) event.step = 0; }
		sortAllEvents();
		refreshEventTimings();
	}
	function _edit_shiftright() {
		for (event in selectedEvents) event.step += 1;
		sortAllEvents();
		refreshEventTimings();
	}
	function sortAllEvents() {
		events.sort(function(a, b) {
			if (a.step < b.step) return -1;
			else if (a.step > b.step) return 1;
			return 0;
		});
	}

	function _playback_play() {
		if (FlxG.sound.music == null) return;
		if (Conductor.songPosition >= FlxG.sound.music.length - Conductor.offset) return;
		if (FlxG.sound.music.playing) {
			FlxG.sound.music.pause();
			if (vocals != null) vocals.pause();
		} else {
			FlxG.sound.music.play(true, Conductor.songPosition + Conductor.offset);
			if (vocals != null) vocals.play(true, FlxG.sound.music.time);
		}
	}

	function getTimeForStep(step:Float):Float {
		return step * Conductor.stepCrochet;
	}

	function timeToStr(ms:Float):String {
		var totalSec = Math.floor(ms / 1000);
		var min = Math.floor(totalSec / 60);
		var sec = totalSec % 60;
		var s1 = min < 10 ? "0" : "";
		var s2 = sec < 10 ? "0" : "";
		return s1 + min + ":" + s2 + sec;
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (FlxG.sound.music == null) {
			songPosText.text = "No song loaded";
			return;
		}

		ROW_SIZE_X = FlxMath.lerp(ROW_SIZE_X, targetRowSizeX, 0.2);
		ROW_SIZE_Y = FlxMath.lerp(ROW_SIZE_Y, targetRowSizeY, 0.2);

		var curStepFloat = Conductor.getStep(Conductor.songPosition);
		if (vocals != null && vocals.playing || __firstFrame) {
			conductorSprY = curStepFloat * ROW_SIZE_X;
		} else {
			conductorSprY = FlxMath.lerp(conductorSprY, curStepFloat * ROW_SIZE_X, __firstFrame ? 1 : 1 / 3);
		}
		if (eventRenderer != null) eventRenderer.conductorPos = conductorSprY / ROW_SIZE_X;

		__crochet = ((60 / Conductor.bpm) * 1000);

		// Scroll
		if (FlxG.mouse.x > 250) {
			if (FlxG.keys.pressed.CONTROL) {
				if (FlxG.mouse.wheel != 0) {
					targetRowSizeX += FlxG.mouse.wheel * 2;
					targetRowSizeX = FlxMath.bound(targetRowSizeX, 4, 100);
				}
			} else {
				_timelineScrollY += (FlxG.keys.pressed.SHIFT ? 8.0 : 1.0) * -FlxG.mouse.wheel * ROW_SIZE_Y;
				_timelineScrollY = FlxMath.bound(_timelineScrollY, 0, Math.max(0, 30 + (ROW_SIZE_Y * timelineList.length) - FlxG.height / 2.25));
				camTimelineValueList.scroll.y = camTimeline.scroll.y = camTimelineList.scroll.y = FlxMath.lerp(camTimelineList.scroll.y, _timelineScrollY, 0.15);
			}
		} else {
			if (vocals != null && !vocals.playing) {
				Conductor.songPosition -= (__crochet * 0.25 * (FlxG.keys.pressed.SHIFT ? 8.0 : 1.0) * FlxG.mouse.wheel) - Conductor.offset;
			}
		}

		var songLength = FlxG.sound.music.length;
		Conductor.songPosition = FlxMath.bound(Conductor.songPosition + Conductor.offset, 0, songLength);
		if (Conductor.songPosition >= songLength - Conductor.offset) {
			FlxG.sound.music.pause();
			if (vocals != null) vocals.pause();
		}

		var stepStr = Std.int(Conductor.getStep(Conductor.songPosition));
		var beatStr = Std.int(Conductor.getBeat(Conductor.songPosition));
		songPosText.text = timeToStr(Conductor.songPosition) + " / " + timeToStr(songLength) + "  |  Step: " + stepStr + "  |  Beat: " + beatStr + "  |  BPM: " + Conductor.bpm;

		camGame.zoom = FlxMath.lerp(camGame.zoom, defaultCamZoom, 0.05);
		camHUD.zoom = FlxMath.lerp(camHUD.zoom, 1, 0.05);

		if (scrollBar != null) {
			scrollBar.size = (FlxG.width - 250) / ROW_SIZE_X;
			scrollBar.start = curStepFloat - (scrollBar.size / 2);
		}

		updateEvents();
		if (eventRenderer != null) eventRenderer.events = events;

		// Hover box
		var mousePos = FlxG.mouse.getWorldPosition(camTimeline);
		if (camTimeline != null) {
			hoverBox.x = quantStep(mousePos.x / ROW_SIZE_X) * ROW_SIZE_X;
			hoverBox.y = Math.floor(mousePos.y / ROW_SIZE_Y) * ROW_SIZE_Y;
			if (eventRenderer != null) {
				eventRenderer.gridSizeX = ROW_SIZE_X;
				eventRenderer.gridSizeY = ROW_SIZE_Y;
				eventRenderer._timelineScrollY = camTimeline.scroll.y;
			}
		}

		// Selection drag
		if (FlxG.mouse.justPressed && timelineWindow != null) {
			dragStartPos = FlxG.mouse.getWorldPosition(camTimeline);
			isDragging = false;
		} else if (FlxG.mouse.justReleased) {
			if (isDragging) {
				resetSelection();
				for (e in events) {
					if (!selectedEvents.contains(e)) {
						var ex = e.step * ROW_SIZE_X;
						var ey = e.timelineIndex * ROW_SIZE_Y;
						if ((selectionBox.x + selectionBox.width > ex) && (selectionBox.x < ex + 20) &&
							(selectionBox.y + selectionBox.height > ey) && (selectionBox.y < ey + 20)) {
							selectEvent(e, false);
						}
					}
				}
			}
			dragStartPos = null;
		}

		selectionBox.visible = false;
		if (dragStartPos != null) {
			if (FlxG.mouse.pressed && (Math.abs(mousePos.x - dragStartPos.x) > 20 || Math.abs(mousePos.y - dragStartPos.y) > 20))
				isDragging = true;
		}
		if (FlxG.mouse.pressed && dragStartPos != null && isDragging) {
			selectionBox.visible = true;
			selectionBox.x = Math.min(mousePos.x, dragStartPos.x);
			selectionBox.y = Math.min(mousePos.y, dragStartPos.y);
			selectionBox.scale.set(Math.abs(mousePos.x - dragStartPos.x), Math.abs(mousePos.y - dragStartPos.y));
			selectionBox.updateHitbox();
		}

		// Click to add/edit event
		if (FlxG.mouse.justReleased && !isDragging) {
			var clickedEvent:Dynamic = null;
			if (eventRenderer != null) {
				for (i in eventRenderer.getVisibleStartIndex()...eventRenderer.getVisibleEndIndex()) {
					if (i < 0 || i >= events.length) continue;
					var e = events[i];
					var ex = e.step * ROW_SIZE_X;
					var ey = e.timelineIndex * ROW_SIZE_Y;
					if ((mousePos.x >= ex) && (mousePos.x < ex + 20) && (mousePos.y >= ey) && (mousePos.y < ey + 20)) {
						clickedEvent = e;
						break;
					}
				}
			}

			if (FlxG.keys.pressed.CONTROL) {
				if (clickedEvent != null) selectEvent(clickedEvent, false);
			} else {
				if (clickedEvent == null) {
					var step = quantStep(mousePos.x / ROW_SIZE_X);
					var timelineIndex = Math.floor(mousePos.y / ROW_SIZE_Y);
					if (timelineIndex > -1 && timelineIndex < timelineList.length) {
						addEvent(step, timelineItems[timelineIndex]);
					}
				} else {
					editEvent(clickedEvent, false);
				}
			}
		}

		if (FlxG.mouse.justReleased) isDragging = false;

		// Keyboard
		if (FlxG.keys.justPressed.S && FlxG.keys.pressed.CONTROL) _save();
		if (FlxG.keys.justPressed.C && FlxG.keys.pressed.CONTROL) _edit_copy();
		if (FlxG.keys.justPressed.V && FlxG.keys.pressed.CONTROL) _edit_paste();
		if (FlxG.keys.justPressed.X && FlxG.keys.pressed.CONTROL) _edit_cut();
		if (FlxG.keys.justPressed.DELETE) _edit_delete();
		if (FlxG.keys.justPressed.SPACE) _playback_play();
		if (FlxG.keys.pressed.SHIFT && FlxG.keys.justPressed.LEFT) _edit_shiftleft();
		if (FlxG.keys.pressed.SHIFT && FlxG.keys.justPressed.RIGHT) _edit_shiftright();
		if (FlxG.keys.justPressed.HOME) Conductor.songPosition = 0;
		if (FlxG.keys.justPressed.END) Conductor.songPosition = FlxG.sound.music.length;
		if (FlxG.keys.justPressed.A) Conductor.songPosition -= (__crochet * Conductor.timeScale[0]);
		if (FlxG.keys.justPressed.D) Conductor.songPosition += (__crochet * Conductor.timeScale[0]);
		if (FlxG.keys.justPressed.ESCAPE) _exit();

		__firstFrame = false;
	}
}
