package states;

import toolbox.ChartingState;
import sys.io.File;
import sys.FileSystem;
import haxe.Json;
#if (target.threaded)
import sys.thread.Thread;
#end

import game.Conductor;
import utilities.Options;
import flixel.util.FlxTimer;
import substates.ResetScoreSubstate;
import flixel.sound.FlxSound;
import flixel.tweens.FlxTween;
import game.SongLoader;
import game.Highscore;
import game.FreeplaySong;
import ui.HealthIcon;
import ui.Alphabet;
import ui.SongItem;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import lime.utils.Assets;

using StringTools;
using utilities.BackgroundUtil;

class FreeplayState extends MusicBeatState {
	public static var songs:Array<FreeplaySong> = [];

	public var selector:FlxText;

	public static var curSelected:Int = 0;
	public static var curDifficulty:Int = 1;
	public static var curSpeed:Float = 1;

	public var scoreText:FlxText;
	public var speedText:FlxText;
	public var lerpScore:Int = 0;
	public var intendedScore:Int = 0;
	
	public var visibleCount:Int = 3;
	public var songItems:Array<SongItem> = [];
	public var curPlaying:Bool = false;

	public static var songsReady:Bool = false;
	var songBG:FlxSprite;

	public var selectedColor:Int = 0xFF7F1833;
	public var scoreBG:FlxSprite;

	public var curRank:String = "N/A";

	public var curDiffString:String = "normal";
	public var curDiffArray:Array<String> = ["easy", "normal", "hard"];

	public var vocals:FlxSound = new FlxSound();

	public var canEnterSong:Bool = true;

	#if (target.threaded)
	public var loading_songs:Thread;
	public var stop_loading_songs:Bool = false;
	#end

	public var lastSelectedSong:Int = -1;

	var lastPlayButtonHover:Bool = false;
	var difficultyBox:FlxSprite;
	var diffBGs:Array<FlxSprite> = [];
	var diffTexts:Array<FlxText> = [];
	var playButton:FlxSprite;


	/**
		Current instance of `FreeplayState`.
	**/
	public static var instance:FreeplayState = null;
	function createDifficultyBox():Void {
	if (difficultyBox != null) {
		remove(difficultyBox);
		difficultyBox.destroy();
	}

	difficultyBox = new FlxSprite(
		FlxG.width - 500,
		FlxG.height - 350,
		Paths.gpuBitmap("mainmenu/freeplay/DifficultyBox")
	);
	difficultyBox.scale.set(0.87, 0.87);
	add(difficultyBox);
}

function createPlayButton():Void {
	if (playButton != null) return;

	playButton = new FlxSprite(
		difficultyBox.x + 200,
		difficultyBox.y + difficultyBox.height,
		Paths.gpuBitmap("mainmenu/freeplay/PlayButton Unselected")
	);
	add(playButton);
}

	override function create() {
		 FlxG.mouse.visible = true;
		instance = this;

		MusicBeatState.windowNameSuffix = " Freeplay";
	

		var black:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);

		#if MODDING_ALLOWED
		CoolUtil.convertFromFreeplaySongList();
		#end

		#if NO_PRELOAD_ALL
		if (!songsReady) {
			Assets.loadLibrary("songs").onComplete(function(_) {
				FlxTween.tween(black, {alpha: 0}, 0.5, {
					ease: FlxEase.quadOut,
					onComplete: function(twn:FlxTween) {
						remove(black);
						black.kill();
						black.destroy();
					}
				});

				songsReady = true;
			});
		}
		#else
		songsReady = true;
		#end

		if (FlxG.sound.music == null || !FlxG.sound.music.playing)
			TitleState.playTitleMusic();

		var path:String = #if MODDING_ALLOWED 'mods/${Options.getData("curMod")}/data/freeplay.json'; #else 'assets/data/freeplay.json'; #end
		if (FileSystem.exists(path)) {
			songs = cast Json.parse(File.getContent(path)).songs;
		}

		if (curSelected > songs.length)
			curSelected = 0;

		

		songBG = new FlxSprite(0, 0);
add(songBG);

