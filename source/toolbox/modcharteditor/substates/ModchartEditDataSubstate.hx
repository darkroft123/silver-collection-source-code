package toolbox.modcharteditor.substates;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.group.FlxGroup;
import flixel.math.FlxPoint;
import flixel.math.FlxMath;
import flixel.FlxCamera;
import substates.MusicBeatSubstate;
import toolbox.modcharteditor.EditorUI;
import toolbox.modcharteditor.ModchartEditor;
import haxe.xml.Printer;
import Xml;

using StringTools;

class ModchartEditDataSubstate extends MusicBeatSubstate {
	var bg:FlxSprite;
	var windowSpr:FlxSprite;
	var titleText:FlxText;
	var itemList:Array<ModchartItemEntry> = [];
	var listCamera:FlxCamera;

	var windowWidth:Int = 960;
	var windowHeight:Int = 480;

	public function new() {
		super();
	}

	override function create() {
		super.create();

		bg = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0x88000000);
		bg.scrollFactor.set();
		add(bg);

		var cx = (FlxG.width - windowWidth) / 2;
		var cy = (FlxG.height - windowHeight) / 2;

		windowSpr = new FlxSprite(cx, cy).makeGraphic(windowWidth, windowHeight, 0xFF1A1A24);
		windowSpr.scrollFactor.set();
		add(windowSpr);

		titleText = new FlxText(cx + 10, cy + 6, 0, "Edit Modchart Init Data", 14);
		titleText.color = 0xFFFFFF00;
		titleText.scrollFactor.set();
		add(titleText);

		// List camera
		listCamera = new FlxCamera(Std.int(cx), Std.int(cy + 36), windowWidth, windowHeight - 80);
		listCamera.bgColor = 0xFF1A1A24;
		FlxG.cameras.add(listCamera, false);

		// Load existing init data
		if (ModchartEditor.CURRENT_XML != null) {
			for (list in ModchartEditor.CURRENT_XML.elementsNamed("Init")) {
				for (child in list.elements()) {
					var entry = new ModchartItemEntry(child, listCamera);
					entry.camera = listCamera;
					entry.cameras = [listCamera];
					add(entry);
					itemList.push(entry);
				}
			}
		}

		// Add button
		var addBtn = new EditorButton(cx + 10, cy + windowHeight - 36, "+ Add Modifier", function() {
			var node = Xml.createElement("Modifier");
			node.set("name", "new_modifier");
			node.set("type", "none");
			node.set("file", "");
			var entry = new ModchartItemEntry(node, listCamera);
			entry.camera = listCamera;
			entry.cameras = [listCamera];
			add(entry);
			itemList.push(entry);
		}, 120, 24);
		addBtn.camera = camera;
		add(addBtn);
		addBtn.label.camera = camera;

		// Save button
		var saveBtn = new EditorButton(cx + windowWidth - 260, cy + windowHeight - 36, "Save & Close", function() {
			save();
			close();
			if (ModchartEditor.ITEM_EDIT_SAVE_CALLBACK != null) ModchartEditor.ITEM_EDIT_SAVE_CALLBACK();
		}, 120, 28);
		saveBtn.camera = camera;
		add(saveBtn);
		saveBtn.label.camera = camera;

		// Close button
		var closeBtn = new EditorButton(cx + windowWidth - 130, cy + windowHeight - 36, "Close", function() {
			close();
		}, 120, 28);
		closeBtn.camera = camera;
		add(closeBtn);
		closeBtn.label.camera = camera;

		FlxG.mouse.visible = true;
	}

	function save() {
		var initEvents = Xml.createElement("Init");
		for (entry in itemList) {
			var node = entry.saveToNode();
			if (node != null) initEvents.addChild(node);
		}
		ModchartEditor.ITEM_EDIT_SAVED_INIT_EVENTS = initEvents;
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		// Scroll the list
		if (listCamera != null) {
			if (FlxG.mouse.x >= listCamera.x && FlxG.mouse.x <= listCamera.x + listCamera.width &&
				FlxG.mouse.y >= listCamera.y && FlxG.mouse.y <= listCamera.y + listCamera.height) {
				listCamera.scroll.y -= FlxG.mouse.wheel * 16;
				listCamera.scroll.y = Math.max(0, listCamera.scroll.y);
			}
		}

		if (FlxG.keys.justPressed.ESCAPE) close();
	}

	override function destroy() {
		if (listCamera != null && FlxG.cameras.list.contains(listCamera)) {
			FlxG.cameras.remove(listCamera);
		}
		super.destroy();
	}
}

class ModchartItemEntry extends FlxSprite {
	public var nameLabel:FlxText;
	public var valueLabel:FlxText;
	public var deleteBtn:EditorButton;
	public var node:Xml;
	public var entryHeight:Int = 28;

	var _listCamera:FlxCamera;
	var _bg:FlxSprite;

	public function new(data:Xml, cam:FlxCamera) {
		super();
		_listCamera = cam;

		makeGraphic(928, entryHeight, 0xFF2A2A34);
		node = data;

		var nameStr = data.get("name") != null ? data.get("name") : "unknown";
		nameLabel = new FlxText(10, 4, 0, nameStr, 12);
		nameLabel.color = 0xFFFFFFFF;
		nameLabel.scrollFactor.set();

		var typeStr = data.get("type") != null ? data.get("type") : "";
		valueLabel = new FlxText(200, 4, 0, typeStr, 12);
		valueLabel.color = 0xFFAAAAAA;
		valueLabel.scrollFactor.set();

		deleteBtn = new EditorButton(890, 2, "X", function() {
			if (parent != null) {
				cast(parent, Dynamic).remove(this);
				destroy();
			}
		}, 28, 24);
		deleteBtn.camera = cam;
		deleteBtn.label.camera = cam;
	}

	public function saveToNode():Xml {
		return Xml.parse(node.toString());
	}

	override public function draw() {
		super.draw();
		if (nameLabel != null) {
			nameLabel.x = x + 10;
			nameLabel.y = y + 4;
			nameLabel.camera = _listCamera;
			nameLabel.draw();
		}
		if (valueLabel != null) {
			valueLabel.x = x + 200;
			valueLabel.y = y + 4;
			valueLabel.camera = _listCamera;
			valueLabel.draw();
		}
		if (deleteBtn != null) {
			deleteBtn.x = x + 890;
			deleteBtn.y = y + 2;
			deleteBtn.draw();
		}
	}
}
