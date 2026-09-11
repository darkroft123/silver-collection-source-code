package system;

import openfl.display.BitmapData;
import openfl.media.Sound;
import openfl.text.Font;
import openfl.utils.AssetCache;
import flixel.FlxG;
#if lime
import lime.utils.Assets as LimeAssets;
#end

class FunkinCache extends AssetCache {
	public static var instance:FunkinCache;

	public var bitmapData2:Map<String, BitmapData>;
	public var font2:Map<String, Font>;
	public var sound2:Map<String, Sound>;

	public function new() {
		super();
		bitmapData2 = new Map();
		font2 = new Map();
		sound2 = new Map();
		instance = this;
	}

	public static function init() {
		openfl.utils.Assets.cache = new FunkinCache();

		// FunkinCache es el ÚNICO dueño de los signals de transición
		FlxG.signals.preStateSwitch.add(function() {
			if (instance != null) {
				instance.moveToSecondLayer();
			}
			system.OptimizedAssets.prepareTransition();
		});

		FlxG.signals.postStateSwitch.add(function() {
			if (instance != null) {
				instance.clearSecondLayer();
			}
			system.OptimizedAssets.clearUnusedTransitionCaches();
		});
	}

	public function moveToSecondLayer() {
		bitmapData2 = bitmapData;
		font2 = font;
		sound2 = sound;
		bitmapData = new Map();
		font = new Map();
		sound = new Map();
	}

	public function clearSecondLayer() {
		for (k => b in bitmapData2) {
			var graphic = FlxG.bitmap.get(k);
			if (graphic != null && (graphic.persist || graphic.useCount > 0)) {
				continue;
			}

			if (b != null && OptimizedAssets.isBitmapActive(b)) {
				continue;
			}

			FlxG.bitmap.removeByKey(k);
			#if lime
			LimeAssets.cache.image.remove(k);
			#end
			if (b != null) {
				try {
					b.dispose();
				} catch(e:Dynamic) {}
			}
		}
		for (k => f in font2) {
			#if lime
			LimeAssets.cache.font.remove(k);
			#end
		}
		for (k => s in sound2) {
			if (s != null && OptimizedAssets.isSoundActive(s)) {
				continue;
			}

			#if lime
			LimeAssets.cache.audio.remove(k);
			#end
			if (s != null) {
				s.close();
				@:privateAccess {
					if (s.__buffer != null) {
						try { s.__buffer.dispose(); } catch (e:Dynamic) {}
						s.__buffer = null;
					}
				}
			}
		}

		bitmapData2.clear();
		font2.clear();
		sound2.clear();
	}

	public override function getBitmapData(id:String):BitmapData {
		var s = bitmapData.get(id);
		if (s != null)
			return s;
		var s2 = bitmapData2.get(id);
		if (s2 != null) {
			bitmapData2.remove(id);
			bitmapData.set(id, s2);
		}
		return s2;
	}

	public override function getFont(id:String):Font {
		var s = font.get(id);
		if (s != null)
			return s;
		var s2 = font2.get(id);
		if (s2 != null) {
			font2.remove(id);
			font.set(id, s2);
		}
		return s2;
	}

	public override function getSound(id:String):Sound {
		var s = sound.get(id);
		if (s != null)
			return s;
		var s2 = sound2.get(id);
		if (s2 != null) {
			sound2.remove(id);
			sound.set(id, s2);
		}
		return s2;
	}

	public override function hasBitmapData(id:String):Bool {
		return bitmapData.exists(id) || bitmapData2.exists(id);
	}

	public override function hasFont(id:String):Bool {
		return font.exists(id) || font2.exists(id);
	}

	public override function hasSound(id:String):Bool {
		return sound.exists(id) || sound2.exists(id);
	}

	public override function removeBitmapData(id:String):Bool {
		#if lime
		LimeAssets.cache.image.remove(id);
		#end
		return bitmapData.remove(id) || bitmapData2.remove(id);
	}

	public override function removeFont(id:String):Bool {
		#if lime
		LimeAssets.cache.font.remove(id);
		#end
		return font.remove(id) || font2.remove(id);
	}

	public override function removeSound(id:String):Bool {
		#if lime
		LimeAssets.cache.audio.remove(id);
		#end
		return sound.remove(id) || sound2.remove(id);
	}
}
