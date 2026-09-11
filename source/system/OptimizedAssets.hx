package system;

import flixel.graphics.frames.FlxAtlasFrames;
import flixel.graphics.FlxGraphic;
import flixel.sound.FlxSound;
import openfl.display.BitmapData;
import openfl.media.Sound;
import flixel.FlxG;
import openfl.utils.Assets as OpenFlAssets;

class OptimizedAssets {
	public static var graphicCache:Map<String, FlxGraphic> = new Map();
	public static var atlasCache:Map<String, FlxAtlasFrames> = new Map();
	public static var soundCache:Map<String, Sound> = new Map();

	// Caché secundaria para transición de estados
	public static var graphicCache2:Map<String, FlxGraphic> = new Map();
	public static var atlasCache2:Map<String, FlxAtlasFrames> = new Map();
	public static var soundCache2:Map<String, Sound> = new Map();

	// Sets para lookup O(1) en vez de búsqueda lineal
	static var activeBitmaps:haxe.ds.ObjectMap<BitmapData, Bool> = new haxe.ds.ObjectMap();
	static var activeSounds:haxe.ds.ObjectMap<Sound, Bool> = new haxe.ds.ObjectMap();

	public static function init():Void {
		// Solo registrar una vez - OptimizedAssets maneja todo
	}

	/** Sincroniza un parent graphic desde cache2 a cache, evitando que sea destruido. */
	static function syncParentGraphicToPrimary(parentGraphic:FlxGraphic):Void {
		if (parentGraphic == null || parentGraphic.key == null) return;
		var pKey = parentGraphic.key;
		if (graphicCache2.exists(pKey)) {
			graphicCache2.remove(pKey);
			graphicCache.set(pKey, parentGraphic);
		}
		if (system.FunkinCache.instance != null) {
			system.FunkinCache.instance.bitmapData2.remove(pKey);
			if (parentGraphic.bitmap != null) {
				system.FunkinCache.instance.bitmapData.set(pKey, parentGraphic.bitmap);
			}
		}
	}

	/** Registra un bitmap como activo en el Set para lookup O(1). */
	static function trackActiveBitmap(bitmap:BitmapData):Void {
		if (bitmap != null) activeBitmaps.set(bitmap, true);
	}

	/** Desregistra un bitmap del Set de activos. */
	static function untrackActiveBitmap(bitmap:BitmapData):Void {
		if (bitmap != null) activeBitmaps.remove(bitmap);
	}

	/** Registra un sonido como activo en el Set para lookup O(1). */
	static function trackActiveSound(sound:Sound):Void {
		if (sound != null) activeSounds.set(sound, true);
	}

	/** Desregistra un sonido del Set de activos. */
	static function untrackActiveSound(sound:Sound):Void {
		if (sound != null) activeSounds.remove(sound);
	}

	private static function isSoundPersistent(sound:Sound):Bool {
		if (sound == null) return false;
		@:privateAccess {
			if (FlxG.sound.music != null && FlxG.sound.music.persist && FlxG.sound.music._sound == sound) {
				return true;
			}
			for (fs in FlxG.sound.list.members) {
				if (fs != null && fs.persist && fs._sound == sound) {
					return true;
				}
			}
		}
		return false;
	}

	public static function prepareTransition():Void {
		// Mover gráficos activos (excepto los persistentes o en uso)
		var tempGraphicCache:Map<String, FlxGraphic> = new Map();
		for (key => val in graphicCache) {
			if (val != null && (val.persist || val.useCount > 0)) {
				tempGraphicCache.set(key, val);
			} else {
				graphicCache2.set(key, val);
			}
		}
		graphicCache = tempGraphicCache;

		// Mover atlas activos (dependerán de su gráfico de textura)
		for (key => val in atlasCache) {
			atlasCache2.set(key, val);
		}
		atlasCache.clear();

		// Mover sonidos activos (excepto los persistentes)
		var tempSoundCache:Map<String, Sound> = new Map();
		for (key => val in soundCache) {
			if (val != null && isSoundPersistent(val)) {
				tempSoundCache.set(key, val);
			} else {
				soundCache2.set(key, val);
			}
		}
		soundCache = tempSoundCache;
	}

