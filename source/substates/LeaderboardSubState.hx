package substates;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.math.FlxMath;
import flixel.FlxCamera;

import states.FreeplayState;
import utilities.GameJoltUtil;
import utilities.Options;
import utilities.DevList;
import utilities.ScoreValidator;
import game.SongLoader;
import flixel.tweens.FlxTween;
import haxe.EntryPoint;

class LeaderboardRow
{
	public var pos:FlxText;
	public var name:FlxText;
	public var score:FlxText;
	public var acc:FlxText;
	public var miss:FlxText;
	public var stars:FlxText;
	public var rank:FlxText;
	public var dev:FlxText;
	public var modsText:FlxText;

	public var mods:Array<String> = [];
	public var modIndex:Int = 0;
	public var modTimer:Float = 0;

	public function new() {}
}

class LeaderboardSubState extends MusicBeatSubstate
{
	var uiCamera:FlxCamera = new FlxCamera();

	var bg:FlxSprite;

	var title:FlxText;
	var subtitle:FlxText;
	var status:FlxText;
	var pageText:FlxText;

	var centerText:FlxText;
	var loadingTimer:Float = 0;
	var isLoading:Bool = false;

	var leftPanel:FlxSprite;
	var personalPanel:FlxSprite;
	var userHighlight:FlxSprite;

	var personalText:FlxText;
	var diffListText:FlxText;

	var data:Array<Dynamic> = [];
	var entries:Array<LeaderboardRow> = [];

	var songs:Array<Dynamic> = [];
	var diffs:Array<String> = [];

	var songIndex:Int = 0;
	var diffIndex:Int = 0;

	var currentPage:Int = 0;
	var playersPerPage:Int = 10;

	var currentRate:Float = 1.0; // speed multiplier directly

	var cache:Map<String, Array<Dynamic>> = new Map();

	var closed:Bool = false;
	var currentKey:String = "";

	var fontPath:String = "Ethnocentric-Regular.otf";

	var xPos:Float;
	var xName:Float;
	var xScore:Float;
	var xAcc:Float;
	var xMiss:Float;
	var xStars:Float;
	var xRank:Float;

	var arrowSong:FlxText;
	var arrowDiff:FlxText;

	var rateText:FlxText;
	var rateValue:FlxText;