		 var que:FlxSprite = new FlxSprite(0, 0, Paths.gpuBitmap("mainmenu/freeplay/cosonosexd"));
       
        add(que);

		scoreText = new FlxText(FlxG.width, 60, 0, "", 24);
		scoreBG = new FlxSprite(scoreText.x - 20, 50);
		scoreBG.loadGraphic(Paths.gpuBitmap("mainmenu/freeplay/Score")); 
		scoreText.setFormat(Paths.font("Contb___.ttf"), 24, FlxColor.WHITE, RIGHT);
		speedText = new FlxText(FlxG.width - 50, scoreBG.y + 50, 0, "", 18);
		speedText.font = scoreText.font;
		speedText.alignment = RIGHT;

	    createVisibleSongs();
		// layering
		add(scoreBG);
		add(scoreText);
		add(speedText);

		selector = new FlxText();

		selector.size = 40;
		selector.text = "<";

		if (!songsReady) {
			add(black);
		} else {
			remove(black);
			black.kill();
			black.destroy();

			songsReady = false;

			new FlxTimer().start(1, function(_) songsReady = true);
		}

		
		var textBG:FlxSprite = new FlxSprite(0, FlxG.height - 26).makeGraphic(FlxG.width, 26, FlxColor.BLACK);
		textBG.alpha = 0.6;
		add(textBG);

		#if PRELOAD_ALL
		var leText:String = "Press RESET to reset song score and rank ~ Press SPACE to play Song Audio ~ Shift + LEFT and RIGHT to change song speed";
		#else
		var leText:String = "Press RESET to reset song score ~ Shift + LEFT and RIGHT to change song speed";
		#end

		infoText = new FlxText(textBG.x - 1, textBG.y + 4, FlxG.width, leText, 18);
		infoText.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, CENTER);
		infoText.scrollFactor.set();
		infoText.screenCenter(X);
		add(infoText);

		createDifficultyBox();
		createPlayButton();
		super.create();
		call("createPost");
	}

	public var mix:String = null;

	public var infoText:FlxText;

	/*public function addSong(songName:String, weekNum:Int, songCharacter:String) {
			call("addSong", [songName, weekNum, songCharacter]);
			songs.push(new FreeplaySong(songName, weekNum, songCharacter));
			call("addSongPost", [songName, weekNum, songCharacter]);
		}*/
function updateFreeplayBG(song:FreeplaySong):Void {
	var basePath = "freeplay/bgs/";
	var bgPath:String = null;

	var bgData:Dynamic = null;

	if (song.bg != null) {
		bgData = song.bg;
	} else if (song.metadata != null && Reflect.hasField(song.metadata, "bg")) {
		bgData = Reflect.field(song.metadata, "bg");
	} 
	

	if (Std.isOfType(bgData, String)) {
		bgPath = basePath + bgData;
	} else if (bgData != null) {
		var diff = curDiffString.toLowerCase();
		var diffBG = Reflect.field(bgData, diff);

		if (diffBG != null) {
			bgPath = basePath + diffBG;
		}
	}

	if (bgPath != null && Assets.exists(Paths.image(bgPath))) {
		songBG.loadGraphic(Paths.gpuBitmap(bgPath));
	} else {
		songBG.makeBackground(0xFFE1E1E1);
	}
}


var firstVisibleIndex:Int = 0;
var lastLayoutSelected:Int = -1;
function createVisibleSongs():Void {
	songItems = [];
	for (i in 0...visibleCount) {
		var item = new SongItem();
		add(item);
		songItems.push(item);
	}

	updateSongPositions();
}

function createDifficultyUI():Void {
    for (bg in diffBGs) remove(bg);
    for (txt in diffTexts) remove(txt);

    diffBGs = [];
    diffTexts = [];

    var baseX = difficultyBox.x + 50;
    var baseY = difficultyBox.y + difficultyBox.height - 120;
    var spacing = 100;

    for (i in 0...curDiffArray.length) {
        var bg = new FlxSprite(baseX + i * spacing, baseY, Paths.gpuBitmap("mainmenu/freeplay/Unselected Difficulty"));
        bg.scale.set(0.9, 0.9);
        add(bg);
        diffBGs.push(bg);

        var txt = new FlxText(bg.x, bg.y, bg.width, curDiffArray[i].toUpperCase());
        txt.setFormat(Paths.font("Contb___.ttf"), 22, FlxColor.WHITE, CENTER);
        txt.y = bg.y + bg.height / 2 - txt.height / 2;
        txt.scale.set(0.9, 0.9);
        add(txt);
        diffTexts.push(txt);
    }

    updateDifficultyUI();
}

