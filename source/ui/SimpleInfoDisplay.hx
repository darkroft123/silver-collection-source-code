package ui;

import macros.GithubCommitHash;
import flixel.util.FlxStringUtil;
import flixel.FlxG;
import openfl.utils.Assets;
import openfl.text.TextField;
import openfl.text.TextFormat;
import external.memory.Memory;
#if cpp
import cpp.vm.Gc;
#end
#if DISCORD_ALLOWED
import utilities.DiscordClient;
#end
import ui.logs.Logs;
import utilities.DevList;

class SimpleInfoDisplay extends TextField {

    public var infoDisplayed:Array<Bool> = [false, false, false, false, false, false];
    public var framerate:Int = 0;
    private var framerateTimer:Float = 0.0;
    private var framesCounted:Int = 0;

    public var version:String = CoolUtil.getCurrentVersion();
    public var discordUserName:String = "";

    public var fpsSize:Int = 18;
    public var smallSize:Int = 10;

    public static function getGcHeapUsage():Float {
        #if cpp
        return Gc.memInfo64(Gc.MEM_INFO_USAGE);
        #else
        return 0;
        #end
    }

    var tfFps:TextFormat;
    var tfSmallWhite:TextFormat;
    var tfSmallGray:TextFormat;
    var tfSmallGc:TextFormat;
    var cachedRoleFormats:Map<Int, TextFormat> = new Map();

    public function new(x:Float = 10, y:Float = 10, color:Int = 0xFFFFFF, ?font:String) {
        super();

        this.x = x;
        this.y = y;
        selectable = false;

        var fontName = font ?? Assets.getFont(Paths.font("consola.ttf")).fontName;
        defaultTextFormat = new TextFormat(fontName, smallSize, color);

        tfFps = new TextFormat(fontName, fpsSize, 0xFFFFFF);
        tfSmallWhite = new TextFormat(fontName, smallSize, 0xFFFFFF);
        tfSmallGray = new TextFormat(fontName, smallSize, 0xAAAAAA);
        tfSmallGc = new TextFormat(fontName, smallSize, 0x88CCFF);

        FlxG.signals.postDraw.add(update);

        width = FlxG.width;
        height = FlxG.height;
    }

    public function update():Void {

        framerateTimer += FlxG.elapsed;
        if (framerateTimer >= 1) {
            framerate = framesCounted;
            framesCounted = 0;
            framerateTimer = 0;
        }
        framesCounted++;

        if (!visible) return;

        var fpsStr = Std.string(framerate);
        var memUsed = "";
        var memPeak = "";
        var gcHeap = "";

        if (infoDisplayed[1]) {
            memUsed = FlxStringUtil.formatBytes(Memory.getCurrentUsage());
            memPeak = FlxStringUtil.formatBytes(Memory.getPeakUsage());
            gcHeap = FlxStringUtil.formatBytes(getGcHeapUsage());
        }

        text = "";

        if (infoDisplayed[0]) text += fpsStr + " FPS\n";
        if (infoDisplayed[1]) text += memUsed + " / " + memPeak + " (RSS)\n" + gcHeap + " (GC)\n";
        if (infoDisplayed[2]) text += "DC V3.5" + version + "\n";

        if (infoDisplayed[3] && (Main.logsOverlay.logs.length > 0 || Logs.errors > 0)) {
            var logInfo = "";
            if (Main.logsOverlay.logs.length > 0) logInfo += '${Main.logsOverlay.logs.length} traced lines';
            if (Logs.errors > 0) {
                if (logInfo.length > 0) logInfo += " | ";
                logInfo += '${Logs.errors} errors';
            }
            if (Main.logsOverlay.logs.length > 0) logInfo += ". F3 to view.";
            text += logInfo + "\n";
        }

        if (infoDisplayed[4]) {
            text += 'Commit (${GithubCommitHash.getGitCommitHash().substring(0,7)})\n';
        }

        if (infoDisplayed[5]) {
            var username = Options.isLogged() ? Options.currentUser : "";
            var start = text.length;

            if (username == null || username == "") {
                text += "NOT LOGGED\n";
            } else {
                var user = DevList.getByName(username);
                if (user != null) {
                    var role = user.roles.length > 0 ? user.roles[0].toUpperCase() : "USER";
                    text += '[${role}] ${username}\n';
                    var col:Int = user.color;
                    var fmt = cachedRoleFormats.get(col);
                    if (fmt == null) {
                        fmt = new TextFormat(defaultTextFormat.font, smallSize, col);
                        cachedRoleFormats.set(col, fmt);
                    }
                    setTextFormat(fmt, start, text.length);
                } else {
                    text += '[USER] ${username}\n';
                    setTextFormat(tfSmallWhite, start, text.length);
                }
            }
        }

        var fpsIndex = text.indexOf(fpsStr);
        if (fpsIndex != -1) {
            setTextFormat(tfFps, fpsIndex, fpsIndex + fpsStr.length);
            setTextFormat(tfSmallWhite, fpsIndex + fpsStr.length, fpsIndex + fpsStr.length + 4);
        }

        if (infoDisplayed[1]) {
            var memIndex = text.indexOf(memUsed);
            if (memIndex != -1) {
                setTextFormat(tfSmallWhite, memIndex, memIndex + memUsed.length);
                var grayStart = memIndex + memUsed.length;
                setTextFormat(tfSmallGray, grayStart, grayStart + 3 + memPeak.length);
            }
            var gcIndex = text.indexOf(gcHeap);
            if (gcIndex != -1) {
                setTextFormat(tfSmallGc, gcIndex, gcIndex + gcHeap.length);
            }
        }
    }
}