	override function create()
	{
		super.create();

		uiCamera.bgColor.alpha = 0;
		FlxG.cameras.add(uiCamera, false);
		cameras = [uiCamera];

		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		bg.alpha = 0.85;
		add(bg);

	
		title = new FlxText(0, 5, FlxG.width, "LEADERBOARD");
		title.setFormat(fontPath, 48, 0xFF00FFD2, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(title);

		subtitle = new FlxText(0, 55, FlxG.width, "");
		subtitle.setFormat(fontPath, 24, 0xFFFFB800, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(subtitle);

		diffListText = new FlxText(0, 95, FlxG.width, "");
		diffListText.setFormat(fontPath, 16, FlxColor.WHITE, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(diffListText);

		var panelW = FlxG.width - 60;
		var panelH = 370;
		var panelX = 30;
		var panelY = 200;

		leftPanel = makeBox(panelX, panelY, panelW, panelH);
		var personalW = Std.int(panelW * 0.7);
		var personalX = panelX + (panelW - personalW) / 2;
		personalPanel = makeBox(personalX, panelY + panelH + 10, personalW, 40);

		userHighlight = new FlxSprite().makeGraphic(Std.int(panelW - 10), 30, 0xFF00FFD2);
		userHighlight.alpha = 0.15;
		userHighlight.visible = false;
		add(userHighlight);

		personalText = new FlxText(personalX + 10, personalPanel.y + 10, personalW - 20, "");
		personalText.setFormat(fontPath, 14, FlxColor.WHITE, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(personalText);

		status = new FlxText(0, FlxG.height - 40, FlxG.width, "");
		status.setFormat(fontPath, 14, FlxColor.GRAY, "center");
		add(status);

		pageText = new FlxText(0, FlxG.height - 20, FlxG.width, "");
		pageText.setFormat(fontPath, 16, 0xFFFFB800, "center");
		add(pageText);

		centerText = new FlxText(0, FlxG.height / 2 - 24, FlxG.width, "");
		centerText.setFormat(fontPath, 48, FlxColor.WHITE, "center", flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		centerText.borderSize = 3;
		add(centerText);

		var controlHints = new FlxText(0, 655, FlxG.width, "UP/DOWN: CHANGE SONG  •  LEFT/RIGHT: CHANGE DIFFICULTY  •  A/D: CHANGE PAGE  •  SHIFT+LEFT/RIGHT: CHANGE RATE  •  ESC: CLOSE");
		controlHints.setFormat(fontPath, 12, 0xFF888899, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(controlHints);

		var rateX = panelX + panelW / 2 - 60;
		rateText = new FlxText(rateX -150 , leftPanel.y - 65, 400, "SONG SPEED");
		rateText.setFormat(fontPath, 28, 0xFFC467FF, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(rateText);

		rateValue = new FlxText(rateX, leftPanel.y - 25, 120, "< " + formatRate(currentRate) + " >");
		rateValue.setFormat(fontPath, 22, 0xFFFFB800, "center",
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(rateValue);

		if (FreeplayState.songs != null)
			songs = FreeplayState.songs;

		songIndex = FreeplayState.curSelected;

		var songObj = songs.length > 0 ? songs[songIndex] : null;
		diffs = (songObj != null && songObj.difficulties != null)
			? songObj.difficulties
			: ["easy", "normal", "hard"];

		diffIndex = FreeplayState.curDifficulty;

		var tableX = panelX + 15;
		xPos = tableX;
		xName = tableX + 130;
		xScore = tableX + 590;
		xAcc = tableX + 730;
		xMiss = tableX + 830;
		xStars = tableX + 930;
		xRank = tableX + 990;

		createHeader();
		refreshData();
	}

	function createHeader()
	{
		makeHeader("#", xPos, 60, "center");
		makeHeader("PLAYER", xName, 250, "left");
		makeHeader("SCORE", xScore, 130, "center");
		makeHeader("ACC", xAcc, 90, "center");
		makeHeader("MISS", xMiss, 90, "center");
		makeHeader("STARS", xStars, 90, "center");
		makeHeader("RANK", xRank, 200, "center");
	}

	function makeHeader(text:String, x:Float, width:Float, align:String = "center")
	{
		var t = new FlxText(x, leftPanel.y + 15, width, text);
		t.setFormat(fontPath, 18, 0xFFC467FF, align,
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(t);
		return t;
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		if (isLoading) {
			loadingTimer += elapsed;
			var dots = "";
			var dotCount = Math.floor(loadingTimer * 4) % 4;
			for (i in 0...dotCount) dots += ".";
			centerText.text = "LOADING" + dots;
			centerText.alpha = 0.5 + Math.sin(loadingTimer * Math.PI * 2) * 0.5;
		} else {
			centerText.alpha = 1;
		}

		if (FlxG.keys.justPressed.ESCAPE)
			close();

		if (songs.length == 0)
			return;

		if (FlxG.keys.justPressed.UP)
		{
			songIndex = FlxMath.wrap(songIndex - 1, 0, songs.length - 1);
			currentPage = 0;
			refreshData();
		}

		if (FlxG.keys.justPressed.DOWN)
		{
			songIndex = FlxMath.wrap(songIndex + 1, 0, songs.length - 1);
			currentPage = 0;
			refreshData();
		}

		if (FlxG.keys.justPressed.LEFT)
		{
			if (FlxG.keys.pressed.SHIFT) {
				currentRate = Math.max(0.25, FlxMath.roundDecimal(currentRate - 0.25, 2));
				rateValue.text = "< " + formatRate(currentRate) + " >";
				currentPage = 0;
				refreshData();
			} else {
				diffIndex--;
				currentPage = 0;
				refreshData();
			}
		}

		if (FlxG.keys.justPressed.RIGHT)
		{
			if (FlxG.keys.pressed.SHIFT) {
				currentRate = Math.min(10.0, FlxMath.roundDecimal(currentRate + 0.25, 2));
				rateValue.text = "< " + formatRate(currentRate) + " >";
				currentPage = 0;
				refreshData();
			} else {
				diffIndex++;
				currentPage = 0;
				refreshData();
			}
		}

		var pageChanged = false;
		if (FlxG.keys.justPressed.A) {
			currentPage--;
			pageChanged = true;
		}

		if (FlxG.keys.justPressed.D) {
			currentPage++;
			pageChanged = true;
		}

		if (pageChanged) {
			render();
		}

		for (row in entries) {
			if (row.modsText != null && row.modsText.visible && row.mods.length > 1) {
				row.modTimer += elapsed;
				if (row.modTimer >= 2.0) { // Cycle every 2 seconds
					row.modTimer = 0;
					row.modIndex = (row.modIndex + 1) % row.mods.length;
					
					FlxTween.tween(row.modsText, {alpha: 0}, 0.25, {
						onComplete: function(twn:FlxTween) {
							if (closed) return;
							row.modsText.text = "(" + row.mods[row.modIndex] + ")";
							row.modsText.x = row.name.x + 300;
							FlxTween.tween(row.modsText, {alpha: 1}, 0.25);
						}
					});
				}
			}
		}
	}

	function makeBox(x:Float, y:Float, w:Int, h:Int):FlxSprite
	{
		var outerBorder = new FlxSprite(x - 3, y - 3).makeGraphic(w + 6, h + 6, 0xFF00FFD2);
		var innerBorder = new FlxSprite(x - 1, y - 1).makeGraphic(w + 2, h + 2, 0xFF120024);
		var box = new FlxSprite(x, y).makeGraphic(w, h, 0xFF0A0A10);

		outerBorder.alpha = 0.3;
		innerBorder.alpha = 0.8;
		box.alpha = 0.9;

		add(outerBorder);
		add(innerBorder);
		add(box);

		return box;
	}

	function getSong():String
	{
		if (songs.length == 0) return "";
		return songs[songIndex] != null ? songs[songIndex].name : "";
	}

	function getDiff():String
	{
		if (diffs.length == 0) return "normal";
		diffIndex = FlxMath.wrap(diffIndex, 0, diffs.length - 1);
		return diffs[diffIndex];
	}

	function formatRate(rate:Float):String
	{
		return Std.string(rate);
	}

	public function refreshData():Void
	{
		var songObj = songs.length > 0 ? songs[songIndex] : null;

		diffs = (songObj != null && songObj.difficulties != null)
			? songObj.difficulties
			: ["easy", "normal", "hard"];

		var currentDiff = getDiff();

		FreeplayState.curSelected = songIndex;
		FreeplayState.curDifficulty = diffIndex;

		subtitle.text = getSong().toUpperCase();

		var diffListStr = "";
		for (i in 0...diffs.length)
		{
			var d = diffs[i].toUpperCase();
			if (i == diffIndex)
				diffListStr += "< [ " + d + " ] >";
			else
				diffListStr += d;
			
			if (i < diffs.length - 1)
				diffListStr += "   ";
		}
		diffListText.text = diffListStr;

		loadScores(getSong(), currentDiff);
	}

	function loadScores(song:String, diff:String):Void
	{
		var key = song + "|" + diff + "|" + currentRate;

		currentKey = key;

		if (cache.exists(key))
		{
			data = cache.get(key);
			if (data == null) data = [];
			sortData();
			renderPersonal();
			render();
			isLoading = false;
			if (data.length == 0) centerText.text = "NO SCORES FOUND";
			else centerText.text = "";
			return;
		}

		var sbId = GameJoltUtil.scoreboards.get(song.toLowerCase() + "|" + diff.toLowerCase());
		if (sbId == null || sbId == 0)
		{
			status.text = "No scoreboard for this combination";
			isLoading = false;
			centerText.text = "NO SCORES FOUND";
			data = [];
			cache.set(key, []);
			renderPersonal();
			render();
			return;
		}

		status.text = "Loading...";
		isLoading = true;
		loadingTimer = 0;
		centerText.text = "LOADING...";
		data = [];
		render();

		GameJoltUtil.fetchScoresWithIds(100, sbId, function(scores:Array<Dynamic>)
		{
			var maxScore = 0;
			try
			{
				var chartSong = SongLoader.loadFromJson(diff, song);
				maxScore = ScoreValidator.getMaxScore(chartSong);
			}
			catch (e:Dynamic)
			{
				trace("Error calculating max score: " + e);
			}

			EntryPoint.runInMainThread(() ->
			{
				if (closed || currentKey != key) return;

				if (scores == null) scores = [];

				var filtered:Array<Dynamic> = [];
				var seenUsers:Map<String, Bool> = new Map();
				for (s in scores)
				{
					try
					{
						var extraStr = (s.extra_data != null) ? s.extra_data : s.extraData;
						if (extraStr == null) extraStr = "";
						
						var extra = haxe.Json.parse(StringTools.replace(extraStr, "_", " "));
						
						var sRate = Std.parseFloat(extra.rate);
						var sUser = (s.user != null && s.user != "") ? s.user : (s.guest != null ? s.guest : "Unknown");
						var sSortF:Float = Std.parseFloat(Std.string(s.sort));
						if (Math.isNaN(sSortF) || sSortF < 0) continue;
						var sId:String = Std.string(s.id);

						if (sRate == currentRate)
						{
							if (maxScore > 0 && sSortF > maxScore)
							{
								if (sId != "null" && sId != "" && GameJoltUtil.loggedIn)
								{
									GameJoltUtil.removeScoreById(sId, sbId, function() {}, function(e) {});
								}
								continue;
							}

							if (sSortF > 2147483647) continue;

							var sSort:Int = Std.int(sSortF);

							var finalUsername:String = sUser;
							
							if (!seenUsers.exists(finalUsername))
							{
								seenUsers.set(finalUsername, true);
								
								var modsArray:Array<String> = [];
								if (extra.modifiers != null) {
									var parsedMods:Array<String> = cast extra.modifiers;
									if (parsedMods.length > 0) {
										modsArray = parsedMods;
									}
								}

								filtered.push({
									username: finalUsername,
									realUser: s.user,
									score: sSort,
									accuracy: extra.accuracy,
									misses: extra.misses,
									rank: extra.rank,
									stars: extra.stars,
									mods: modsArray
								});
							}
						}
					} catch (e) {
					}
				}

				cache.set(key, filtered);
				data = filtered;
				sortData();
				renderPersonal();
				render();
				status.text = "";
				
				isLoading = false;
				if (data.length == 0) centerText.text = "NO SCORES FOUND";
				else centerText.text = "";
			});
		},
		function(err:String)
		{
			trace("Leaderboard load failed: " + err);
			EntryPoint.runInMainThread(() ->
			{
				if (closed || currentKey != key) return;

				status.text = err;
				isLoading = false;
				if (err == "Not logged in")
					centerText.text = "NOT LOGGED IN";
				else
					centerText.text = "CONNECTION ERROR";
				data = [];
				renderPersonal();
				render();
			});
		});
	}
	function sortData():Void
	{
		data.sort(function(a, b) {
			var scoreA = Std.parseFloat(Std.string(a.score));
			var scoreB = Std.parseFloat(Std.string(b.score));
			if (Math.isNaN(scoreA)) scoreA = 0;
			if (Math.isNaN(scoreB)) scoreB = 0;
			return Std.int(scoreB - scoreA);
		});
	}

	function render():Void
	{
		if (closed || data == null) return;

		// Hide all entries before rendering to avoid page switch overlaps!
		for (row in entries)
		{
			row.pos.visible = false;
			row.name.visible = false;
			row.score.visible = false;
			row.acc.visible = false;
			row.miss.visible = false;
			row.stars.visible = false;
			row.rank.visible = false;
			if (row.dev != null) row.dev.visible = false;
			if (row.modsText != null) {
				row.modsText.visible = false;
				FlxTween.cancelTweensOf(row.modsText);
			}
		}

		userHighlight.visible = false;

		var totalPages = Math.ceil(data.length / playersPerPage);
		if (totalPages < 1) totalPages = 1;

		currentPage = FlxMath.wrap(currentPage, 0, totalPages - 1);

		pageText.text = "PAGE " + (currentPage + 1) + " / " + totalPages;

		var start = currentPage * playersPerPage;
		var end = Std.int(Math.min(start + playersPerPage, data.length));

		var startY = leftPanel.y + 50;
		var rowH = 32;
		var local = 0;

		for (i in start...end)
		{
			var p = data[i];
			var y = startY + local * rowH;

			var row:LeaderboardRow;

			if (i < entries.length)
				row = entries[i];
			else
			{
				row = new LeaderboardRow();

				row.pos = makeText(xPos, y, 50, "center");
				row.dev = makeText(xPos + 60, y, 65, "center");
				row.dev.setFormat(fontPath, 14, FlxColor.WHITE, "center", flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
				row.name = makeText(xName, y, 420, "left");
				row.score = makeText(xScore, y, 130, "center");
				row.acc = makeText(xAcc, y, 90, "center");
				row.miss = makeText(xMiss, y, 90, "center");
				row.stars = makeText(xStars, y, 90, "center");
				row.rank = makeText(xRank, y, 200, "center");
				
				row.modsText = makeText(xName, y, 200, "left");
				row.modsText.setFormat(fontPath, 14, 0xFFFFB800, "left", flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);

				entries.push(row);
			}

			row.pos.text = "" + (i + 1);

			var devEntry = DevList.getByName(p.realUser);
			if (devEntry != null) {
				row.name.text = p.username;
				row.name.color = devEntry.color;
				row.dev.text = "DEV";
				row.dev.color = devEntry.color;
			} else {
				row.name.text = p.username;
				row.dev.text = "";
			}
			row.score.text = "" + p.score;
			row.acc.text = p.accuracy + "%";
			row.miss.text = "" + p.misses;
			row.stars.text = "" + p.stars;
			row.rank.text = p.rank != null ? p.rank : "N/A";

			var isUser = (Options.currentUser == p.realUser);

			if (isUser)
			{
				userHighlight.x = leftPanel.x + 5;
				userHighlight.y = y - 1;
				userHighlight.visible = true;
			}

			for (t in [row.pos,row.name,row.score,row.acc,row.miss,row.stars,row.rank])
			{
				t.y = y;
				t.visible = true;
				if (t != row.name || devEntry == null)
					t.color = isUser ? 0xFF00FF88 : FlxColor.WHITE;
			}
			
			row.dev.y = y;
			row.dev.visible = (row.dev.text != "");
			
			row.mods = p.mods != null ? p.mods : [];
			row.modIndex = 0;
			row.modTimer = 0;
			if (row.mods.length > 0) {
				row.modsText.text = "(" + row.mods[0] + ")";
				row.modsText.alpha = 1;
				row.modsText.visible = true;
				row.modsText.y = y + 2; // slightly offset vertically for visual balance
				row.modsText.x = row.name.x + 300;
			}

			local++;
		}
	}

	function makeText(x:Float, y:Float, width:Float, align:String = "center"):FlxText
	{
		var t = new FlxText(x, y, width, "");
		t.setFormat(fontPath, 16, FlxColor.WHITE, align,
			flixel.text.FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		add(t);
		return t;
	}

	function renderPersonal():Void
	{
		if (closed) return;

		var user = Options.currentUser;

		if (user == null || user == "")
		{
			personalText.text = "[ GUEST MODE ] - LOG IN TO TRACK RANKINGS";
			personalText.color = 0xFFFFAAAA;
			return;
		}

		personalText.color = FlxColor.WHITE;

		if (data == null || data.length == 0)
		{
			personalText.text = "NO SCORE SUBMITTED - PLAY THIS SONG TO SUBMIT!";
			return;
		}

		for (p in data)
		{
			if (p.username == user)
			{
				personalText.text = user.toUpperCase()
					+ " | SCORE: " + p.score
					+ " | ACC: " + p.accuracy + "%"
					+ " | MISS: " + p.misses
					+ " | STARS: " + p.stars
					+ " | RANK: " + (p.rank != null ? p.rank : "N/A");
				return;
			}
		}

		personalText.text = "NO SCORE ON LEADERBOARD - PLAY THIS SONG TO SUBMIT!";
	}

	override function destroy()
	{
		closed = true;

		if (uiCamera != null) {
			FlxG.cameras.remove(uiCamera, true);
		}
		
		for (row in entries) {
			if (row.modsText != null) {
				FlxTween.cancelTweensOf(row.modsText);
			}
		}

		super.destroy();
	}
}