function updateDifficultyUI():Void {
    for (i in 0...diffBGs.length) {
        var selected = (i == curDifficulty);
        diffBGs[i].loadGraphic(Paths.gpuBitmap(selected ? "mainmenu/freeplay/Selected Difficulty" : "mainmenu/freeplay/Unselected Difficulty"));
        diffTexts[i].alpha = selected ? 1 : 0.6;
    }
	 updateSongPositions();
}

function updateSongPositions():Void {
	if (songs.length == 0) return;

	var prevSelected:Int = lastLayoutSelected;
	var prevFirst:Int = firstVisibleIndex;
	lastLayoutSelected = curSelected;

	firstVisibleIndex = curSelected - Std.int(visibleCount / 2);
	if (firstVisibleIndex < 0) firstVisibleIndex = 0;
	if (firstVisibleIndex > songs.length - visibleCount)
		firstVisibleIndex = songs.length - visibleCount;
	if (firstVisibleIndex < 0) firstVisibleIndex = 0;

	var shift:Int = (prevSelected < 0) ? 0 : firstVisibleIndex - prevFirst;

	for (i in 0...visibleCount) {
		var songIndex = firstVisibleIndex + i;
		var item = songItems[i];

		if (songIndex >= songs.length) {
			item.setItemVisible(false);
			continue;
		}

		var song = songs[songIndex];
		var isSelected:Bool = (songIndex == curSelected);

		item.updateData(song, curDiffString);
		item.updateLayout(i, isSelected, shift);
	}
}



	override function update(elapsed:Float) {
		call("update", [elapsed]);
		#if sys
		if(FlxG.keys.justPressed.TAB){
			openSubState(new modding.SwitchModSubstate());
			persistentUpdate = false;
		}
		#end

		
			super.update(elapsed);
				if (playButton != null) {
			var hover = FlxG.mouse.overlaps(playButton);

			if (hover != lastPlayButtonHover) {
				lastPlayButtonHover = hover;
				playButton.loadGraphic(
					Paths.gpuBitmap(hover ? "mainmenu/freeplay/PlayButton" : "mainmenu/freeplay/PlayButton Unselected")
				);
			}

			if (hover && FlxG.mouse.justPressed) {
				playSong(songs[curSelected].name, curDiffString);
			}
		}

		if (FlxG.sound.music != null && FlxG.sound.music.playing)
			Conductor.songPosition = FlxG.sound.music.time;

		for (i in 0...songItems.length) {
			var icon:HealthIcon = songItems[i].icon;
			if (icon == null) continue;

			var visibleIndex = curSelected - firstVisibleIndex;
			var targetScale:Float = (i == visibleIndex) ? 1 : 0.7;

			icon.scale.x = FlxMath.lerp(icon.scale.x, targetScale, elapsed * 9);
			icon.scale.y = FlxMath.lerp(icon.scale.y, targetScale, elapsed * 9);
		}




		lerpScore = Math.floor(FlxMath.lerp(lerpScore, intendedScore, 0.4));

		if (Math.abs(lerpScore - intendedScore) <= 10)
			lerpScore = intendedScore;

		var funnyObject:FlxText = scoreText;

		if (speedText.width >= scoreText.width)
			funnyObject = speedText;

		scoreBG.x = funnyObject.x - 15;
		var targetWidth = funnyObject.width + 6;

		if (Std.int(scoreBG.width) != Std.int(targetWidth)) {
			scoreBG.scale.x = targetWidth / scoreBG.frameWidth + 0.2 ;
			scoreBG.updateHitbox();
		}


		scoreText.x = FlxG.width - scoreText.width;
		scoreText.text = "PERSONAL BEST:" + lerpScore;

		curSpeed = FlxMath.roundDecimal(curSpeed, 2);

		if (curSpeed < 0.25)
			curSpeed = 0.25;

		speedText.text = "Speed: " + curSpeed + " (R+SHIFT)";
		speedText.x = FlxG.width - speedText.width - 20;

		var leftP = controls.LEFT_P;
		var rightP = controls.RIGHT_P;
		var shift = FlxG.keys.pressed.SHIFT;

		var upP = controls.UP_P;
		var downP = controls.DOWN_P;

		if (songsReady) {
			if (songs.length > 1) {
				if (-1 * Math.floor(FlxG.mouse.wheel) != 0 && !shift)
					changeSelection(-1 * Math.floor(FlxG.mouse.wheel));
				else if (-1 * (Math.floor(FlxG.mouse.wheel) / 10) != 0 && shift)
					curSpeed += -1 * (Math.floor(FlxG.mouse.wheel) / 10);

				if (upP)
					changeSelection(-1);
				if (downP)
					changeSelection(1);
			}

			if (leftP && !shift)
				changeDiff(-1);
			else if (leftP && shift)
				curSpeed -= 0.05;

			if (rightP && !shift)
				changeDiff(1);
			else if (rightP && shift)
				curSpeed += 0.05;

			if (FlxG.keys.justPressed.R && shift)
				curSpeed = 1;

			if (controls.BACK) {
				

				if (vocals.active && vocals.playing)
					destroyFreeplayVocals(false);
				if (FlxG.sound.music.active && FlxG.sound.music.playing)
					FlxG.sound.music.pitch = 1;

				#if (target.threaded)
				stop_loading_songs = true;
				#end

				FlxG.switchState(() -> new MainMenuState());
			}

			var curSong:FreeplaySong = songs[curSelected];

			#if PRELOAD_ALL
			if (FlxG.keys.justPressed.SPACE) {
				destroyFreeplayVocals();

				// TODO: maybe change this idrc actually it seems ok now
				if (Assets.exists(SongLoader.getPath(curDiffString, curSong.name.toLowerCase(), mix))) {
					PlayState.SONG = SongLoader.loadFromJson(curDiffString, curSong.name.toLowerCase(), mix);
					Conductor.changeBPM(PlayState.SONG.bpm, curSpeed);
				}

				vocals = new FlxSound();

				var voicesDiff:String = (PlayState.SONG != null ? (PlayState.SONG.specialAudioName ?? curDiffString.toLowerCase()) : curDiffString.toLowerCase());
				var voicesPath:String = Paths.voices(curSong.name.toLowerCase(), voicesDiff, mix ?? '');

				if (Assets.exists(voicesPath))
					vocals.loadEmbedded(voicesPath);

				vocals.persist = false;
				vocals.looped = true;
				vocals.volume = 0.7;

				FlxG.sound.list.add(vocals);

				var inst = Paths.inst(curSong.name.toLowerCase(), curDiffString.toLowerCase(), mix);
				if (Assets.exists(inst)) {
					FlxG.sound.music = new FlxSound().loadEmbedded(inst);
					FlxG.sound.music.persist = true;
					FlxG.sound.music.looped = true;
					FlxG.sound.music.volume = 0.7;

					FlxG.sound.list.add(FlxG.sound.music);

					FlxG.sound.music.play();
					vocals.play();
				}
					lastSelectedSong = curSelected;

					var visibleIndex = curSelected - firstVisibleIndex;
					if (visibleIndex >= 0 && visibleIndex < songItems.length) {
						scaleIcon = songItems[visibleIndex].icon;
					}

			}
			#end

			if (FlxG.sound.music.active && FlxG.sound.music.playing && !FlxG.keys.justPressed.ENTER)
				FlxG.sound.music.pitch = curSpeed;
			
			if (
				vocals != null
				&& vocals.active
				&& vocals.playing
				&& (!FlxG.keys.justPressed.ENTER)
			) {
				vocals.pitch = curSpeed;
			}


			if (controls.RESET && !shift) {
				openSubState(new ResetScoreSubstate(curSong.name, curDiffString));
				changeSelection();
			}

			if (FlxG.keys.justPressed.ENTER) {
				if (playButton != null) {
					playButton.loadGraphic(
						Paths.gpuBitmap("mainmenu/freeplay/PlayButton")
					);
				}

				playSong(curSong.name, curDiffString);
			}

		}
		call("updatePost", [elapsed]);
	}

	// TODO: Make less nested

	/**
		 * Plays a specific song
		 * @param songName
		 * @param diff
		 */
	public function playSong(songName:String, diff:String) {
		if (!canEnterSong) {
			return;
		}
		if (!CoolUtil.songExists(songName, diff, mix)) {
			if (!Options.getData("autoOpenCharter")) {
				CoolUtil.coolError(songName.toLowerCase() + " doesn't seem to exist!\nTry fixing it's name in freeplay.json",
					"Leather Engine's No Crash, We Help Fix Stuff Tool");
			} else {
				if (Options.getData("developer")) {
					#if MODDING_ALLOWED
					var modPath:String = 'mods/${Options.getData('curMod')}';
					if (!FileSystem.exists('$modPath/data')) {
						FileSystem.createDirectory('$modPath/data');
					}
					if (!FileSystem.exists('$modPath/data/song data')) {
						FileSystem.createDirectory('$modPath/data/song data');
					}
					if (!FileSystem.exists('$modPath/data/song data/${songName.toLowerCase()}')) {
						FileSystem.createDirectory('$modPath/data/song data/${songName.toLowerCase()}');
					}
					File.saveContent('$modPath/data/song data/${songName.toLowerCase()}/${songName.toLowerCase()}-${diff.toLowerCase()}.json', Json.stringify({
						song: {
							validScore: true,
							keyCount: 4,
							playerKeyCount: 4,
							chartOffset: 0.0,
							timescale: [4, 4],
							needsVoices: true,
							song: songName,
							bpm: 100,
							player1: 'bf',
							player2: 'dad',
							gf: 'gf',
							stage: 'stage',
							speed: 1,
							ui_Skin: 'default',
							notes: [
								{
									sectionNotes: [],
									lengthInSteps: 16,
									mustHitSection: true,
									bpm: 0.0,
									changeBPM: false,
									altAnim: false,
									timeScale: [0, 0],
									changeTimeScale: false
								}
							],
							specialAudioName: null,
							player3: null,
							modchartingTools: false,
							modchartPath: null,
							mania: null,
							gfVersion: null,
							events: [],
							endCutscene: '',
							cutscene: '',
							moveCamera: false,
							chartType: LEGACY
						}
					}, '\t'));
					PlayState.SONG = SongLoader.loadFromJson(diff, songName.toLowerCase(), mix);
					PlayState.instance = new PlayState();
					PlayState.isStoryMode = false;
					PlayState.songMultiplier = curSpeed;
					PlayState.storyDifficultyStr = diff.toUpperCase();

					PlayState.storyWeek = songs[curSelected].week;

					#if (target.threaded)
					stop_loading_songs = true;
					#end


					PlayState.loadChartEvents = true;
					destroyFreeplayVocals();
					FlxG.switchState(() -> new ChartingState());
					#end
				}
			}
			return;
		}
		PlayState.SONG = SongLoader.loadFromJson(diff, songName.toLowerCase(), mix);
		if (!Assets.exists(Paths.inst(PlayState.SONG.song, diff.toLowerCase(), mix))) {
			if (Assets.exists(Paths.inst(songName.toLowerCase(), diff.toLowerCase(), mix)))
				CoolUtil.coolError(PlayState.SONG.song.toLowerCase() + " (JSON) does not match " + songName + " (FREEPLAY)\nTry making them the same.",
					"Leather Engine's No Crash, We Help Fix Stuff Tool");
			else
				CoolUtil.coolError("Your song seems to not have an Inst.ogg, check the folder name in 'songs'!",
					"Leather Engine's No Crash, We Help Fix Stuff Tool");
			return;
		}
		PlayState.isStoryMode = false;
		PlayState.songMultiplier = curSpeed;
		PlayState.storyDifficultyStr = diff.toUpperCase();

		PlayState.storyWeek = songs[curSelected].week;

		#if (target.threaded)
		stop_loading_songs = true;
		#end

	

		PlayState.loadChartEvents = true;
		PlayState.chartingMode = false;
		destroyFreeplayVocals();
	    LoadingState.loadAndSwitchState(() -> new PlayState());
	}

	override function closeSubState() {
		changeSelection();
		FlxG.mouse.visible = false;
		super.closeSubState();
	}

	function changeDiff(change:Int = 0) {
		call("changeDiff", [change]);
		curDifficulty = FlxMath.wrap(curDifficulty + change, 0, curDiffArray.length - 1);
		curDiffString = curDiffArray[curDifficulty].toUpperCase();
		updateFreeplayBG(songs[curSelected]);

		if (songs.length != 0) {
			var curSong:FreeplaySong = songs[curSelected];
			intendedScore = Highscore.getScore(curSong.name, curDiffString);
			curRank = Highscore.getSongRank(curSong.name, curDiffString);
		}

		updateDifficultyUI();

		call("changeDiffPost", [change]);
	}
