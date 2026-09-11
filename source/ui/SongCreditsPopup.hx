package ui;

import flixel.FlxG;
import flixel.FlxCamera;
import flixel.FlxSprite;
import flixel.group.FlxGroup;
import flixel.text.FlxText;
import flixel.text.FlxText.FlxTextBorderStyle;
import flixel.util.FlxColor;
import flixel.tweens.FlxTween;
import flixel.tweens.FlxEase;
import game.Conductor;
import game.CharacterPlayingAs;
import states.PlayState;
import shaders.ColorSwapHSV;

class SongCreditsPopup extends FlxGroup {
    public var killed:Bool = false;

    var cam:FlxCamera;
    var bg:FlxSprite;
    var title:FlxText;
    var lines:Array<FlxText> = [];

    var meta:Dynamic;

    var showedPopups:Bool = false;
    var cycling:Bool = false;

    var currentIndex:Int = 0;
    var timer:Float = 0;

    var popupTime:Float = 0;
    var popupTimeLoaded:Bool = false;

    var transitionSpeed:Float = 1;
    var waitTime:Float = 1.5;

    var baseX:Float = 0;
    var baseY:Float = 0;

    var cameraRemoved:Bool = false;

    // when playing as opponent, the credits are mirrored to the right side like everything else
    var isOpponentSide:Bool;

    public function new() {
        super();

        isOpponentSide = (PlayState.characterPlayingAs == OPPONENT);

        meta = PlayState.songMetadata;

        cam = new FlxCamera();
        cam.bgColor = 0x00000000;
        FlxG.cameras.add(cam, false);

        bg = new FlxSprite(30, 1200).loadGraphic(Paths.gpuBitmap("credits/Credits"));
        if (isOpponentSide) bg.x = FlxG.width - bg.x - bg.width;
        bg.cameras = [cam];

        var shader = new ColorSwapHSV();
        if (meta != null && Reflect.hasField(meta, "hue")) {
            shader.hue = getDynamicFloat("hue", 0);
        }
        bg.shader = shader.shader;
        add(bg);

        title = new FlxText(0, 0, 400, PlayState.SONG.song);
        title.setFormat(Paths.font("EurostileExtendedBlack.ttf"), 65, FlxColor.BLACK, "center");
        title.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.WHITE, 2);
        if (isOpponentSide) title.x = FlxG.width - title.x - title.width;
        title.cameras = [cam];
        title.y = FlxG.height + 200;
        add(title);

        baseX = title.x;

