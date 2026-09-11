package toolbox;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxSubState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.sound.FlxSound;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.tweens.FlxTween;
import flixel.input.keyboard.FlxKey;
import flixel.math.FlxMath;
import openfl.utils.Assets;
import openfl.display.BitmapData;
import game.SongLoader.SongData;
import game.Conductor;
import Paths;
import game.SoundGroup;
import game.StrumNote;
import game.Note;
import utilities.Options;
import utilities.Ratings;
import utilities.NoteVariables;

using StringTools;

class PlaytestSubState extends FlxSubState {
	var _song:SongData;
	var _startTime:Float;
	var _events:Array<Array<Dynamic>>;

	var overlayBG:FlxSprite;
	var bannerTxt:FlxText;
	var timeTxt:FlxText;
	var infoTxt:FlxText;
	var judgementsTxt:FlxText;

	var subMusic:FlxSound;
	var subVocals:SoundGroup;

	var playerStrums:FlxTypedGroup<StrumNote>;
	var opponentStrums:FlxTypedGroup<StrumNote>;
	var strumLineGroups:Array<FlxTypedGroup<StrumNote>> = [];
	var playerStrumlineID:Int = 1;

	var notesGroup:FlxTypedGroup<Note>;
	var unspawnNotes:Array<Note> = [];
	var playbackRate:Float = 1.0;

	// Interactive Options & Gameplay Settings
	public var isBotplay:Bool = false;
	public var playAsOpponent:Bool = false;
	public var inputMode:String = "psych";
	public var ghostTapping:Bool = true;
	public var displayMs:Bool = true;
	public var ratingsAndCombo:Bool = true;
	public var showJudgements:Bool = true;

	// Keybinds
	var cachedPlayerKeys:Array<Array<FlxKey>> = [];

	// Popups & Visual Groups
	var ratingsGroup:FlxTypedGroup<FlxSprite>;
	var comboGroup:FlxTypedGroup<FlxSprite>;
	var msGroup:FlxTypedGroup<FlxText>;
	var uiMap:Map<String, BitmapData> = new Map<String, BitmapData>();

	// Judgements & Stats
	public var songScore:Int = 0;
	public var combo:Int = 0;
	public var marvelousCount:Int = 0;
	public var sickCount:Int = 0;
	public var goodCount:Int = 0;
	public var badCount:Int = 0;
	public var shitCount:Int = 0;
	public var missesCount:Int = 0;
	public var hitNotes:Float = 0;
	public var totalNotes:Int = 0;
	public var accuracy:Float = 0.0;

	var missSounds:Array<String> = ["missnote1", "missnote2", "missnote3"];

	public function new(song:SongData, events:Array<Array<Dynamic>>, startTime:Float = 0, playAsOpponent:Bool = false) {
		super();
		this._song = song;
		this._events = events;
		this._startTime = startTime;
		this.playAsOpponent = playAsOpponent;
	}

	override public function create():Void {
		super.create();

		if (Options.getData("inputSystem") != null) inputMode = Options.getData("inputSystem");
		if (Options.getData("ghostTapping") != null) ghostTapping = Options.getData("ghostTapping");
		if (Options.getData("displayMs") != null) displayMs = Options.getData("displayMs");
		if (Options.getData("ratingsAndCombo") != null) ratingsAndCombo = Options.getData("ratingsAndCombo");

		overlayBG = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xD9000000);
		overlayBG.scrollFactor.set(0, 0);
		add(overlayBG);

		notesGroup = new FlxTypedGroup<Note>();

		var isDownscroll:Bool = Options.getData("downscroll") == true;
		var strumY:Float = isDownscroll ? (FlxG.height - 150) : 100;

		var uiSkin:String = (_song != null && _song.ui_Skin != null && _song.ui_Skin != "") ? _song.ui_Skin : "default";
		strumLineGroups = [];

