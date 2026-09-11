package game;

import openfl.utils.Assets;
import utilities.Options;
import shaders.NoteColors;
import shaders.ColorSwap;
import game.SongLoader.SongData;
import utilities.NoteVariables;
import states.PlayState;
import flixel.FlxG;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.graphics.frames.FlxFramesCollection;
import flixel.math.FlxMath;
import flixel.math.FlxRect;

using StringTools;

class Note extends #if MODCHARTING_TOOLS modcharting.FlxSprite3D #else flixel.addons.effects.FlxSkewedSprite #end {
	public static var fallbackArrowConfigs:Map<String, Array<String>> = new Map();
	public static var fallbackTypeConfigs:Map<String, Array<String>> = new Map();

	public var strumTime:Float = 0;
	public var mustPress:Bool = false;
	public var noteData:Int = 0;
	public var canBeHit:Bool = false;
	public var tooLate:Bool = false;
	public var wasGoodHit:Bool = false;
	public var lowPriority:Bool = false;
	public var prevNote:Note;
	public var prevNoteStrumtime:Float = 0;
	public var prevNoteIsSustainNote:Bool = false;

	public var singAnimPrefix:String = "sing";
	public var singAnimSuffix:String = "";

	public var sustains:Array<Note> = [];
	public var missesSustains:Bool = false;

	public var sustainLength:Float = 0;
	public var isSustainNote:Bool = false;

	public inline function getParentNote():Note {
		var parent:Note = this;
		while (parent != null && parent.isSustainNote) {
			parent = parent.prevNote;
		}
		return parent;
	}

	public static var swagWidth:Float = 160 * 0.7;

	public var sustainScaleY:Float = 1;

	public var xOffset:Float = 0;
	public var yOffset:Float = 0;

	public var rawNoteData:Int = 0;

	public var modAngle:Float = 0;
	public var localAngle:Float = 0;

	public var character:Int = 0;
	public var characters:Array<Int> = [];

	public var arrow_Type:String;

	public var shouldHit:Bool = true;
	public var hitDamage:Float = 0.0;
	public var missDamage:Float = 0.07;
	public var heldMissDamage:Float = 0.035;
	public var playMissOnMiss:Bool = true;

	public var colorSwap:ColorSwap;
	public var affectedbycolor:Bool = false;

	public var hasDefaultAnim:Bool = false;
	public var hasHoldAnim:Bool = false;
	public var hasHoldEndAnim:Bool = false;

	static var sustainFallbackCache:Map<String, FlxAtlasFrames> = new Map();

	public var inEditor:Bool = false;
	public var song:SongData;

	public var speed(default, set):Float = 1;
	public var originalSpeed(default, null):Float;

	public var playedHitSound:Bool = false;

	public var sustainClipRect:FlxRect;

	public var alignmentKey:String;

	#if MODCHARTING_TOOLS
	public var mesh:modcharting.SustainStrip = null;
	public var z:Float = 0;
	public var _meshDiag:Bool = false;
	#end

	public static final SCALE_MULT:Float = 1.474;

	public static var quantColors:Array<Array<Int>> = [
		[255, 35, 15],
		[19, 75, 255],
		[138, 7, 224],
		[71, 250, 22],
		[214, 0, 211],
		[246, 121, 4],
		[0, 200, 172],
		[38, 168, 41],
		[187, 187, 187],
		[167, 199, 231],
		[128, 128, 0],
	];

	public static final beats:Array<Int> = [4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192];

	public static var framesCache:Map<String, FlxAtlasFrames> = new Map();

	static function usesPreciseSustains(skin:String):Bool {
		var s = (skin == null) ? "" : skin.toLowerCase();
		switch (s) {
			case "pixel":
				return false;
			default:
				return true;
		}
	}

	static function framesContainPrefix(atl:FlxFramesCollection, prefix:String):Bool {
		if (atl == null || atl.frames == null) return false;

		for (frame in atl.frames)
			if (frame != null && frame.name != null && StringTools.startsWith(frame.name, prefix))
				return true;

		return false;
	}

	static function getFallbackSustainFrames(note:Note, animationName:String):FlxAtlasFrames {
		var disallowGPU:Bool = true;
		var cacheKey = '${note.arrow_Type}_${note.song.ui_Skin}_$animationName';
		if (sustainFallbackCache.exists(cacheKey)) {
			var cached = sustainFallbackCache.get(cacheKey);
			if (cached != null && cached.parent != null && !cached.parent.isDestroyed)
				return cached;
			sustainFallbackCache.remove(cacheKey);
		}

		var candidates:Array<String> = [
			'ui skins/default/arrows/${note.arrow_Type}',
			'ui skins/${note.song.ui_Skin}/arrows/default',
			'ui skins/default/arrows/default'
		];

		var result:FlxAtlasFrames = null;
		for (path in candidates) {
			if (!Assets.exists(Paths.image(path, 'shared'))) continue;

			var atlas = Paths.getSparrowAtlas(path, 'shared', disallowGPU);
			if (framesContainPrefix(atlas, '$animationName hold0') && framesContainPrefix(atlas, '$animationName hold end0')) {
				result = atlas;
				break;
			}
		}

		if (result != null)
			sustainFallbackCache.set(cacheKey, result);

		return result;
	}

	public function setupNoteAnimations(animationName:String):Void {
		hasDefaultAnim = framesContainPrefix(frames, '${animationName}0');
		hasHoldAnim = framesContainPrefix(frames, '$animationName hold0');
		hasHoldEndAnim = framesContainPrefix(frames, '$animationName hold end0');

		if (isSustainNote && (!hasHoldAnim || !hasHoldEndAnim)) {
			var fallback = getFallbackSustainFrames(this, animationName);
			if (fallback != null && fallback != frames) {
				frames = fallback;
				hasDefaultAnim = framesContainPrefix(frames, '${animationName}0');
				hasHoldAnim = framesContainPrefix(frames, '$animationName hold0');
				hasHoldEndAnim = framesContainPrefix(frames, '$animationName hold end0');
				updateHitbox();
			}
		}

		if (hasDefaultAnim)
			animation.addByPrefix("default", '${animationName}0', 24);
		if (hasHoldAnim)
			animation.addByPrefix("hold", '$animationName hold0', 24);
		if (hasHoldEndAnim)
			animation.addByPrefix("holdend", '$animationName hold end0', 24);
	}

	inline static function getDownscrollBool():Bool {
		var value:Dynamic = Options.getData("downscroll");
		return value == true || value == "true";
	}

	inline static function getConfigFloat(config:Array<String>, index:Int, defaultValue:Float = 0):Float {
		if (config == null || config.length <= index || config[index] == null)
			return defaultValue;

		var parsed = Std.parseFloat(config[index]);
		return Math.isNaN(parsed) ? defaultValue : parsed;
	}

	public static function applyColorQuants(notes:Array<Note>) {
		if (!Options.getData('colorQuantization')) return;

		var col:Array<Int> = [255, 0, 0];

		for (note in notes) {
			if (note.isSustainNote || !note.affectedbycolor) continue;

			var noteBeat:Int = Math.round(Conductor.getBeat(note.strumTime) * 48);

			for (beat in 0...beats.length - 1) {
				if (noteBeat % (192 / beats[beat]) == 0) {
					col = quantColors[beat];
					break;
				}
			}

			var colorKey = Std.string(col);

			if (!ColorSwap.colorSwapCache.exists(colorKey))
				ColorSwap.colorSwapCache.set(colorKey, new ColorSwap());

			var swap = ColorSwap.colorSwapCache.get(colorKey);
			note.colorSwap = swap;

			if (note.affectedbycolor)
				note.shader = swap.shader;

			swap.r = col[0];
			swap.g = col[1];
			swap.b = col[2];

			for (sustain in note.sustains) {
				sustain.colorSwap = swap;

				if (sustain.affectedbycolor)
					sustain.shader = swap.shader;

				sustain.colorSwap.r = swap.r;
				sustain.colorSwap.g = swap.g;
				sustain.colorSwap.b = swap.b;
			}
		}
	}

	

	public static function getFrames(note:Note):FlxAtlasFrames {
		var disallowGPU:Bool = true;
		var cacheKey = '${note.arrow_Type}_${note.song.ui_Skin}_$disallowGPU';
		if (framesCache.exists(cacheKey)) {
			var cached = framesCache.get(cacheKey);
			if (cached != null && cached.parent != null && !cached.parent.isDestroyed)
				return cached;
			framesCache.remove(cacheKey);
		}

		var result:FlxAtlasFrames = null;
		var hasCustomType:Bool = (PlayState.instance != null && PlayState.instance.types != null && PlayState.instance.types.contains(note.arrow_Type));

		if (hasCustomType) {
			var basePath = 'ui skins/${note.song.ui_Skin}/arrows/';
			var defaultSkinPath = 'ui skins/default/arrows/';

			if (Assets.exists(Paths.image('$basePath${note.arrow_Type}', 'shared')))
				result = Paths.getSparrowAtlas('$basePath${note.arrow_Type}', 'shared', disallowGPU);
			else if (Assets.exists(Paths.image('$defaultSkinPath${note.arrow_Type}', 'shared')))
				result = Paths.getSparrowAtlas('$defaultSkinPath${note.arrow_Type}', 'shared', disallowGPU);
			else if (Assets.exists(Paths.image('${basePath}default', 'shared')))
				result = Paths.getSparrowAtlas('${basePath}default', 'shared', disallowGPU);
			else
				result = Paths.getSparrowAtlas('${defaultSkinPath}default', 'shared', disallowGPU);
		} else {
			var basePath = 'ui skins/default/arrows/';

			if (Assets.exists(Paths.image('$basePath${note.arrow_Type}', 'shared')))
				result = Paths.getSparrowAtlas('$basePath${note.arrow_Type}', 'shared', disallowGPU);
			else if (Assets.exists(Paths.image('ui skins/${note.song.ui_Skin}/arrows/default', 'shared')))
				result = Paths.getSparrowAtlas('ui skins/${note.song.ui_Skin}/arrows/default', 'shared', disallowGPU);
			else
				result = Paths.getSparrowAtlas('ui skins/default/arrows/default', 'shared', disallowGPU);
		}

		framesCache.set(cacheKey, result);
		return result;
	}

	public var strumlineID:Int = -1;

	public function new(strumTime:Float, noteData:Int, ?prevNote:Note, ?sustainNote:Bool = false, ?character:Int = 0, ?arrowType:String = "default",
			?song:SongData, ?characters:Array<Int>, ?mustPress:Bool = false, ?inEditor:Bool = false, ?strumlineID:Int = -1) {
		super();

		if (prevNote == null) prevNote = this;

		this.prevNote = prevNote;
		this.inEditor = inEditor;
		this.character = character;
		this.strumTime = strumTime;
		this.arrow_Type = arrowType;
		this.characters = characters;
		this.mustPress = mustPress;
		this.isSustainNote = sustainNote;
		this.strumlineID = strumlineID;

		if (song == null) song = PlayState.SONG;

		this.song = song;
		this.noteData = noteData;
		alignmentKey = '${noteData}_${arrowType}_${sustainNote ? 1 : 0}';

		var localKeyCount:Int = mustPress ? (song != null ? song.playerKeyCount : 4) : (song != null ? song.keyCount : 4);
		if (song != null && song.strumLines != null && strumlineID >= 0 && strumlineID < song.strumLines.length) {
			var st = song.strumLines[strumlineID];
			if (st != null && st.keyCount != null) {
				localKeyCount = Std.int(st.keyCount);
			}
		}

		speed = song != null ? song.speed : 1.0;
		originalSpeed = speed;

		x += 100;
		y = -2000;

		frames = Note.getFrames(this);

		var animationName:String = "purple";
		if (NoteVariables.animationDirections != null && (localKeyCount - 1) >= 0 && (localKeyCount - 1) < NoteVariables.animationDirections.length) {
			var animDirs = NoteVariables.animationDirections[localKeyCount - 1];
			if (animDirs != null && noteData >= 0 && noteData < animDirs.length) {
				animationName = animDirs[noteData];
			}
		}

		setupNoteAnimations(animationName);

		var ps = PlayState.instance;
		var lmaoStuff:Float = 1.0;

		if (!inEditor) {
			var uiSettings:Array<String> = ps != null ? ps.ui_settings : null;
			var maniaSize:Array<String> = ps != null ? ps.mania_size : null;

			var uiScale = getConfigFloat(uiSettings, 0, 0.7);
			var uiMult = getConfigFloat(uiSettings, 2, 1.0);

			var mSizeVal:Float = 0.0;
			var mSizeIndex:Int = isSustainNote ? 3 : (localKeyCount - 1);
			if (maniaSize != null && mSizeIndex >= 0 && mSizeIndex < maniaSize.length) {
				mSizeVal = getConfigFloat(maniaSize, mSizeIndex, 0.0);
			}

			lmaoStuff = uiScale * (uiMult - mSizeVal);

			if (isSustainNote)
				scale.set(lmaoStuff, uiScale * (uiMult - mSizeVal));
			else
				scale.set(lmaoStuff, lmaoStuff);

			updateHitbox();

			antialiasing = (uiSettings != null && uiSettings.length > 3 && uiSettings[3] == "true") && Options.getData("antialiasing");
		}

		x += swagWidth * noteData;
		if (hasDefaultAnim)
			animation.play("default");

		var arrowConfig:Array<String> = null;
		var typeConfig:Array<String> = null;

		if (ps != null) {
			if (!ps.arrow_Configs.exists(arrow_Type)) {
				if (ps.types.contains(arrow_Type)) {
					if (Assets.exists(Paths.txt("ui skins/" + (song != null ? song.ui_Skin : "default") + "/" + arrow_Type))) {
						ps.arrow_Configs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/" + (song != null ? song.ui_Skin : "default") + "/" + arrow_Type)));
					} else if (Assets.exists(Paths.txt("ui skins/default/" + arrow_Type))) {
						ps.arrow_Configs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/default/" + arrow_Type)));
					} else {
						ps.arrow_Configs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/" + (song != null ? song.ui_Skin : "default") + "/default")));
					}
				} else {
					if (Assets.exists(Paths.txt("ui skins/default/" + arrow_Type))) {
						ps.arrow_Configs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/default/" + arrow_Type)));
					} else if (Assets.exists(Paths.txt("ui skins/" + (song != null ? song.ui_Skin : "default") + "/default"))) {
						ps.arrow_Configs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/" + (song != null ? song.ui_Skin : "default") + "/default")));
					} else {
						ps.arrow_Configs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/default/default")));
					}
				}

				ps.type_Configs.set(arrow_Type,
					Assets.exists(Paths.txt("arrow types/" + arrow_Type))
						? CoolUtil.coolTextFile(Paths.txt("arrow types/" + arrow_Type))
						: CoolUtil.coolTextFile(Paths.txt("arrow types/default")));

				ps.setupNoteTypeScript(arrow_Type);
			}

			arrowConfig = ps.arrow_Configs.get(arrow_Type);
			typeConfig = ps.type_Configs.get(arrow_Type);
		} else {
			if (!fallbackArrowConfigs.exists(arrow_Type)) {
				var skin = song != null ? song.ui_Skin : "default";
				if (Assets.exists(Paths.txt("ui skins/" + skin + "/" + arrow_Type))) {
					fallbackArrowConfigs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/" + skin + "/" + arrow_Type)));
				} else if (Assets.exists(Paths.txt("ui skins/default/" + arrow_Type))) {
					fallbackArrowConfigs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/default/" + arrow_Type)));
				} else {
					fallbackArrowConfigs.set(arrow_Type, CoolUtil.coolTextFile(Paths.txt("ui skins/default/default")));
				}
			}
			if (!fallbackTypeConfigs.exists(arrow_Type)) {
				fallbackTypeConfigs.set(arrow_Type,
					Assets.exists(Paths.txt("arrow types/" + arrow_Type))
						? CoolUtil.coolTextFile(Paths.txt("arrow types/" + arrow_Type))
						: CoolUtil.coolTextFile(Paths.txt("arrow types/default")));
			}
			arrowConfig = fallbackArrowConfigs.get(arrow_Type);
			typeConfig = fallbackTypeConfigs.get(arrow_Type);
		}

		var downscroll = getDownscrollBool();
		var finalYOffset:Float = getConfigFloat(arrowConfig, 0);

		var noteSaturation:Float = getConfigFloat(arrowConfig, 6, 0);
		var noteBrightness:Float = getConfigFloat(arrowConfig, 7, 0);

		shouldHit = (typeConfig != null && typeConfig.length > 0) ? (typeConfig[0] == "true") : true;
		hitDamage = (typeConfig != null && typeConfig.length > 1) ? Std.parseFloat(typeConfig[1]) : 0.025;
		missDamage = (typeConfig != null && typeConfig.length > 2) ? Std.parseFloat(typeConfig[2]) : 0.0475;
		playMissOnMiss = (typeConfig != null && typeConfig.length > 4 && typeConfig[4] != null) ? (typeConfig[4] == "true") : shouldHit;

		if (typeConfig[3] != null)
			heldMissDamage = Std.parseFloat(typeConfig[3]);

		offset.y += finalYOffset * lmaoStuff;

		if (downscroll && sustainNote && !inEditor)
			flipY = true;

		if (isSustainNote && prevNote != null) {
			alpha = 1;

			prevNoteStrumtime = prevNote.strumTime;
			prevNoteIsSustainNote = prevNote.isSustainNote;

			if (hasHoldEndAnim)
				animation.play("holdend");
			else if (hasHoldAnim)
				animation.play("hold");
			else if (hasDefaultAnim)
				animation.play("default");

			if (prevNote.isSustainNote) {
				if (prevNote.animation != null && prevNote.hasHoldAnim)
					prevNote.animation.play("hold");

				if (usesPreciseSustains(song.ui_Skin)) {
					// Precise sustain height (Codename-style): each hold segment spans one step of
					// note travel, so its pixel height == stepCrochet * 0.45 * |speed|.
					prevNote.scale.y = (0.45 * Conductor.stepCrochet * Math.abs(prevNote.speed)) / prevNote.frameHeight;
					prevNote.updateHitbox();
					prevNote.centerOffsets();
					if (prevNote.antialiasing)
						prevNote.scale.y += 1 / prevNote.frameHeight;
				} else {
					prevNote.scale.y *= Conductor.stepCrochet / 100 * SCALE_MULT * speed;
					prevNote.updateHitbox();
					prevNote.centerOffsets();
				}
			}

			updateHitbox();
			centerOffsets();
			sustainScaleY = scale.y;

			offset.y += finalYOffset * lmaoStuff;
		}

		if (arrowConfig != null && arrowConfig.length > 5 && arrowConfig[5] != null && arrowConfig[5] == "true")
			affectedbycolor = true;

		var noteColor:Array<Float> = cast NoteColors.getNoteColor(animationName);
		var noteColorKey = (affectedbycolor && noteColor != null ? Std.string(noteColor) : "default") + "_" + noteSaturation + "_" + noteBrightness;

		if (!ColorSwap.colorSwapCache.exists(noteColorKey))
			ColorSwap.colorSwapCache.set(noteColorKey, new ColorSwap());

		colorSwap = ColorSwap.colorSwapCache.get(noteColorKey);

		var useShader:Bool = affectedbycolor || noteSaturation != 0 || noteBrightness != 0;

		if (useShader)
			shader = colorSwap.shader;
		else
			shader = null;

		if (colorSwap != null) {
			if (affectedbycolor && noteColor != null) {
				colorSwap.r = noteColor[0];
				colorSwap.g = noteColor[1];
				colorSwap.b = noteColor[2];
			} else {
				colorSwap.r = 255;
				colorSwap.g = 0;
				colorSwap.b = 0;
			}

			colorSwap.saturation = noteSaturation;
			colorSwap.brightness = noteBrightness;
		}
	}
	public var correctionOffset:Float = 0;
	@:allow(states.PlayState)
	private var _cachedFrame:Int = -1;

	public inline function calculateY(myStrum:StrumNote):Void {
		var strumY:Float = myStrum.y;
		var posMath:Float = 0.45 * (Conductor.songPosition - strumTime) * FlxMath.roundDecimal(speed, 2);

		if (!getDownscrollBool()) {
			y = strumY - posMath;
			return;
		}

		y = strumY + correctionOffset + posMath;

		if (isSustainNote)
			y -= (frameHeight * scale.y) - Note.swagWidth;
	}

	override function update(elapsed:Float) {
		super.update(elapsed);

		angle = modAngle + localAngle;
		calculateCanBeHit();

		if (!inEditor && tooLate && alpha > 0.3)
			alpha = 0.3;
	}

	override function destroy()
	{
		prevNote = null;
		sustains = null;
		characters = null;
		song = null;
		sustainClipRect = null;
		#if MODCHARTING_TOOLS
		if (mesh != null)
		{
			mesh.destroy();
			mesh = null;
		}
		#end
		super.destroy();
	}

	public function calculateCanBeHit() {
		var ps = PlayState.instance;
		if (ps != null && _cachedFrame == ps.noteUpdateFrame) return;
		if (ps != null) _cachedFrame = ps.noteUpdateFrame;

		if (mustPress) {
			if (shouldHit) {
				canBeHit = strumTime > Conductor.songPosition - Conductor.safeZoneOffset
					&& strumTime < Conductor.songPosition + Conductor.safeZoneOffset;
			} else {
				canBeHit = strumTime > Conductor.songPosition - Conductor.safeZoneOffset / 3
					&& strumTime < Conductor.songPosition + Conductor.safeZoneOffset * 0.2;
			}

			if (strumTime < Conductor.songPosition - Conductor.safeZoneOffset && !wasGoodHit)
				tooLate = true;
		} else {
			canBeHit = strumTime <= Conductor.songPosition;
		}
	}

	@:noCompletion
	override function set_clipRect(rect:FlxRect):FlxRect {
		clipRect = rect;
		if (frames != null) frame = frames.frames[animation.frameIndex];
		return rect;
	}

	@:noCompletion
	function set_speed(speed:Float):Float {
		if (Options.getData("useCustomScrollSpeed"))
			speed = Options.getData("customScrollSpeed") / PlayState.songMultiplier;

		if (isSustainNote && !inEditor && animation != null && !animation?.curAnim?.name?.endsWith('end')) {
			var ps = PlayState.instance;
			var uiSettings:Array<String> = ps != null ? ps.ui_settings : null;
			var maniaSize:Array<String> = ps != null ? ps.mania_size : null;

			var s0 = getConfigFloat(uiSettings, 0, 0.7);
			var s2 = getConfigFloat(uiSettings, 2, 1.0);
			var m3 = getConfigFloat(maniaSize, 3, 0.0);

			scale.y = s0 * (s2 - m3);
			scale.y *= Conductor.stepCrochet / 100 * SCALE_MULT * speed;

			updateHitbox();
			centerOffsets();
		}

		return this.speed = speed;
	}
}

typedef NoteType = {
	var shouldHit:Bool;
	var hitDamage:Float;
	var missDamage:Float;
}

typedef StrumJson = {
	var affectedbycolor:Bool;
}

typedef JsonData = {
	var values:Array<StrumJson>;
}