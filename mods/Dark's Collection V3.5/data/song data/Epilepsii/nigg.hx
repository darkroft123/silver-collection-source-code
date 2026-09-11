import flixel.addons.effects.FlxTrail;
import flixel.text.FlxText;
import flixel.text.FlxTextBorderStyle;
import flixel.math.FlxMath;
import flixel.FlxG;

var dadTrail;
var bfTrail;
var enabled = false;

var steps = [256, 512,768,896];

var texts = [];
var textBaseY = [];
var textStepGap = 8;

var activeText = -1;
var textLife = 0;

var splashTexts = [];
var splashTargetX = [];
var splashTargetY = [];

var textEvents = [
    {start: 528, end: 607},
    {start: 624, end: 639}
];

function createPost(){
    dadTrail = new FlxTrail(dad, null, 15, 24, 1, 0.25);
    bfTrail = new FlxTrail(bf, null, 15, 24, 1, 0.25);

    dadTrail.scale.set(1.7, 1.7);
    bfTrail.scale.set(1.7, 1.7);

    var positions = [
        FlxG.width * 0.35,
        FlxG.width * 0.5,
        FlxG.width * 0.65
    ];

    for(i in 0...3){
        var t = new FlxText(0, FlxG.height - 100, 0, "BITCH");
        t.setFormat("Contb___.ttf", 64, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFFFFFFFF);
        t.borderSize = 1.5;
        t.updateHitbox();

        t.x = positions[i] - (t.width / 2);
        t.y = FlxG.height - 100;

        textBaseY.push(t.y);

        t.alpha = 0;
        t.scale.set(0, 0);
        t.color = 0xFFFFFFFF;
        t.letterSpacing = 0;
        t.cameras = [PlayState.instance.camHUD];

        add(t);
        texts.push(t);
    }
}

function stepHit(){
    for(i in 0...steps.length){
        if(curStep == steps[i]){
            enabled = !enabled;

            if(enabled){
                PlayState.instance.addBehindDad(dadTrail);
                PlayState.instance.addBehindBF(bfTrail);
            } else {
                PlayState.instance.remove(dadTrail);
                PlayState.instance.remove(bfTrail);
            }
        }
    }

    var event = getCurrentTextEvent();

    if(event != null){
        if((curStep - event.start) % textStepGap == 0){
            var index = Std.int(((curStep - event.start) / textStepGap) % texts.length);
            showText(index);
        }
    } else {
        clearTextsAndSplashes();
    }
}

function getCurrentTextEvent(){
    for(e in textEvents){
        if(curStep >= e.start && curStep <= e.end){
            return e;
        }
    }
    return null;
}

function showText(index){
    for(i in 0...texts.length){
        if(i != index){
            resetText(i);
        }
    }

    activeText = index;
    textLife = 0;

    var t = texts[index];
    t.alpha = 1;
    t.scale.set(2.2, 2.2);
    t.color = 0xFFFF0000;
    t.y = textBaseY[index];
    t.letterSpacing = 12;
    t.updateHitbox();

    createSplashText(t);
}

function resetText(i){
    texts[i].alpha = 0;
    texts[i].scale.set(0, 0);
    texts[i].color = 0xFFFFFFFF;
    texts[i].y = textBaseY[i];
    texts[i].letterSpacing = 0;
}

function clearTextsAndSplashes(){
    for(i in 0...texts.length){
        resetText(i);
    }

    var j = 0;
    while(j < splashTexts.length){
        remove(splashTexts[j]);
        splashTexts.splice(j, 1);
        splashTargetX.splice(j, 1);
        splashTargetY.splice(j, 1);
    }

    activeText = -1;
    textLife = 0;
}

