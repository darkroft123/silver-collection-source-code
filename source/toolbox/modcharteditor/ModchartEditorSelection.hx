package toolbox.modcharteditor;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.group.FlxGroup;
import flixel.math.FlxMath;
import states.MusicBeatState;
import states.PlayState;
import game.SongLoader;
import lime.utils.Assets;

using StringTools;

class ModchartEditorSelection extends MusicBeatState {
	var songs:Array<{name:String, difficulties:Array<String>}> = [];
	var selectedIndex:Int = 0;
	var selectedDiffIndex:Int = 0;
	var showingDiff:Bool = false;
	var currentSong:Null<{name:String, difficulties:Array<String>}> = null;

	var titleText:FlxText;
	var songListTexts:Array<FlxText> = [];
	var diffListTexts:Array<FlxText> = [];
	var scrollOffset:Int = 0;
	var maxVisible:Int = 20;

	var bg:FlxSprite;

	override function create() {
		trace("========================================");
		trace("[MODCHART SELECTION] create() STARTED");
		trace("========================================");
		super.create();

		trace("[MODCHART SELECTION] Creating bg");
		bg = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xFF1A1A24);
		add(bg);

		trace("[MODCHART SELECTION] Creating titleText");
		titleText = new FlxText(20, 10, 0, "MODCHART EDITOR - Select Song", 16);
		titleText.color = 0xFFFFFFFF;
		add(titleText);

		trace("[MODCHART SELECTION] Calling loadSongList()");
		loadSongList();
		trace("[MODCHART SELECTION] Songs loaded: " + songs.length);
		for (s in songs) {
			trace("[MODCHART SELECTION]   - " + s.name + " [" + s.difficulties.join(", ") + "]");
		}

		trace("[MODCHART SELECTION] Calling createSongListUI()");
		createSongListUI();

		trace("[MODCHART SELECTION] Setting mouse visible");
		FlxG.mouse.visible = true;