function changeSelection(change:Int = 0) {
	call("changeSelection", [change]);

	if (songs.length <= 0) return;

	curSelected = FlxMath.wrap(curSelected + change, 0, songs.length - 1);


	var curSong:FreeplaySong = songs[curSelected];

	updateFreeplayBG(curSong);
	updateSongPositions();

	FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);

	scoreBG.visible = scoreText.visible = speedText.visible =
		(curSong?.menuConfig?.showStats) ?? true;

	if (Options.getData("freeplayMusic") && curSelected >= 0) {
		var inst = Paths.inst(curSong.name, curDiffString.toLowerCase());
		if (Assets.exists(inst)) {
			FlxG.sound.playMusic(inst, 0.7);

			if (vocals != null && vocals.active && vocals.playing)
				destroyFreeplayVocals(false);
		} else {
			if (vocals != null && vocals.active && vocals.playing)
				destroyFreeplayVocals(false);
		}
	}

	intendedScore = Highscore.getScore(curSong.name, curDiffString);
	curRank = Highscore.getSongRank(curSong.name, curDiffString);

	curDiffArray = curSong.difficulties;
	changeDiff();
	createDifficultyUI();

		if (songItems.length > 0) {
		for (item in songItems) {
			if (item.icon != null) {
				item.icon.alpha = 0.6;
				if (item.icon.animation.curAnim != null)
					item.icon.animation.play("neutral");
			}
		}

		var visibleIndex = curSelected - firstVisibleIndex;
		if (visibleIndex >= 0 && visibleIndex < songItems.length) {
			var selectedIcon = songItems[visibleIndex].icon;
			if (selectedIcon != null) {
				selectedIcon.alpha = 1;
				selectedIcon.animation.play("neutral");
				scaleIcon = selectedIcon;
			}
		}
	}

	lastSelectedSong = curSelected;




	canEnterSong = (curSong?.menuConfig?.canBeEntered) ?? true;
	call("changeSelectionPost", [change]);
}

	public function destroyFreeplayVocals(?destroyInst:Bool = true) {
		call("destroyFreeplayVocals", [destroyInst]);
		if (vocals != null) {
			vocals.stop();
			vocals.destroy();
		}

		vocals = null;

		if (!destroyInst)
			return;

		if (FlxG.sound.music != null) {
			FlxG.sound.music.stop();
			FlxG.sound.music.destroy();
		}

		FlxG.sound.music = null;
		call("destroyFreeplayVocalsPost", [destroyInst]);
	}

	var scaleIcon:HealthIcon;
	override function beatHit() {
		super.beatHit();

		if (scaleIcon != null && lastSelectedSong == curSelected) {
			scaleIcon.scale.add(
				0.2 * scaleIcon.startSize,
				0.2 * scaleIcon.startSize
			);
		}

		for (item in songItems)
			item.beatHit();
	}

}