function createSplashText(baseText){
    for(i in 0...6){
        var splash = new FlxText(baseText.x, baseText.y, 0, baseText.text);
        splash.setFormat("Contb___.ttf", 64, 0xFFFFFFFF, "center", FlxTextBorderStyle.OUTLINE, 0xFFFFFFFF);
        splash.borderSize = 1.5;
        splash.updateHitbox();

        splash.x = baseText.x;
        splash.y = baseText.y;
        splash.alpha = 0.6;
        splash.scale.set(
            baseText.scale.x + FlxG.random.float(-0.2, 0.2),
            baseText.scale.y + FlxG.random.float(-0.2, 0.2)
        );
        splash.color = 0xFFFF0000;
        splash.letterSpacing = baseText.letterSpacing;
        splash.cameras = [PlayState.instance.camHUD];

        add(splash);

        splashTexts.push(splash);
        splashTargetX.push(baseText.x + FlxG.random.float(-50, 50));
        splashTargetY.push(baseText.y + FlxG.random.float(-50, 50));
    }
}

function updatePost(elapsed){
    updateTrails();
    updateMainTexts(elapsed);
    updateSplashes();
}

function updateTrails(){
    if(!enabled) return;

    for(member in dadTrail.members){
        if(member != null){
            member.setColorTransform(0, 0, 0, member.alpha,
                bf.config.barColor[0],
                bf.config.barColor[1],
                bf.config.barColor[2], 0);
        }
    }

    for(member in bfTrail.members){
        if(member != null){
            member.setColorTransform(0, 0, 0, member.alpha,
                bf.config.barColor[0],
                bf.config.barColor[1],
                bf.config.barColor[2], 0);
        }
    }
}

function updateMainTexts(elapsed){
    for(i in 0...texts.length){
        var t = texts[i];
        if(t.alpha <= 0) continue;

        if(i == activeText){
            textLife += elapsed;

            t.scale.x = FlxMath.lerp(t.scale.x, 1, 0.05);
            t.scale.y = FlxMath.lerp(t.scale.y, 1, 0.05);
            t.letterSpacing = FlxMath.lerp(t.letterSpacing, 0, 0.08);

            var r = Std.int(t.color >> 16 & 0xFF);
            var g = Std.int(t.color >> 8 & 0xFF);
            var b = Std.int(t.color & 0xFF);

            r = Std.int(FlxMath.lerp(r, 0, 0.05));
            g = Std.int(FlxMath.lerp(g, 0, 0.05));
            b = Std.int(FlxMath.lerp(b, 0, 0.05));

            t.color = (r << 16) | (g << 8) | b;

            if(textLife > 0.35 && Math.abs(t.scale.x - 1) < 0.05 && Math.abs(t.scale.y - 1) < 0.05){
                t.alpha = FlxMath.lerp(t.alpha, 0, 0.05);
                t.y = FlxMath.lerp(t.y, textBaseY[i] + 40, 0.05);
            }
        } else {
            t.alpha = FlxMath.lerp(t.alpha, 0, 0.05);
            t.y = FlxMath.lerp(t.y, textBaseY[i] + 40, 0.05);
        }

        t.updateHitbox();

        if(t.alpha < 0.02){
            resetText(i);
        }
    }
}

function updateSplashes(){
    var i = 0;

    while(i < splashTexts.length){
        var s = splashTexts[i];

        s.x = FlxMath.lerp(s.x, splashTargetX[i], 0.05);
        s.y = FlxMath.lerp(s.y, splashTargetY[i], 0.05);

        s.alpha = FlxMath.lerp(s.alpha, 0, 0.05);
        s.scale.x = FlxMath.lerp(s.scale.x, 0.8, 0.05);
        s.scale.y = FlxMath.lerp(s.scale.y, 0.8, 0.05);
        s.letterSpacing = FlxMath.lerp(s.letterSpacing, 0, 0.05);

        var r = Std.int(s.color >> 16 & 0xFF);
        var g = Std.int(s.color >> 8 & 0xFF);
        var b = Std.int(s.color & 0xFF);

        r = Std.int(FlxMath.lerp(r, 0, 0.05));
        g = Std.int(FlxMath.lerp(g, 0, 0.05));
        b = Std.int(FlxMath.lerp(b, 0, 0.05));

        s.color = (r << 16) | (g << 8) | b;
        s.updateHitbox();

        if(s.alpha < 0.02){
            remove(s);
            splashTexts.splice(i, 1);
            splashTargetX.splice(i, 1);
            splashTargetY.splice(i, 1);
        } else {
            i++;
        }
    }
}