	public static function clearUnusedTransitionCaches():Void {
		// Limpiar gráficos no reutilizados (excepto persistentes o en uso)
		var graphicKeys = [for (k in graphicCache2.keys()) k];
		for (key in graphicKeys) {
			var graphic = graphicCache2.get(key);
			if (graphic != null) {
				if (graphic.persist || graphic.useCount > 0) {
					graphicCache2.remove(key);
					graphicCache.set(key, graphic);
					continue;
				}
				FlxG.bitmap.remove(graphic);
				graphic.destroy();
				graphicCache2.remove(key);
			}
		}
		graphicCache2.clear();

		// Limpiar atlases no reutilizados (excepto si sus gráficos padre están activos)
		var atlasKeys = [for (k in atlasCache2.keys()) k];
		for (key in atlasKeys) {
			var atlas = atlasCache2.get(key);
			if (atlas != null) {
				if (atlas.parent != null && (atlas.parent.persist || atlas.parent.useCount > 0)) {
					atlasCache2.remove(key);
					atlasCache.set(key, atlas);

					// Sincronizar el parent graphic de este atlas para evitar que sea destruido
					var parentGraphic = atlas.parent;
					if (parentGraphic != null && parentGraphic.key != null) {
						var pKey = parentGraphic.key;
						if (graphicCache2.exists(pKey)) {
							graphicCache2.remove(pKey);
							graphicCache.set(pKey, parentGraphic);
						}
					}
					continue;
				}
				atlas.destroy();
				atlasCache2.remove(key);
			}
		}
		atlasCache2.clear();

		// Limpiar sonidos no reutilizados (excepto persistentes)
		var soundKeys = [for (k in soundCache2.keys()) k];
		for (key in soundKeys) {
			var snd = soundCache2.get(key);
			if (snd != null) {
				if (isSoundPersistent(snd)) {
					soundCache2.remove(key);
					soundCache.set(key, snd);
					continue;
				}
				if (isSoundActive(snd)) {
					soundCache2.remove(key);
					soundCache.set(key, snd);
					continue;
				}
				snd.close();
				@:privateAccess {
					if (snd.__buffer != null) {
						try { snd.__buffer.dispose(); } catch (e:Dynamic) {}
						snd.__buffer = null;
					}
				}
				soundCache2.remove(key);
			}
		}
		soundCache2.clear();
	}

	public static function getGraphic(file:String, avoidGPU:Bool = false):FlxGraphic {
		if (graphicCache.exists(file)) {
			var cached = graphicCache.get(file);
			if (cached != null && !cached.isDestroyed && cached.bitmap != null && cached.bitmap.width > 0) {
				if (avoidGPU && Std.isOfType(cached.bitmap, OptimizedBitmapData)) {
					graphicCache.remove(file);
				} else {
					return cached;
				}
			} else {
				graphicCache.remove(file);
			}
		}

		// Buscar en la caché de transición (segunda capa)
		if (graphicCache2.exists(file)) {
			var cached = graphicCache2.get(file);
			if (cached != null && !cached.isDestroyed && cached.bitmap != null && cached.bitmap.width > 0) {
				if (avoidGPU && Std.isOfType(cached.bitmap, OptimizedBitmapData)) {
					graphicCache2.remove(file);
				} else {
					cached.destroyOnNoUse = false;
					graphicCache2.remove(file);
					graphicCache.set(file, cached);
					if (system.FunkinCache.instance != null) {
						system.FunkinCache.instance.bitmapData2.remove(file);
						if (cached.bitmap != null) {
							system.FunkinCache.instance.bitmapData.set(file, cached.bitmap);
						}
					}
					return cached;
				}
			} else {
				graphicCache2.remove(file);
			}
		}

		// Reusar gráfico de la caché de Flixel si ya está cargado (evita duplicados)
		var existing = FlxG.bitmap.get(file);
		if (existing != null && !existing.isDestroyed && existing.bitmap != null && existing.bitmap.width > 0) {
			if (avoidGPU && Std.isOfType(existing.bitmap, OptimizedBitmapData)) {
				// No usar bitmap GPU cuando se necesita CPU (updateFramePixels)
			} else {
				existing.destroyOnNoUse = false;
				if (graphicCache2.exists(file)) {
					graphicCache2.remove(file);
				}
				if (system.FunkinCache.instance != null) {
					system.FunkinCache.instance.bitmapData2.remove(file);
					system.FunkinCache.instance.bitmapData.set(file, existing.bitmap);
				}
				graphicCache.set(file, existing);
				return existing;
			}
		}

		var bitmap:BitmapData = null;
		if (!avoidGPU) {
			try {
				var image = lime.utils.Assets.getImage(file, false);
				if (image != null) {
					bitmap = new system.OptimizedBitmapData(0, 0, true, 0);
					@:privateAccess bitmap.__fromImage(image);
				}
			} catch (e:Dynamic) {
				trace("OptimizedAssets: ERROR preloading GPU texture for: " + file + " - Error: " + e);
			}
		}

		if (bitmap == null) {
			bitmap = OpenFlAssets.getBitmapData(file);
		}

		if (bitmap == null) return null;

		var graphic:FlxGraphic = FlxGraphic.fromBitmapData(bitmap, false, file, true);
		graphic.destroyOnNoUse = false;
		graphicCache.set(file, graphic);
		return graphic;
	}