		trace("========================================");
		trace("[MODCHART SELECTION] create() COMPLETE");
		trace("========================================");
	}

	function loadSongList() {
		trace("[MODCHART SELECTION] loadSongList() STARTED");
		songs = [];

		var paths = [
			"assets/data/song data",
			"mods/" + utilities.Options.getData("curMod") + "/data/song data"
		];

		for (p in paths) {
			trace("[MODCHART SELECTION]   Checking: " + p + " exists=" + sys.FileSystem.exists(p));
			if (sys.FileSystem.exists(p)) {
				for (entry in sys.FileSystem.readDirectory(p)) {
					if (sys.FileSystem.isDirectory('$p/$entry')) {
						var diffs = [];
						var chartDir = '$p/$entry';
						for (file in sys.FileSystem.readDirectory(chartDir)) {
							if (file.endsWith(".json")) {
								var diff = file.replace(entry + "-", "").replace(".json", "");
								if (diff != "" && diff != file) diffs.push(diff);
							}
						}
						if (diffs.length > 0) {
							trace("[MODCHART SELECTION]   Found song: " + entry + " with " + diffs.length + " difficulties");
							songs.push({name: entry, difficulties: diffs});
						}
					}
				}
			}
		}

		songs.sort(function(a, b) {
			return (a.name < b.name) ? -1 : (a.name > b.name) ? 1 : 0;
		});
		trace("[MODCHART SELECTION] loadSongList() COMPLETE, total=" + songs.length);
	}

	function createSongListUI() {
		trace("[MODCHART SELECTION] createSongListUI() STARTED");
		for (t in songListTexts) { t.destroy(); remove(t); }
		songListTexts = [];

		var yStart = 40;
		for (i in scrollOffset...Std.int(Math.min(scrollOffset + maxVisible, songs.length))) {
			var s = songs[i];
			var isSelected = (i == selectedIndex && !showingDiff);
			var txt = new FlxText(40, yStart + (i - scrollOffset) * 24, 0, s.name, 14);
			txt.color = isSelected ? 0xFFFFFF00 : 0xFFFFFFFF;
			add(txt);
			songListTexts.push(txt);

			if (isSelected) {
				var arrow = new FlxText(20, txt.y, 0, ">", 14);
				arrow.color = 0xFFFFFF00;
				add(arrow);
				songListTexts.push(arrow);
			}
		}

		if (showingDiff && currentSong != null) {
			trace("[MODCHART SELECTION] Showing difficulties for " + currentSong.name);
			var diffTitle = new FlxText(FlxG.width / 2 + 40, 40, 0, '${currentSong.name} - Select Difficulty:', 14);
			diffTitle.color = 0xFFFFFF00;
			add(diffTitle);
			songListTexts.push(diffTitle);

			for (i in 0...currentSong.difficulties.length) {
				var d = currentSong.difficulties[i];
				var dtxt = new FlxText(FlxG.width / 2 + 40, 60 + i * 24, 0, d, 14);
				dtxt.color = (i == selectedDiffIndex) ? 0xFFFFFF00 : 0xFFFFFFFF;
				add(dtxt);
				diffListTexts.push(dtxt);
			}
		}

		var helpText = new FlxText(20, FlxG.height - 30, 0, "SPACE/ENTER: Select | ESCAPE: Back | Mouse wheel: Scroll", 10);
		helpText.color = 0xFFAAAAAA;
		add(helpText);
		songListTexts.push(helpText);

		trace("[MODCHART SELECTION] createSongListUI() COMPLETE");
	}

	function openSong() {
		trace("[MODCHART SELECTION] openSong() - opening " + currentSong.name + " / " + currentSong.difficulties[selectedDiffIndex]);
		if (currentSong == null) {
			trace("[MODCHART SELECTION] openSong() - currentSong is NULL, returning");
			return;
		}
		var diff = currentSong.difficulties[selectedDiffIndex];
		PlayState.SONG = SongLoader.loadFromJson(diff, currentSong.name);
		trace("[MODCHART SELECTION] SONG loaded: " + (PlayState.SONG != null ? PlayState.SONG.song : "NULL"));
		trace("[MODCHART SELECTION] Switching to ModchartEditor...");
		FlxG.switchState(() -> new toolbox.modcharteditor.ModchartEditor());
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		if (!showingDiff) {
			if (FlxG.keys.justPressed.UP) {
				selectedIndex--;
				if (selectedIndex < 0) selectedIndex = songs.length - 1;
				if (selectedIndex < scrollOffset) scrollOffset = selectedIndex;
				if (selectedIndex >= scrollOffset + maxVisible) scrollOffset = selectedIndex - maxVisible + 1;
				refreshList();
			}
			if (FlxG.keys.justPressed.DOWN) {
				selectedIndex++;
				if (selectedIndex >= songs.length) selectedIndex = 0;
				if (selectedIndex >= scrollOffset + maxVisible) scrollOffset++;
				if (selectedIndex < scrollOffset) scrollOffset = selectedIndex;
				refreshList();
			}
			if (FlxG.keys.justPressed.ENTER || FlxG.keys.justPressed.SPACE) {
				trace("[MODCHART SELECTION] ENTER/SPACE pressed, opening song " + songs[selectedIndex].name);
				if (songs.length > 0) {
					currentSong = songs[selectedIndex];
					showingDiff = true;
					selectedDiffIndex = 0;
					refreshList();
				}
			}
		} else {
			if (currentSong != null) {
				if (FlxG.keys.justPressed.UP) {
					selectedDiffIndex--;
					if (selectedDiffIndex < 0) selectedDiffIndex = currentSong.difficulties.length - 1;
					refreshList();
				}
				if (FlxG.keys.justPressed.DOWN) {
					selectedDiffIndex++;
					if (selectedDiffIndex >= currentSong.difficulties.length) selectedDiffIndex = 0;
					refreshList();
				}
				if (FlxG.keys.justPressed.ENTER || FlxG.keys.justPressed.SPACE) {
					openSong();
				}
			}
			if (FlxG.keys.justPressed.ESCAPE) {
				showingDiff = false;
				currentSong = null;
				refreshList();
			}
		}

		if (FlxG.keys.justPressed.ESCAPE && !showingDiff) {
			FlxG.switchState(() -> new toolbox.ToolboxState());
		}

		if (FlxG.mouse.wheel != 0) {
			scrollOffset -= FlxG.mouse.wheel;
			scrollOffset = Std.int(FlxMath.bound(scrollOffset, 0, Math.max(0, songs.length - maxVisible)));
			refreshList();
		}
	}

	function refreshList() {
		for (t in songListTexts) { t.destroy(); remove(t); }
		for (t in diffListTexts) { t.destroy(); remove(t); }
		songListTexts = [];
		diffListTexts = [];
		createSongListUI();
	}
}