		if (_song != null && _song.strumLines != null && _song.strumLines.length > 0) {
			for (stIdx in 0..._song.strumLines.length) {
				var st = _song.strumLines[stIdx];
				var kCount:Int = (st != null && st.keyCount != null && st.keyCount > 0) ? Std.int(st.keyCount) : 4;
				var stScale:Float = (st != null && st.scale != null) ? Std.parseFloat(Std.string(st.scale)) : ((st != null && st.strumScale != null) ? Std.parseFloat(Std.string(st.strumScale)) : 1.0);
				if (stScale <= 0) stScale = 1.0;
				var stSpacing:Float = (st != null && st.strumSpacing != null) ? Std.parseFloat(Std.string(st.strumSpacing)) : 1.0;
				if (stSpacing <= 0) stSpacing = 1.0;

				var stGroup = new FlxTypedGroup<StrumNote>();
				add(stGroup);
				strumLineGroups.push(stGroup);

				var posFrac:Float = (st != null && st.position != null) ? Std.parseFloat(Std.string(st.position)) : (stIdx == 0 ? 0.25 : 0.75);
				var noteSpacing:Float = 105 * stScale * stSpacing;
				var groupWidth:Float = kCount * noteSpacing;
				var startX:Float = (FlxG.width * posFrac) - (groupWidth / 2);

				for (i in 0...kCount) {
					var strum:StrumNote = new StrumNote(startX + i * noteSpacing, strumY, i, uiSkin, null, null, kCount, stIdx);
					strum.scale.set(strum.scale.x * stScale, strum.scale.y * stScale);
					strum.updateHitbox();
					#if MODCHARTING_TOOLS
					strum.z = (1.0 - stScale) * 200;
					#end
					strum.scrollFactor.set(0, 0);
					strum.y = strumY - (strum.height / 2);
					stGroup.add(strum);
				}
			}
		} else {
			opponentStrums = new FlxTypedGroup<StrumNote>();
			playerStrums = new FlxTypedGroup<StrumNote>();
			add(opponentStrums);
			add(playerStrums);
			strumLineGroups.push(opponentStrums);
			strumLineGroups.push(playerStrums);

			var keyCountP2:Int = (_song != null && _song.keyCount > 0) ? _song.keyCount : 4;
			var keyCountP1:Int = (_song != null && _song.playerKeyCount > 0) ? _song.playerKeyCount : 4;

			var startOpponentX:Float = 100;
			var startPlayerX:Float = FlxG.width / 2 + 100;

			for (i in 0...keyCountP2) {
				var strum:StrumNote = new StrumNote(startOpponentX + i * 105, strumY, i, uiSkin, null, null, keyCountP2, 0);
				strum.scrollFactor.set(0, 0);
				strum.y = strumY - (strum.height / 2);
				opponentStrums.add(strum);
			}
			for (i in 0...keyCountP1) {
				var strum:StrumNote = new StrumNote(startPlayerX + i * 105, strumY, i, uiSkin, null, null, keyCountP1, 1);
				strum.scrollFactor.set(0, 0);
				strum.y = strumY - (strum.height / 2);
				playerStrums.add(strum);
			}
		}

		setupStrumlineTargeting();

		add(notesGroup);

		// Groups for rating popups
		ratingsGroup = new FlxTypedGroup<FlxSprite>();
		comboGroup = new FlxTypedGroup<FlxSprite>();
		msGroup = new FlxTypedGroup<FlxText>();
		add(ratingsGroup);
		add(comboGroup);
		add(msGroup);

		loadUIAssets();
		generateNotes();
		setupPlayerKeybinds();

		bannerTxt = new FlxText(0, 4, FlxG.width, "PLAYTEST PREVIEW", 14);
		bannerTxt.setFormat(Paths.font("vcr.ttf"), 14, FlxColor.YELLOW, CENTER, OUTLINE, FlxColor.BLACK);
		bannerTxt.scrollFactor.set(0, 0);
		add(bannerTxt);

		infoTxt = new FlxText(0, 22, FlxG.width, "", 11);
		infoTxt.setFormat(Paths.font("vcr.ttf"), 11, FlxColor.WHITE, CENTER, OUTLINE, FlxColor.BLACK);
		infoTxt.scrollFactor.set(0, 0);
		add(infoTxt);

		judgementsTxt = new FlxText(10, 50, FlxG.width - 20, "", 12);
		judgementsTxt.setFormat(Paths.font("vcr.ttf"), 12, FlxColor.WHITE, RIGHT, OUTLINE, FlxColor.BLACK);
		judgementsTxt.scrollFactor.set(0, 0);
		add(judgementsTxt);

		timeTxt = new FlxText(10, FlxG.height - 25, 450, "", 12);
		timeTxt.setFormat(Paths.font("vcr.ttf"), 12, FlxColor.CYAN, LEFT, OUTLINE, FlxColor.BLACK);
		timeTxt.scrollFactor.set(0, 0);
		add(timeTxt);

		updateInfoText();

