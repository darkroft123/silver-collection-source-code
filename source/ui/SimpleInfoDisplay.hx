package ui;

import flixel.FlxG;
import flixel.math.FlxMath;
import openfl.Lib;
import openfl.display.Sprite;
import openfl.events.Event;
import openfl.text.TextField;
import openfl.text.TextFieldAutoSize;
import openfl.text.TextFormat;
import openfl.utils.Assets;
import external.memory.Memory;
#if cpp
import cpp.vm.Gc;
#end
import ui.logs.Logs;
import utilities.CoolUtil;
import utilities.Options;
import macros.GithubCommitHash;

using StringTools;

/**
 * Modern info and framerate display.
 * Features bold FPS with baseline-aligned 'FPS' label,
 * real-time GC/RSS memory indicators, engine version and git hash,
 * with full support for compact/small sizes and 100% transparent background.
 */
class SimpleInfoDisplay extends Sprite {

    public var infoDisplayed:Array<Bool> = [false, false, false, false, false, false];
    public var framerate:Int = 0;
    public var version:String = CoolUtil.getCurrentVersion();
    public var discordUserName:String = "";

    // Support for compact/small sizes
    public var fpsSize:Int = 16;
    public var smallSize:Int = 10;

    // Line 1: FPS Counter
    public var fpsGroup:Sprite;
    public var fpsNum:TextField;
    public var fpsLabel:TextField;
    public var lastFPS:Float = 60.0;
    private var times:Array<Float> = [];
    private var lastFpsUpdateTime:Float = 0;

    // Line 2: Memory Counter
    public var memoryGroup:Sprite;
    public var memoryText:TextField;
    public var memoryPeakText:TextField;

    // Line 3: Build & Commit
    public var buildGroup:Sprite;
    public var versionText:TextField;
    public var commitText:TextField;

    // Line 4: Logs
    public var logsText:TextField;

    // Formatting & Font
    private var _fontName:String = "_sans";
    private var _textColor:Int = 0xFFFFFF;
    private var tfFps:TextFormat;
    private var tfSmall:TextFormat;

    public var textColor(get, set):Int;
    private inline function get_textColor():Int return _textColor;
    private function set_textColor(value:Int):Int {
        _textColor = value;
        reloadFormats();
        return value;
    }

    public var defaultTextFormat(get, set):TextFormat;
    private function get_defaultTextFormat():TextFormat {
        return new TextFormat(_fontName, smallSize, _textColor);
    }
    private function set_defaultTextFormat(value:TextFormat):TextFormat {
        if (value != null) {
            if (value.font != null) _fontName = value.font;
            if (value.color != null) _textColor = value.color;
            if (value.size != null && value.size > 0) {
                smallSize = value.size;
                fpsSize = Math.round(value.size * 1.6);
            }
            reloadFormats();
        }
        return value;
    }

    /**
     * Changes display font sizes dynamically (supports small / compact sizes).
     */
    public function setSizes(fps:Int, small:Int):Void {
        fpsSize = fps;
        smallSize = small;
        reloadFormats();
    }

    @:isVar public var text(get, set):String;
    private function get_text():String {
        var sb = new StringBuf();
        if (infoDisplayed[0]) sb.add(fpsNum.text + fpsLabel.text + "\n");
        if (infoDisplayed[1]) sb.add(memoryText.text + memoryPeakText.text + "\n");
        if (infoDisplayed[2]) sb.add(versionText.text + commitText.text + "\n");
        return sb.toString();
    }
    private function set_text(v:String):String {
        return v;
    }

    public function setTextFormat(format:TextFormat, beginIndex:Int = -1, endIndex:Int = -1):Void {
        // Compatibility stub for external callers
    }

    public static function getGcHeapUsage():Float {
        #if cpp
        return Gc.memInfo64(Gc.MEM_INFO_USAGE);
        #else
        return 0;
        #end
    }

    public static function formatMemory(bytes:Float):String {
        var rSize:Float = bytes;
        var label:Int = 0;
        var labels = ["B", "KB", "MB", "GB", "TB"];
        while (rSize >= 1024 && label < labels.length - 1) {
            label++;
            rSize /= 1024;
        }
        if (label <= 0) return Std.int(rSize) + " B";
        var decimal = Std.int((rSize % 1) * 100);
        var decStr = (decimal < 10 ? "0" : "") + decimal;
        return Std.int(rSize) + "." + decStr + " " + labels[label];
    }