        if (meta != null) {
            addMetaLine("Composer", "composer");
            addMetaLine("Charter", "charter");
            addMetaLine("Modcharter", "modcharter");
            addMetaLine("Original Song", "originalsong");
        }
    }

    function getDynamicFloat(field:String, defaultValue:Float):Float {
        if (meta == null || !Reflect.hasField(meta, field)) return defaultValue;
        
        var rawValue:Dynamic = Reflect.field(meta, field);
        if (rawValue == null) return defaultValue;

        if (Std.isOfType(rawValue, Array)) {
            var arr:Array<Dynamic> = cast rawValue;
            var diffIndex = 0;
            if (PlayState.currentFreeplaySong != null && PlayState.currentFreeplaySong.difficulties != null) {
                var diffStr = PlayState.storyDifficultyStr.toLowerCase();
                for (i in 0...PlayState.currentFreeplaySong.difficulties.length) {
                    if (PlayState.currentFreeplaySong.difficulties[i].toLowerCase() == diffStr) {
                        diffIndex = i;
                        break;
                    }
                }
            }
            if (arr.length > 0) {
                var val = (diffIndex < arr.length && arr[diffIndex] != null) ? arr[diffIndex] : arr[0];
                var f = Std.parseFloat(Std.string(val));
                if (!Math.isNaN(f)) return f;
            }
        } else {
            var f = Std.parseFloat(Std.string(rawValue));
            if (!Math.isNaN(f)) return f;
        }

        return defaultValue;
    }

    function addMetaLine(label:String, field:String) {
        if (!Reflect.hasField(meta, field)) return;

        var rawValue:Dynamic = Reflect.field(meta, field);
        if (rawValue == null) return;

        var value:String = "";

        if (Std.isOfType(rawValue, Array)) {
            var arr:Array<String> = cast rawValue;
            var diffIndex = 0;
            if (PlayState.currentFreeplaySong != null && PlayState.currentFreeplaySong.difficulties != null) {
                var diffStr = PlayState.storyDifficultyStr.toLowerCase();
                for (i in 0...PlayState.currentFreeplaySong.difficulties.length) {
                    if (PlayState.currentFreeplaySong.difficulties[i].toLowerCase() == diffStr) {
                        diffIndex = i;
                        break;
                    }
                }
            }
            if (arr.length > 0) {
                value = (diffIndex < arr.length && arr[diffIndex] != null && arr[diffIndex] != "")
                    ? arr[diffIndex]
                    : arr[0];
            }
        } else {
            value = Std.string(rawValue);
        }

        if (value == null || value == "") return;

        var t = new FlxText(0, 0, 400, "* " + label + " *\n" + value);
        t.setFormat(Paths.font("Contb___.ttf"), 32, FlxColor.BLACK, "center");
        t.setBorderStyle(FlxTextBorderStyle.OUTLINE, FlxColor.WHITE, 1.5);
        if (isOpponentSide) t.x = FlxG.width - t.x - t.width;
        t.visible = false;
        t.cameras = [cam];
        lines.push(t);
        add(t);
    }

    override function update(elapsed:Float) {

        if (!popupTimeLoaded) {
            popupTimeLoaded = true;
            if (meta != null && Reflect.hasField(meta, "popupTime")) {
                popupTime = getDynamicFloat("popupTime", 0);
            }
        }

        if (!showedPopups && Conductor.songPosition >= popupTime) {
            showedPopups = true;
            currentIndex = 0;

            baseY = 450 + 130;

            FlxTween.tween(bg, { y: 410 }, 1, { ease: FlxEase.cubeOut });
            FlxTween.tween(title, { y: 450 }, 1, { ease: FlxEase.cubeOut });

            if (lines.length > 0) {
                lines[0].visible = true;
                lines[0].alpha = 0;
                lines[0].y = baseY + 130;
                lines[0].x = baseX;

                FlxTween.tween(lines[0], { y: baseY, alpha: 1 }, transitionSpeed, { ease: FlxEase.cubeOut });
            }
        }

        if (showedPopups && !cycling) {
            timer += elapsed;
            if (timer >= waitTime) {
                cycling = true;
                timer = 0;
            }
        }
        else if (cycling) {
            timer += elapsed;

            if (timer >= waitTime) {
                timer = 0;

                var current = lines[currentIndex];
                var nextIndex = currentIndex + 1;

                if (nextIndex < lines.length) {
                    var next = lines[nextIndex];

                    next.visible = true;
                    next.alpha = 0;
                    next.y = baseY + 130;
                    next.x = baseX + 200;

                    FlxTween.tween(current, { x: baseX - 200, alpha: 0 }, transitionSpeed, {
                        ease: FlxEase.cubeInOut,
                        onComplete: function(_) {
                            current.visible = false;
                            current.x = baseX;
                        }
                    });

                    FlxTween.tween(next, { x: baseX, alpha: 1, y: baseY }, transitionSpeed, {
                        ease: FlxEase.cubeOut
                    });

                    currentIndex++;
                }
                else {
                    cycling = false;

                    FlxTween.tween(bg, { y: FlxG.height, alpha: 0 }, 1.5, { ease: FlxEase.cubeInOut });
                    FlxTween.tween(title, { y: FlxG.height, alpha: 0 }, 1.5, { ease: FlxEase.cubeInOut });

                    for (line in lines) {
                        FlxTween.tween(line, { y: FlxG.height, alpha: 0 }, 1.5, {
                            ease: FlxEase.cubeInOut,
                            onComplete: function(_) {
                                if (!cameraRemoved) {
                                    cameraRemoved = true;
                                    FlxG.cameras.remove(cam, true);
                                    cam = null;
                                    killed = true;
                                }
                            }
                        });
                    }
                }
            }
        }

        super.update(elapsed);
    }

    override function destroy() {
        if (!cameraRemoved && cam != null) {
            cameraRemoved = true;
            if (FlxG.cameras != null && FlxG.cameras.list.contains(cam)) {
                FlxG.cameras.remove(cam, true);
            }
            cam = null;
        }
        super.destroy();
    }
}
