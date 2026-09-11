package utilities;

import flixel.FlxG;
import openfl.events.Event;

class MusicTransition {
	static var _id:Int = 0;
	static var _currentPath:String = null;
	static var _normalVolume:Float = 0.7;
	static var _bgMuted:Bool = false;

	static final BG_VOLUME:Float = 0.35;
	static final FADE_OUT_DURATION:Float = 0.6;
	static final FADE_IN_DURATION:Float = 0.4;

	static var _initialized:Bool = false;

	public static function init():Void {
		if (_initialized) return;
		_initialized = true;

		FlxG.stage.window.onFocusIn.add(onFocus);
		FlxG.stage.window.onFocusOut.add(onFocusOut);
	}

	static function onFocusOut():Void {
		if (_bgMuted) return;
		_bgMuted = true;

		var music = FlxG.sound.music;
		if (music != null && music.active && music.volume > 0.01) {
			_normalVolume = music.volume;
			music.fadeOut(FADE_OUT_DURATION, _normalVolume * BG_VOLUME, null);
		}
	}

	static function onFocus():Void {
		if (!_bgMuted) return;
		_bgMuted = false;

		var music = FlxG.sound.music;
		if (music != null && music.active) {
			music.fadeIn(FADE_IN_DURATION, music.volume, _normalVolume);
		}
	}

	public static function to(path:String, volume:Float = 0.7, loop:Bool = false, duration:Float = 0.5):Void {
		_normalVolume = volume;

		var music = FlxG.sound.music;

		if (music != null && music.active && _currentPath == path) {
			var target = _bgMuted ? volume * BG_VOLUME : volume;
			if (music.volume != target)
				music.fadeIn(duration, music.volume, target);
			return;
		}

		var id = ++_id;
		_currentPath = path;

		if (music != null && music.active && music.volume > 0.01) {
			music.fadeOut(duration, 0, function(_) {
				if (id != _id) return;
				FlxG.sound.playMusic(path, 0, loop);
				var m = FlxG.sound.music;
				if (m != null) {
					var target = _bgMuted ? volume * BG_VOLUME : volume;
					m.fadeIn(duration, 0, target);
				}
			});
		} else {
			FlxG.sound.playMusic(path, 0, loop);
			var m = FlxG.sound.music;
			if (m != null) {
				var target = _bgMuted ? volume * BG_VOLUME : volume;
				m.fadeIn(duration, 0, target);
			}
		}
	}
}