    private static function resolveFont(?font:String):String {
        if (font != null && font != "" && font != "_sans") {
            return font;
        }
        try {
            if (Assets.exists(Paths.font("consola.ttf"))) {
                return Assets.getFont(Paths.font("consola.ttf")).fontName;
            }
        } catch (e:Dynamic) {}
        #if windows
        var winConsolas = Sys.getEnv("windir") + "\\Fonts\\consola.ttf";
        if (sys.FileSystem.exists(winConsolas)) {
            return winConsolas;
        }
        #end
        return "_sans";
    }

    public function new(x:Float = 10, y:Float = 10, color:Int = 0xFFFFFF, ?font:String) {
        super();

        this.x = x;
        this.y = y;
        this._textColor = color;
        this._fontName = resolveFont(font);

        // Pre-fill history with current target framerate so reading is stable immediately
        var initialFps:Float = (FlxG.stage != null) ? FlxG.stage.frameRate : ((Lib.current.stage != null) ? Lib.current.stage.frameRate : 60.0);
        lastFPS = initialFps;
        framerate = Math.round(initialFps);
        var now = Lib.getTimer();
        var safeFps = (initialFps > 0) ? initialFps : 60.0;
        var step = 1000.0 / safeFps;
        var t = now - 1000.0;
        while (t < now) {
            times.push(t);
            t += step;
        }

        // Line 1: FPS Counter (bold number + baseline-aligned label)
        fpsGroup = new Sprite();
        fpsNum = createTextField(fpsSize, _textColor, 1.0, true);
        fpsLabel = createTextField(smallSize, _textColor, 1.0, false);

        fpsNum.text = Std.string(framerate);
        fpsLabel.text = " FPS";

        fpsGroup.addChild(fpsNum);
        fpsGroup.addChild(fpsLabel);
        addChild(fpsGroup);

        // Line 2: Memory Counter (GC heap + 0.5 alpha OS working set)
        memoryGroup = new Sprite();
        memoryText = createTextField(smallSize, _textColor, 1.0, false);
        memoryPeakText = createTextField(smallSize, _textColor, 0.5, false);

        memoryText.text = "0 MB";
        memoryPeakText.text = " | 0 MB";

        memoryGroup.addChild(memoryText);
        memoryGroup.addChild(memoryPeakText);
        addChild(memoryGroup);

        // Line 3: Build & Commit
        buildGroup = new Sprite();
        versionText = createTextField(smallSize, _textColor, 1.0, false);
        commitText = createTextField(smallSize, _textColor, 0.5, false);

        versionText.text = "Silver Collection";
        commitText.text = "";

        buildGroup.addChild(versionText);
        buildGroup.addChild(commitText);
        addChild(buildGroup);

        // Line 4: Logs
        logsText = createTextField(smallSize, _textColor, 0.6, false);
        logsText.visible = false;
        addChild(logsText);

        reloadFormats();
        addEventListener(Event.ENTER_FRAME, onEnterFrame);
    }

    private function createTextField(size:Int, color:Int, alphaVal:Float = 1.0, bold:Bool = false):TextField {
        var tf = new TextField();
        tf.autoSize = TextFieldAutoSize.LEFT;
        tf.multiline = false;
        tf.wordWrap = false;
        tf.selectable = false;
        tf.defaultTextFormat = new TextFormat(_fontName, size, color, bold);
        tf.alpha = alphaVal;
        return tf;
    }

    public function reloadFormats():Void {
        tfFps = new TextFormat(_fontName, fpsSize, _textColor, true);
        tfSmall = new TextFormat(_fontName, smallSize, _textColor, false);

        if (fpsNum != null) {
            fpsNum.defaultTextFormat = tfFps;
            fpsNum.setTextFormat(tfFps);
        }

        for (tf in [fpsLabel, memoryText, memoryPeakText, versionText, commitText, logsText]) {
            if (tf != null) {
                tf.defaultTextFormat = tfSmall;
                tf.setTextFormat(tfSmall);
            }
        }

        if (memoryPeakText != null) memoryPeakText.alpha = 0.5;
        if (commitText != null) commitText.alpha = 0.5;
        if (logsText != null) logsText.alpha = 0.6;
    }

    private function onEnterFrame(e:Event):Void {
        updateDisplay();
    }

    public function update():Void {
        updateDisplay();
    }

