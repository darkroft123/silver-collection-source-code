package system;

import lime.graphics.Image;
import lime.graphics.cairo.CairoImageSurface;
import openfl.display.BitmapData;
import openfl.geom.Rectangle;
import flixel.FlxG;

class OptimizedBitmapData extends BitmapData {
	static var allInstances:Array<OptimizedBitmapData> = [];
	static var MAX_INSTANCES:Int = 512;

	@SuppressWarnings("checkstyle:Dynamic")
	@:noCompletion private override function __fromImage(image:#if lime Image #else Dynamic #end):Void
	{
		#if lime
		if (image != null && image.buffer != null)
		{
			this.image = image;

			width = image.width;
			height = image.height;
			rect = new Rectangle(0, 0, image.width, image.height);

			__textureWidth = width;
			__textureHeight = height;

			#if sys
			image.format = BGRA32;
			image.premultiplied = true;
			#end

			__isValid = true;
			readable = true;

			// Solo subir a GPU si Context3D está disponible y no excedemos el límite
			if (FlxG.stage.context3D != null && allInstances.length < MAX_INSTANCES)
			{
				lock();
				getTexture(FlxG.stage.context3D);
				getSurface();
			}

			allInstances.push(this);
		}
		#end
	}

	public function releaseCPUData():Bool
	{
		if (image != null)
		{
			this.image = null;
			readable = false;
			return true;
		}
		return false;
	}

	public static function releaseAllCPUData():Void
	{
		var freedBytes:Int = 0;
		var i = allInstances.length;
		while (i-- > 0)
		{
			var inst = allInstances[i];
			if (inst != null && inst.image != null)
			{
				freedBytes += inst.width * inst.height * 4;
				inst.releaseCPUData();
			}
		}
		allInstances.resize(0);

		if (freedBytes > 0)
			trace('OptimizedBitmapData: Released CPU data (~${Std.int(freedBytes / 1024 / 1024 * 10) / 10}MB freed)');
	}

	@SuppressWarnings("checkstyle:Dynamic")
	@:dox(hide) public override function getSurface():#if lime CairoImageSurface #else Dynamic #end
	{
		#if lime
		if (__surface == null)
		{
			__surface = CairoImageSurface.fromImage(image);
		}

		return __surface;
		#else
		return null;
		#end
	}

	public override function clone():BitmapData
	{
		#if lime
		if (image == null)
		{
			var copy = new BitmapData(width, height, transparent, 0x00000000);
			return copy;
		}
		#end
		return super.clone();
	}

	public override function dispose():Void
	{
		allInstances.remove(this);
		image = null;
		super.dispose();
	}
}
