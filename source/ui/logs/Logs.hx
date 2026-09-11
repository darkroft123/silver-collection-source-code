package ui.logs;

import flixel.system.debug.log.LogStyle;
import openfl.text.TextField;
import lime.app.Application;
import openfl.events.Event;
import flixel.util.FlxColor;
import flixel.FlxG;
import openfl.display.Bitmap;
import openfl.display.Sprite;
import openfl.display.BitmapData;

class Logs extends Sprite {
	public var logs:Array<String> = [];
	public var bg:Bitmap;
	public var logText:LogText;

	public static var instance:Logs = null;

	public static var errors(default, null) = 0;

	public var texts:Map<PrintType, LogPrint> = [
		PrintType.LOG => new LogPrint("LOG", FlxColor.CYAN),
		PrintType.WARNING => new LogPrint("WARNING", FlxColor.YELLOW),
		PrintType.ERROR => new LogPrint("ERROR", FlxColor.RED),
		PrintType.DEBUG => new LogPrint("DEBUG", FlxColor.LIME),
	];

	public function new() {
		super();

		instance = this;

		bg = new Bitmap(new BitmapData(FlxG.width, FlxG.height, true, FlxColor.BLACK));
		bg.alpha = 0.5;
		addChild(bg);

		logText = new LogText(0, 60, {width: FlxG.width - 20, height: FlxG.height - 34}, "", 15, LEFT);
		addChild(logText);

		addEventListener(Event.ENTER_FRAME, onFrameUpdate);
		FlxG.stage.window.onResize.add(onStageResized);
	}

	public var logEntries:Array<{text:String, color:Int}> = [];

	public function onFrameUpdate(_):Void {
		if (!Options.getData("developer"))
			return;

		if (FlxG.keys.justPressed.F3)
			visible = !visible;
		else if (FlxG.keys.justPressed.F4) {
			logs = [];
			logEntries = [];
			logText.text = '';
			errors = 0;
		}
	}

	private function onStageResized(w:Int, h:Int):Void {
		bg.width = Application.current.window.width;
		bg.height = Application.current.window.height;
		logText.height = Application.current.window.height - 94;
	}

	public static inline function log(message:Dynamic) {
		if (Logs.instance != null)
			Logs.instance.addLog(message, PrintType.LOG);
	}

	public static inline function debug(message:Dynamic) {
		if (Logs.instance != null)
			Logs.instance.addLog(message, PrintType.DEBUG);
	}

	public static inline function warn(message:Dynamic) {
		if (Logs.instance != null)
			Logs.instance.addLog(message, PrintType.WARNING);
	}

	public static inline function error(message:Dynamic) {
		if (Logs.instance != null)
			Logs.instance.addLog(message, PrintType.ERROR);
		errors ++;
		if (LogStyle.ERROR.throwException) {
			throw message;
		}
	}

	public function cleanupListeners():Void {
		removeEventListener(Event.ENTER_FRAME, onFrameUpdate);
		if (FlxG.stage != null && FlxG.stage.window != null)
			FlxG.stage.window.onResize.remove(onStageResized);
	}

	public function addLog(message:String, ?logType:PrintType) {
		if (logText == null || message == null)
			return;

		var info:LogPrint = texts.get(logType);
		var prefix = (info != null ? info.text + " " : "");
		var color = info != null ? info.color : FlxColor.WHITE;
		var entryText = prefix + message;

		logs.push(entryText);
		if (logs.length > 45)
			logs.shift();

		logEntries.push({text: entryText, color: color});
		if (logEntries.length > 45)
			logEntries.shift();

		var sb = new StringBuf();
		var colorThese:Array<Array<Int>> = [];
		var curPos = 0;

		for (entry in logEntries) {
			var lineLen = entry.text.length;
			colorThese.push([curPos, curPos + lineLen, entry.color]);
			sb.add(entry.text);
			sb.add("\n");
			curPos += lineLen + 1;
		}

		logText.text = sb.toString();

		for (c in colorThese)
			logText.setTextFormat(new LogTextFormat(c[2], 15), c[0], c[1]);

		logText.defaultTextFormat.align = LEFT;
		if (logText != null)
			logText.scrollV = Std.int(logText.maxScrollV);
	}
}