    public function updateDisplay():Void {
        if (!visible || alpha < 0.05) return;

        var now:Float = Lib.getTimer();
        times.push(now);

        while (times.length > 0 && times[0] < now - 1000) {
            times.shift();
        }

        var currentCount:Int = times.length;
        var shouldUpdateNumbers:Bool = (now - lastFpsUpdateTime >= 100);

        // Smooth text update every 100ms (10 times a sec) or on count change
        if (shouldUpdateNumbers) {
            lastFpsUpdateTime = now;
            framerate = currentCount;
            lastFPS = currentCount;
            fpsNum.text = Std.string(framerate);
            fpsLabel.text = " FPS";
        }

        var currentY:Float = 0;

        // --- Line 1: FPS Counter ---
        var showFps = infoDisplayed[0];
        fpsGroup.visible = showFps;
        if (showFps) {
            fpsNum.x = 0;
            fpsNum.y = 0;

            fpsLabel.x = fpsNum.x + fpsNum.width;
            fpsLabel.y = (fpsNum.y + fpsNum.height) - fpsLabel.height;

            fpsGroup.y = currentY;
            currentY += fpsNum.height;
        }

        // --- Line 2: Memory Counter ---
        var showMem = infoDisplayed[1];
        memoryGroup.visible = showMem;
        if (showMem) {
            if (shouldUpdateNumbers) {
                var gcMem = getGcHeapUsage();
                var osMem = Memory.getCurrentUsage();

                memoryText.text = formatMemory(gcMem);
                memoryPeakText.text = ' | ' + formatMemory(osMem);
            }

            memoryText.x = 0;
            memoryText.y = 0;

            memoryPeakText.x = memoryText.x + memoryText.width;
            memoryPeakText.y = 0;

            memoryGroup.y = currentY;
            currentY += memoryText.height;
        }

        // --- Line 3: Build & Commit ---
        var showVers = infoDisplayed[2];
        var showCommit = infoDisplayed[4];
        buildGroup.visible = (showVers || showCommit);

        if (buildGroup.visible) {
            versionText.visible = showVers;
            commitText.visible = showCommit;

            var curX:Float = 0;
            if (showVers) {
                var vStr = version != null ? version : "";
                var curVerRaw = CoolUtil.getCurrentVersion().toLowerCase().replace("v", "").trim();
                // Never show bogus update notice if version is the same
                if (vStr.toLowerCase().contains('update avaliable ($curVerRaw)') || vStr.toLowerCase().contains('update avaliable (v$curVerRaw)')) {
                    vStr = CoolUtil.getCurrentVersion();
                }
                if (vStr.startsWith(" -")) vStr = vStr.substring(2).trim();
                if (vStr.startsWith("-")) vStr = vStr.substring(1).trim();
                var cleanV = (vStr.toLowerCase().startsWith("v")) ? "V" + vStr.substring(1) : vStr;
                versionText.text = "Silver Collection - " + cleanV;
                versionText.x = curX;
                versionText.y = 0;
                curX += versionText.width;
            }

            if (showCommit) {
                var rawHash = GithubCommitHash.getGitCommitHash();
                var hash = (rawHash != null && rawHash.length > 7) ? rawHash.substring(0, 7) : (rawHash != null ? rawHash : "");
                if (showVers) {
                    commitText.text = ' (' + hash + ')';
                    commitText.x = curX;
                    commitText.y = 0;
                    curX += commitText.width;
                } else {
                    commitText.text = 'Commit (' + hash + ')';
                    commitText.x = 0;
                    commitText.y = 0;
                    curX = commitText.width;
                }
            }

            buildGroup.y = currentY;
            var lineH = showVers ? versionText.height : commitText.height;
            currentY += lineH;
        }

        // --- Line 4: Logs / Errors ---
        var showLogs = infoDisplayed[3];
        var hasLogs = (Main.logsOverlay != null && Main.logsOverlay.logs != null && Main.logsOverlay.logs.length > 0) || Logs.errors > 0;
        logsText.visible = showLogs && hasLogs;
        if (logsText.visible) {
            var logCount = (Main.logsOverlay != null && Main.logsOverlay.logs != null) ? Main.logsOverlay.logs.length : 0;
            var logInfo = "";
            if (logCount > 0) logInfo += '${logCount} traced lines';
            if (Logs.errors > 0) {
                if (logInfo.length > 0) logInfo += " | ";
                logInfo += '${Logs.errors} errors';
            }
            if (logCount > 0) logInfo += ". F3 to view.";
            logsText.text = logInfo;
            logsText.x = 0;
            logsText.y = currentY;

            currentY += logsText.height;
        }
    }
}