		// Audio playback
		if (_song != null && _song.song != null) {
			subMusic = new FlxSound();
			var instTrack = Paths.inst(_song.song);
			if (instTrack != null) {
				subMusic.loadEmbedded(instTrack);
				FlxG.sound.list.add(subMusic);
				subMusic.time = _startTime;
				subMusic.pitch = playbackRate;
				subMusic.onComplete = function() {
					close();
				};
				subMusic.play();
			}

			if (_song.needsVoices) {
				var voiceTrack = Paths.voices(_song.song);
				if (voiceTrack != null) {
					subVocals = new SoundGroup(2);
					var vocSnd:FlxSound = new FlxSound().loadEmbedded(voiceTrack);
					FlxG.sound.list.add(vocSnd);
					subVocals.add(vocSnd);
					subVocals.time = _startTime;
					subVocals.pitch = playbackRate;
					subVocals.play();
				}
			}
		}
	}

	function loadUIAssets():Void {
		uiMap = new Map<String, BitmapData>();
		var uiSkin:String = (_song != null && _song.ui_Skin != null && _song.ui_Skin != "") ? _song.ui_Skin : "default";
		var base:String = "ui skins/" + uiSkin;

		for (rating in ["marvelous", "sick", "good", "bad", "shit"]) {
			var imgPath:String = base + "/ratings/" + rating;
			if (!Assets.exists(Paths.image(imgPath, 'shared'))) {
				imgPath = "ui skins/default/ratings/" + rating;
			}
			if (Assets.exists(Paths.image(imgPath, 'shared'))) {
				uiMap.set(rating, Paths.gpuBitmap(imgPath, 'shared'));
			}
		}

		for (i in 0...10) {
			var imgPath:String = base + "/numbers/num" + i;
			if (!Assets.exists(Paths.image(imgPath, 'shared'))) {
				imgPath = "ui skins/default/numbers/num" + i;
			}
			if (Assets.exists(Paths.image(imgPath, 'shared'))) {
				uiMap.set(Std.string(i), Paths.gpuBitmap(imgPath, 'shared'));
			}
		}
	}

	function setupStrumlineTargeting():Void {
		var targetType:Int = playAsOpponent ? 0 : 1;
		var foundIdx:Int = playAsOpponent ? 0 : (strumLineGroups.length > 1 ? 1 : 0);

		if (_song != null && _song.strumLines != null && _song.strumLines.length > 0) {
			for (stIdx in 0..._song.strumLines.length) {
				var st = _song.strumLines[stIdx];
				if (st != null && st.type == targetType) {
					foundIdx = stIdx;
					break;
				}
			}
		}

		playerStrumlineID = foundIdx;

		if (strumLineGroups != null && strumLineGroups.length > 0) {
			playerStrums = (strumLineGroups.length > playerStrumlineID) ? strumLineGroups[playerStrumlineID] : strumLineGroups[0];
			opponentStrums = (strumLineGroups.length > 1 && playerStrumlineID != 0) ? strumLineGroups[0] : (strumLineGroups.length > 1 ? strumLineGroups[1] : strumLineGroups[0]);
		}
	}

	inline function isPlayerControlledNote(note:Note):Bool {
		if (note.strumlineID >= 0) {
			return note.strumlineID == playerStrumlineID;
		}
		return playAsOpponent ? !note.mustPress : note.mustPress;
	}

	function setupPlayerKeybinds():Void {
		cachedPlayerKeys = [];
		var pKeyCount:Int = (playerStrums != null && playerStrums.length > 0) ? playerStrums.length : 4;

		var rawBinds:Dynamic = Options.getData("binds", "binds");
		var bindStrings:Array<String> = null;

		if (rawBinds != null && Std.isOfType(rawBinds, Array)) {
			var arr:Array<Dynamic> = cast rawBinds;
			if (arr.length >= pKeyCount && arr[pKeyCount - 1] != null) {
				bindStrings = cast arr[pKeyCount - 1];
			}
		}

		if (bindStrings == null && NoteVariables.defaultBinds != null && NoteVariables.defaultBinds.length >= pKeyCount) {
			bindStrings = NoteVariables.defaultBinds[pKeyCount - 1];
		}

		var fallback4K:Array<String> = ["A", "S", "W", "D"];
		var fallbackArrows:Array<String> = ["LEFT", "DOWN", "UP", "RIGHT"];

		for (i in 0...pKeyCount) {
			var keyList:Array<FlxKey> = [];

			if (bindStrings != null && i < bindStrings.length) {
				var kStr:String = bindStrings[i];
				var kVal:FlxKey = FlxKey.fromString(kStr);
				if (kVal != NONE && !keyList.contains(kVal)) keyList.push(kVal);
			}

			if (pKeyCount == 4) {
				var wasdKey:FlxKey = FlxKey.fromString(fallback4K[i]);
				var arrowKey:FlxKey = FlxKey.fromString(fallbackArrows[i]);
				if (wasdKey != NONE && !keyList.contains(wasdKey)) keyList.push(wasdKey);
				if (arrowKey != NONE && !keyList.contains(arrowKey)) keyList.push(arrowKey);
			}

			cachedPlayerKeys.push(keyList);
		}
	}

	function updateInfoText():Void {
		var spdStr:String = FlxMath.roundDecimal(playbackRate, 2) + "x";
		var modeStr:String = isBotplay ? "BOTPLAY" : "PLAYER";
		var sideStr:String = playAsOpponent ? "OPPONENT" : "PLAYER";
		infoTxt.text = 'ESC: Exit | SPACE: Play/Pause | R: Restart | B: Mode (${modeStr}) | O: Side (${sideStr}) | I: Input (${inputMode})\nG: GhostTap (${ghostTapping ? "ON" : "OFF"}) | H: HUD (${showJudgements ? "ON" : "OFF"}) | M: MS (${displayMs ? "ON" : "OFF"}) | Shift+Arrows: Speed (${spdStr})';
	}

	inline function resolveMustPress(section:Dynamic, note:Int, keyCnt1:Int, keyCnt2:Int):Bool {
		var hit:Bool = section.mustHitSection;
		if (note >= (!hit ? keyCnt2 : keyCnt1)) hit = !hit;
		return hit;
	}

	function generateNotes():Void {
		if (_song == null || _song.notes == null) return;
		unspawnNotes = [];

		var keyCnt2:Int = _song.keyCount > 0 ? _song.keyCount : 4;
		var keyCnt1:Int = _song.playerKeyCount > 0 ? _song.playerKeyCount : 4;
		var speed:Float = (_song != null && _song.speed > 0) ? _song.speed : 1.0;
		var isDownscroll:Bool = Options.getData("downscroll") == true;

		for (section in _song.notes) {
			for (n in section.sectionNotes) {
				var daStrumTime:Float = n[0];
				var noteInfo:Int = n[1];
				var daSus:Float = n[2];
				var daType:String = (n.length > 4 && n[4] != null) ? n[4] : "default";
				var stID:Int = (n.length > 5 && n[5] != null) ? Std.int(n[5]) : -1;
				var kCount:Int = 4;
				if (stID >= 0 && _song.strumLines != null && stID < _song.strumLines.length) {
					var st = _song.strumLines[stID];
					if (st != null && st.keyCount != null && st.keyCount > 0) kCount = Std.int(st.keyCount);
				}

				var gottaHitNote = resolveMustPress(section, noteInfo, keyCnt1, keyCnt2);
				var noteData = Std.int(noteInfo % (keyCnt2 + keyCnt1));

				if (stID >= 0 && _song.strumLines != null && stID < _song.strumLines.length) {
					gottaHitNote = (_song.strumLines[stID].type == 1);
					noteData = Std.int(noteInfo % kCount);
				} else {
					if (section.mustHitSection && noteData >= keyCnt1) {
						noteData = (noteData - keyCnt1) % keyCnt2;
					} else if (!section.mustHitSection && noteData >= keyCnt2) {
						noteData = (noteData - keyCnt2) % keyCnt1;
					}
				}

				var parentNote:Note = new Note(daStrumTime, noteData, null, false, 0, daType, _song, [0], gottaHitNote, false, stID);
				parentNote.sustainLength = daSus;
				parentNote.scrollFactor.set(0, 0);
				unspawnNotes.push(parentNote);

				var sustainGroup:Array<Note> = [];
				var floorSus:Int = Math.floor(daSus / Conductor.stepCrochet);

				for (i in 0...floorSus) {
					var oldNote:Note = unspawnNotes[unspawnNotes.length - 1];

					var sustainNote:Note = new Note(
						daStrumTime + (Conductor.stepCrochet * i) + (Conductor.stepCrochet / (isDownscroll ? 1 : FlxMath.roundDecimal(speed, 2))),
						noteData,
						oldNote,
						true,
						0,
						daType,
						_song,
						[0],
						gottaHitNote,
						false,
						stID
					);

					sustainNote.scrollFactor.set(0, 0);
					sustainNote.speed = speed;
					sustainNote.mustPress = gottaHitNote;
					sustainNote.correctionOffset = isDownscroll ? 0 : parentNote.height / 2;

					unspawnNotes.push(sustainNote);
					sustainGroup.push(sustainNote);
					sustainNote.sustains = sustainGroup;
				}

				parentNote.sustains = sustainGroup;
			}
		}

		unspawnNotes.sort((a, b) -> a.strumTime < b.strumTime ? -1 : 1);
	}

	override public function update(elapsed:Float):Void {
		super.update(elapsed);

		if (subMusic != null && subMusic.playing) {
			Conductor.songPosition = subMusic.time;
		}

		if (subVocals != null && subMusic != null && Math.abs(subVocals.time - subMusic.time) > 100) {
			subVocals.time = subMusic.time;
		}

		var songPos:Float = Conductor.songPosition;

		// Spool notes
		while (unspawnNotes.length > 0 && unspawnNotes[0].strumTime - songPos < 1500) {
			var note = unspawnNotes.shift();
			notesGroup.add(note);
		}

		var pKeyCount:Int = (playerStrums != null && playerStrums.length > 0) ? playerStrums.length : 4;

		// Player input update
		if (!isBotplay && playerStrums != null && playerStrums.length > 0) {
			var justPressedArray:Array<Bool> = [for (i in 0...pKeyCount) false];
			var heldArray:Array<Bool> = [for (i in 0...pKeyCount) false];
			var justReleasedArray:Array<Bool> = [for (i in 0...pKeyCount) false];

			for (i in 0...pKeyCount) {
				var keys = (i < cachedPlayerKeys.length) ? cachedPlayerKeys[i] : [];
				for (k in keys) {
					if (FlxG.keys.checkStatus(k, JUST_PRESSED)) justPressedArray[i] = true;
					if (FlxG.keys.checkStatus(k, PRESSED)) heldArray[i] = true;
					if (FlxG.keys.checkStatus(k, JUST_RELEASED)) justReleasedArray[i] = true;
				}
			}

			// Key press handling
			if (justPressedArray.contains(true)) {
				var possibleNotes:Array<Note> = [];
				notesGroup.forEachAlive(function(note:Note) {
					note.calculateCanBeHit();
					if (isPlayerControlledNote(note) && note.canBeHit && !note.tooLate && !note.wasGoodHit && !note.isSustainNote) {
						possibleNotes.push(note);
					}
				});

				if (inputMode == "cne") {
					possibleNotes.sort((a, b) -> {
						var distA:Float = Math.abs(a.strumTime - songPos);
						var distB:Float = Math.abs(b.strumTime - songPos);
						return (distA > distB) ? 1 : ((distA < distB) ? -1 : 0);
					});
				} else if (inputMode == "rhythm") {
					possibleNotes.sort((b, a) -> Std.int(songPos - a.strumTime));
				} else if (inputMode == "psych") {
					possibleNotes.sort((a, b) -> {
						if (a.lowPriority && !b.lowPriority) return 1;
						else if (!a.lowPriority && b.lowPriority) return -1;
						return (a.strumTime > b.strumTime) ? 1 : ((a.strumTime < b.strumTime) ? -1 : 0);
					});
				} else {
					possibleNotes.sort((a, b) -> Std.int(a.strumTime - b.strumTime));
				}

				for (i in 0...pKeyCount) {
					if (justPressedArray[i]) {
						var strum:StrumNote = playerStrums.members[i];
						if (strum != null) {
							strum.playAnim("pressed", true);
							strum.resetAnim = 0;
						}

						var colNotes:Array<Note> = possibleNotes.filter(n -> (n.noteData % pKeyCount) == i);
						if (colNotes.length > 0) {
							var hitNote = colNotes[0];

							if (inputMode == "psych" && colNotes.length > 1) {
								var secondNote = colNotes[1];
								if (Math.abs(secondNote.strumTime - hitNote.strumTime) < 2.0) {
									secondNote.kill();
									notesGroup.remove(secondNote, true);
									secondNote.destroy();
									possibleNotes.remove(secondNote);
								}
							}

							goodNoteHit(hitNote, false);
						} else {
							if (!ghostTapping) {
								noteMiss(i);
							}
						}
					}
				}
			}

			// Key release handling
			for (i in 0...pKeyCount) {
				if (justReleasedArray[i] || (!heldArray[i] && (inputMode == "cne" || inputMode == "psych"))) {
					var strum:StrumNote = playerStrums.members[i];
					if (strum != null && strum.animation.curAnim != null && (strum.animation.curAnim.name == "confirm" || strum.animation.curAnim.name == "pressed")) {
						strum.playAnim("static", true);
						strum.resetAnim = 0;
					}
				}
			}

			// Hold sustain handling
			notesGroup.forEachAlive(function(note:Note) {
				if (isPlayerControlledNote(note) && note.isSustainNote && !note.wasGoodHit) {
					var col:Int = note.noteData % pKeyCount;
					var parent:Note = note.getParentNote();
					var parentHit:Bool = (parent == null || parent.wasGoodHit);

					if (heldArray[col]) {
						if (parentHit && songPos >= note.strumTime - (Conductor.safeZoneOffset * 0.5)) {
							note.wasGoodHit = true;
							var strum:StrumNote = playerStrums.members[col];
							if (strum != null) {
								strum.playAnim("confirm", true);
								strum.resetAnim = 0.15;
							}
							note.kill();
						}
					} else {
						if ((inputMode == "psych" || inputMode == "cne") && note.canBeHit && parent != null && parent.wasGoodHit) {
							noteMiss(col);
							note.tooLate = true;
							note.kill();
						}
					}
				}
			});
		}

		// Update position & auto-play
		notesGroup.forEachAlive(function(note:Note) {
			var strumGroup:FlxTypedGroup<StrumNote> = null;
			if (note.strumlineID >= 0 && note.strumlineID < strumLineGroups.length) {
				strumGroup = strumLineGroups[note.strumlineID];
			} else {
				strumGroup = note.mustPress ? (strumLineGroups.length > 1 ? strumLineGroups[1] : playerStrums) : opponentStrums;
			}

			if (strumGroup != null && strumGroup.length > 0) {
				var targetStrum:StrumNote = strumGroup.members[note.noteData % strumGroup.length];

				if (targetStrum != null) {
					note.x = targetStrum.x + (targetStrum.width / 2) - (note.width / 2);
					note.calculateY(targetStrum);

					var isPlayerNote:Bool = isPlayerControlledNote(note);

					if (isBotplay || !isPlayerNote) {
						if (songPos >= note.strumTime && !note.wasGoodHit) {
							goodNoteHit(note, true);
						}
					} else {
						// Check late miss for player-controlled notes
						if (!note.wasGoodHit && songPos > note.strumTime + (note.isSustainNote ? 100 : Conductor.safeZoneOffset)) {
							noteMiss(note.noteData % pKeyCount, note);
						}
					}
				}
			}
		});

		// Update strum timers
		for (grp in strumLineGroups) {
			if (grp != null) {
				for (s in grp.members) {
					if (s != null && s.resetAnim > 0) {
						s.resetAnim -= elapsed;
						if (s.resetAnim <= 0) {
							s.playAnim("static", true);
							s.resetAnim = 0;
						}
					}
				}
			}
		}

		// Live Judgements HUD text
		if (showJudgements) {
			var accStr:String = FlxMath.roundDecimal(accuracy, 2) + "%";
			judgementsTxt.text = 'Score: ${songScore} | Combo: ${combo} | Acc: ${accStr}\n'
				+ 'Marv: ${marvelousCount} | Sick: ${sickCount} | Good: ${goodCount} | Bad: ${badCount} | Shit: ${shitCount} | Miss: ${missesCount}';
		} else {
			judgementsTxt.text = "";
		}

		var curTime:Float = (subMusic != null) ? subMusic.time : 0;
		var durTime:Float = (subMusic != null) ? subMusic.length : 0;
		var curMin:Int = Std.int(Math.floor(curTime / 60000));
		var curSec:Int = Std.int(Math.floor((curTime % 60000) / 1000));
		var durMin:Int = Std.int(Math.floor(durTime / 60000));
		var durSec:Int = Std.int(Math.floor((durTime % 60000) / 1000));
		var spdStr:String = FlxMath.roundDecimal(playbackRate, 2) + "x";
		timeTxt.text = 'Time: ${StringTools.lpad(Std.string(curMin), "0", 2)}:${StringTools.lpad(Std.string(curSec), "0", 2)} / ${StringTools.lpad(Std.string(durMin), "0", 2)}:${StringTools.lpad(Std.string(durSec), "0", 2)} | Speed: ${spdStr}';

		// Hotkey Controls
		if (FlxG.keys.justPressed.B) {
			isBotplay = !isBotplay;
			updateInfoText();
		}

		if (FlxG.keys.justPressed.O) {
			playAsOpponent = !playAsOpponent;
			setupStrumlineTargeting();
			setupPlayerKeybinds();
			updateInfoText();
		}

		if (FlxG.keys.justPressed.I) {
			switch (inputMode) {
				case "standard": inputMode = "rhythm";
				case "rhythm": inputMode = "cne";
				case "cne": inputMode = "psych";
				case "psych": inputMode = "standard";
				default: inputMode = "psych";
			}
			updateInfoText();
		}

		if (FlxG.keys.justPressed.G) {
			ghostTapping = !ghostTapping;
			updateInfoText();
		}

		if (FlxG.keys.justPressed.H) {
			showJudgements = !showJudgements;
			updateInfoText();
		}

		if (FlxG.keys.justPressed.M) {
			displayMs = !displayMs;
			updateInfoText();
		}

		var changedRate:Bool = false;
		if (FlxG.keys.pressed.SHIFT) {
			if (FlxG.keys.justPressed.RIGHT) {
				playbackRate = FlxMath.roundDecimal(Math.min(3.0, playbackRate + 0.1), 2);
				changedRate = true;
			} else if (FlxG.keys.justPressed.LEFT) {
				playbackRate = FlxMath.roundDecimal(Math.max(0.1, playbackRate - 0.1), 2);
				changedRate = true;
			}
		}

		if (FlxG.keys.justPressed.ZERO) {
			playbackRate = 1.0;
			changedRate = true;
		}

		if (changedRate) {
			if (subMusic != null) subMusic.pitch = playbackRate;
			if (subVocals != null) subVocals.pitch = playbackRate;
			updateInfoText();
		}

		if (FlxG.keys.justPressed.ESCAPE || FlxG.keys.justPressed.BACKSPACE) {
			exitSubstate();
			return;
		}

		if (FlxG.keys.justPressed.SPACE) {
			if (subMusic != null) {
				if (subMusic.playing) {
					subMusic.pause();
					if (subVocals != null) subVocals.pause();
				} else {
					subMusic.play();
					if (subVocals != null) subVocals.play();
				}
			}
		}

		if (FlxG.keys.justPressed.R) {
			if (subMusic != null) {
				subMusic.time = _startTime;
				subMusic.pitch = playbackRate;
				subMusic.play();
			}
			if (subVocals != null) {
				subVocals.time = _startTime;
				subVocals.pitch = playbackRate;
				subVocals.play();
			}
			// Reset stats on restart
			combo = 0;
			songScore = 0;
			marvelousCount = 0;
			sickCount = 0;
			goodCount = 0;
			badCount = 0;
			shitCount = 0;
			missesCount = 0;
			hitNotes = 0;
			totalNotes = 0;
			accuracy = 0;
		}
	}

	function goodNoteHit(note:Note, isAuto:Bool):Void {
		note.wasGoodHit = true;
		var noteDiff:Float = note.strumTime - Conductor.songPosition;
		if (isAuto) noteDiff = 0;

		var daRating:String = Ratings.getRating(Math.abs(noteDiff));

		if (daRating == "shit" && Options.getData("missOnShit") == true) {
			noteMiss(note.noteData % ((playerStrums != null && playerStrums.length > 0) ? playerStrums.length : 4), note);
			return;
		}

		songScore += Ratings.getScore(daRating);
		combo++;
		totalNotes++;

		switch (daRating) {
			case "marvelous":
				marvelousCount++;
				hitNotes += 1.0;
			case "sick":
				sickCount++;
				hitNotes += 1.0;
			case "good":
				goodCount++;
				hitNotes += 0.8;
			case "bad":
				badCount++;
				hitNotes += 0.3;
			case "shit":
				shitCount++;
				if (Options.getData("antiMash") == true) songScore -= 50;
		}

		if (totalNotes > 0) accuracy = (hitNotes / totalNotes) * 100.0;

		var strumGroup:FlxTypedGroup<StrumNote> = null;
		if (note.strumlineID >= 0 && note.strumlineID < strumLineGroups.length) {
			strumGroup = strumLineGroups[note.strumlineID];
		} else {
			strumGroup = note.mustPress ? (strumLineGroups.length > 1 ? strumLineGroups[1] : playerStrums) : opponentStrums;
		}

		if (strumGroup != null && strumGroup.length > 0) {
			var targetStrum:StrumNote = strumGroup.members[note.noteData % strumGroup.length];
			if (targetStrum != null && !note.isSustainNote) {
				targetStrum.playAnim("confirm", true);
				targetStrum.resetAnim = 0.15;
			}
		}

		if (ratingsAndCombo || displayMs) {
			popUpScore(daRating, noteDiff, isAuto);
		}

		note.kill();
	}

	function noteMiss(direction:Int, ?note:Note):Void {
		if (note != null && inputMode == "psych") {
			var daNote = note;
			notesGroup.forEachAlive(function(n:Note) {
				if (daNote != n && daNote.mustPress && daNote.noteData == n.noteData && daNote.isSustainNote == n.isSustainNote && Math.abs(daNote.strumTime - n.strumTime) < 1.0) {
					n.kill();
					notesGroup.remove(n, true);
					n.destroy();
				}
			});
		}

		combo = 0;
		missesCount++;
		totalNotes++;
		songScore -= 10;
		if (totalNotes > 0) accuracy = (hitNotes / totalNotes) * 100.0;

		if (missSounds.length > 0) {
			var snd:String = missSounds[FlxG.random.int(0, missSounds.length - 1)];
			FlxG.sound.play(Paths.sound(snd), FlxG.random.float(0.1, 0.2));
		}

		if (displayMs) {
			popUpScore("shit", 166.0, false);
		}

		if (note != null) {
			note.wasGoodHit = true;
			note.kill();
		}
	}

	function popUpScore(daRating:String, noteDiff:Float, isAuto:Bool):Void {
		var initX:Float = FlxG.width * 0.45;
		var initY:Float = (FlxG.height * 0.4) - 60;

		if (ratingsAndCombo) {
			var bData:BitmapData = uiMap.get(daRating);
			if (bData == null && daRating == "marvelous") bData = uiMap.get("sick");

			if (bData != null) {
				var ratingSpr:FlxSprite = ratingsGroup.recycle(FlxSprite);
				ratingSpr.revive();
				ratingSpr.loadGraphic(bData);
				ratingSpr.screenCenter();
				ratingSpr.x = initX;
				ratingSpr.y = initY;
				ratingSpr.velocity.y = FlxG.random.int(-140, -175);
				ratingSpr.acceleration.y = 550;
				ratingSpr.velocity.x = FlxG.random.int(-10, 10);
				ratingSpr.setGraphicSize(Std.int(ratingSpr.width * 0.7));
				ratingSpr.updateHitbox();
				ratingSpr.alpha = 1;
				ratingsGroup.add(ratingSpr);

				FlxTween.tween(ratingSpr, {alpha: 0}, 0.35, {startDelay: 0.2, onComplete: _ -> {
					if (ratingSpr != null && ratingsGroup != null && ratingsGroup.members != null && ratingsGroup.members.contains(ratingSpr)) {
						ratingsGroup.remove(ratingSpr, true);
						ratingSpr.destroy();
					}
				}});
			}

			if (combo >= 10 || daRating == "sick" || daRating == "marvelous") {
				var digits:Array<String> = StringTools.lpad(Std.string(combo), "0", 3).split("");
				var startComboX:Float = initX + 20;

				for (idx in 0...digits.length) {
					var numData:BitmapData = uiMap.get(digits[idx]);
					if (numData != null) {
						var numSpr:FlxSprite = comboGroup.recycle(FlxSprite);
						numSpr.revive();
						numSpr.loadGraphic(numData);
						numSpr.screenCenter();
						numSpr.x = startComboX + (idx * 38);
						numSpr.y = initY + 80;
						numSpr.velocity.y = FlxG.random.int(-140, -160);
						numSpr.acceleration.y = 300;
						numSpr.velocity.x = FlxG.random.float(-5, 5);
						numSpr.setGraphicSize(Std.int(numSpr.width * 0.5));
						numSpr.updateHitbox();
						numSpr.alpha = 1;
						comboGroup.add(numSpr);

						FlxTween.tween(numSpr, {alpha: 0}, 0.35, {startDelay: 0.2, onComplete: _ -> {
							if (numSpr != null && comboGroup != null && comboGroup.members != null && comboGroup.members.contains(numSpr)) {
								comboGroup.remove(numSpr, true);
								numSpr.destroy();
							}
						}});
					}
				}
			}
		}

		if (displayMs) {
			var noteMath:Float = -FlxMath.roundDecimal(noteDiff, 2);
			if (Math.abs(noteMath) == 0) noteMath = 0;

			var msTxt:FlxText = msGroup.recycle(FlxText);
			msTxt.revive();
			var sign:String = (noteMath >= 0) ? "+" : "";
			msTxt.text = '${sign}${noteMath} ms' + (isAuto ? " (BOT)" : "");
			msTxt.setFormat(Paths.font("vcr.ttf"), 15, (noteMath >= 0 ? FlxColor.ORANGE : FlxColor.CYAN), CENTER, OUTLINE, FlxColor.BLACK);
			msTxt.borderSize = 1.2;
			msTxt.setPosition(initX - 20, initY + 130);
			msTxt.alpha = 1;
			msGroup.add(msTxt);

			FlxTween.tween(msTxt, {y: msTxt.y - 20, alpha: 0}, 0.45, {onComplete: _ -> {
				if (msTxt != null && msGroup != null && msGroup.members != null && msGroup.members.contains(msTxt)) {
					msGroup.remove(msTxt, true);
					msTxt.destroy();
				}
			}});
		}
	}

	function exitSubstate():Void {
		if (subMusic != null) {
			subMusic.stop();
			subMusic.destroy();
			subMusic = null;
		}
		if (subVocals != null) {
			subVocals.stop();
			subVocals.destroy();
			subVocals = null;
		}
		// Liberar BitmapData del uiMap
		if (uiMap != null) {
			for (key in uiMap.keys()) {
				var bd = uiMap.get(key);
				if (bd != null) bd.dispose();
			}
			uiMap.clear();
			uiMap = null;
		}
		close();
	}

	override function destroy():Void {
		if (subMusic != null) {
			subMusic.stop();
			subMusic.destroy();
			subMusic = null;
		}
		if (subVocals != null) {
			subVocals.stop();
			subVocals.destroy();
			subVocals = null;
		}
		if (uiMap != null) {
			for (key in uiMap.keys()) {
				var bd = uiMap.get(key);
				if (bd != null) bd.dispose();
			}
			uiMap.clear();
			uiMap = null;
		}
		super.destroy();
	}
}