	public static function getSparrowAtlas(imageFile:String, xmlFile:String, avoidGPU:Bool = true):FlxAtlasFrames {
		var cacheKey = 'sparrow_${imageFile}_${xmlFile}_${avoidGPU}';
		if (atlasCache.exists(cacheKey)) {
			var cached = atlasCache.get(cacheKey);
			if (cached != null && cached.parent != null && !cached.parent.isDestroyed) {
				if (atlasCache2.exists(cacheKey)) atlasCache2.remove(cacheKey);
				syncParentGraphicToPrimary(cached.parent);
				return cached;
			}
			atlasCache.remove(cacheKey);
		}

		if (atlasCache2.exists(cacheKey)) {
			var cached = atlasCache2.get(cacheKey);
			if (cached != null && cached.parent != null && !cached.parent.isDestroyed) {
				atlasCache2.remove(cacheKey);
				atlasCache.set(cacheKey, cached);
				syncParentGraphicToPrimary(cached.parent);
				return cached;
			}
			atlasCache2.remove(cacheKey);
		}

		var graphic = getGraphic(imageFile, avoidGPU);
		if (graphic == null) return null;

		var frames = FlxAtlasFrames.fromSparrow(graphic, xmlFile);
		atlasCache.set(cacheKey, frames);
		return frames;
	}

	public static function getPackerAtlas(imageFile:String, txtFile:String, avoidGPU:Bool = true):FlxAtlasFrames {
		var cacheKey = 'packer_${imageFile}_${txtFile}_${avoidGPU}';
		if (atlasCache.exists(cacheKey)) {
			var cached = atlasCache.get(cacheKey);
			if (cached != null && cached.parent != null && !cached.parent.isDestroyed) {
				if (atlasCache2.exists(cacheKey)) atlasCache2.remove(cacheKey);
				syncParentGraphicToPrimary(cached.parent);
				return cached;
			}
			atlasCache.remove(cacheKey);
		}

		if (atlasCache2.exists(cacheKey)) {
			var cached = atlasCache2.get(cacheKey);
			if (cached != null && cached.parent != null && !cached.parent.isDestroyed) {
				atlasCache2.remove(cacheKey);
				atlasCache.set(cacheKey, cached);
				syncParentGraphicToPrimary(cached.parent);
				return cached;
			}
			atlasCache2.remove(cacheKey);
		}

		var graphic = getGraphic(imageFile, avoidGPU);
		if (graphic == null) return null;

		var frames = FlxAtlasFrames.fromSpriteSheetPacker(graphic, txtFile);
		atlasCache.set(cacheKey, frames);
		return frames;
	}

	public static function getSound(file:String):Sound {
		if (soundCache.exists(file)) {
			var cached = soundCache.get(file);
			if (cached != null) return cached;
		}

		// Buscar en la caché de transición (segunda capa)
		if (soundCache2.exists(file)) {
			var cached = soundCache2.get(file);
			if (cached != null) {
				soundCache2.remove(file);
				soundCache.set(file, cached);

				// Sincronizar FunkinCache para evitar que cierre y elimine este sonido de la memoria
				if (system.FunkinCache.instance != null) {
					system.FunkinCache.instance.sound2.remove(file);
					system.FunkinCache.instance.sound.set(file, cached);
				}

				return cached;
			}
			soundCache2.remove(file);
		}

		var sound:Sound = OpenFlAssets.getSound(file);
		if (sound != null) {
			soundCache.set(file, sound);
		}
		return sound;
	}

	public static function clearCache():Void {
		graphicCache.clear();
		atlasCache.clear();
		for (key => snd in soundCache) {
			if (snd != null) {
				if (isSoundActive(snd)) continue;
				snd.close();
				@:privateAccess {
					if (snd.__buffer != null) {
						try { snd.__buffer.dispose(); } catch (e:Dynamic) {}
						snd.__buffer = null;
					}
				}
			}
		}
		soundCache.clear();
	}

	public static function isBitmapActive(bitmap:BitmapData):Bool {
		if (bitmap == null) return false;
		return activeBitmaps.exists(bitmap);
	}

	public static function isSoundActive(sound:Sound):Bool {
		if (sound == null) return false;
		if (activeSounds.exists(sound)) return true;

		if (FlxG.sound != null) {
			if (FlxG.sound.music != null) {
				@:privateAccess if (FlxG.sound.music._sound == sound) return true;
			}
			if (FlxG.sound.list != null) {
				for (snd in FlxG.sound.list.members) {
					@:privateAccess if (snd != null && snd._sound == sound) return true;
				}
			}
		}
		return false;
	}
}
