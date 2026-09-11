import flixel.FlxG;
import flixel.FlxSprite;
import flixel.math.FlxMath;
import shaders.ColorSwap;

var echos = [];
var punchFrame = 333;
var echoDirectionFlip = false;
var ECHO_PATH = 'characters/ECHOS/';
var dirNames = ['LEFT', 'DOWN', 'UP', 'RIGHT'];

var echoSprites:Map<String, FlxSprite> = new Map();
var nextEchoId = 0;

var notas = [
    'Wiik3Punch' => { sheet: 'MattStand_Attack', anim: 'attack' },
    'Wiik4Sword' => { sheet: 'MattSlash', anim: 'mattslash', offset: [-1000, -320] },
    'BoxingMatchPunch' => { sheet: 'Wiik 2 Echo', size: 1.5, delay: 650, wiik2: true },
    'Sword Green' => { sheet: 'MattSlash Remix', anim: 'mattslash', offset: [-1000, -350] },
    'RevPunch' => { sheet: 'MattStand_Attack_Rev', offset: [-830, 0] },
    'Green Punch' => { sheet: 'MattStand_Attack_Green', offset: [-700, -85] },
    'Punch' => { sheet: 'MattStand_Attack_Orange', offset: [-830, 0] },
    'paperpunch' => { sheet: 'MattStand_Attack_Remix', anim: 'attackremix', offset: [-830, 0] },
    'Punch Paper' => { sheet: 'MattStand_Attack_Remix', anim: 'attackremix', offset: [-830, 0] },
    'Punch_Paper' => { sheet: 'MattStand_Attack_Remix', anim: 'attackremix', offset: [-830, 0] },
    'papersword' => { sheet: 'MattSlash Remix', anim: 'mattslashremix', offset: [-1000, -300] },
    'swordOrange' => { sheet: 'MattSlashOrange', anim: 'mattslash', offset: [-1000, -300] },
    'MattYellowPunch' => { sheet: 'Echo Matt Wiik 3 VIP', offset: [-900, 30] },
    'Punch VIP' => { sheet: 'Echo Matt Wiik 3 VIP', offset: [-900, 30] },
    'Sword VIP' => { sheet: 'Echo Matt Wiik 4 VIP', anim: 'mattslash', offset: [-1000, -450] },
    'PH Punch' => { sheet: 'PHattack', size: 1, offset: [-800, 100] },
    'RedemptiionPunch' => { sheet: 'MattStand_Attack', anim: 'attack', dadAnim: 'Punch', bfAnim: 'dodge' },
    '_EVENT_punch' => { sheet: 'WhiteMattStand_Attack', appearBf: true, appearDad: true },
    '_EVENT_slash' => { sheet: 'WhiteMattSlash', anim: 'mattslash', appearBf: true, appearDad: true }
];

function getSongLower():String {
    return PlayState.SONG.song.toLowerCase();
}

function charsEnabled():Bool {
    return Options.getData("charsAndBGs");
}

function getTargetChar(isPlayerNote:Bool = false) {
    var ps = PlayState.instance;
    if (ps == null) return null;
    return isPlayerNote ? ps.boyfriend : ps.dad;
}

function getActorLayer(id:String):Int {
    var ps = PlayState.instance;
    var actor = (id == 'boyfriend' || id == 'bf') ? ps.boyfriend : ((id == 'dad' || id == 'opponent') ? ps.dad : ps.gf);

    if (actor != null && actor.otherCharacters != null && actor.otherCharacters.length > 0)
        return ps.members.indexOf(actor.otherCharacters[0]);

    return actor != null ? ps.members.indexOf(actor) : -1;
}

function makeSprite(name:String, sheet:String, anim:String, size:Float):FlxSprite {
    var spr = new FlxSprite(0, 0);
    spr.frames = Paths.getSparrowAtlas(ECHO_PATH + sheet, null, true);
    spr.animation.addByPrefix('attack', anim, 24, false);
    spr.visible = false;
    spr.scale.set(size, size);
    spr.updateHitbox();
    return spr;
}

function createWiik2Sprites(echoId:String):Void {
    var splash = new FlxSprite(0, 0);
    splash.frames = Paths.getSparrowAtlas('characters/ECHOS/Splash', null, true);
    splash.animation.addByPrefix('splash', 'splash', 24, false);
    splash.visible = false;
    PlayState.instance.add(splash);
    echoSprites.set("splash" + echoId, splash);

    var glove = new FlxSprite(0, 0);
    glove.frames = Paths.getSparrowAtlas('characters/ECHOS/EchoGlove', null, true);
    glove.animation.addByPrefix('echoglove', 'echoglove', 24, true);
    glove.visible = false;
    glove.angle = 45;
    PlayState.instance.add(glove);
    echoSprites.set("echoglove" + echoId, glove);
}

function createEchoSprite(e) {
    var cfg = notas.get(e[1]);
    if (cfg == null || cfg.sheet == null) return;

    var echoId:String = e[10];
    if (echoSprites.exists(echoId)) return;

    var spr = makeSprite(echoId, cfg.sheet, cfg.anim != null ? cfg.anim : 'attack', cfg.size != null ? cfg.size : 1.5);

    if (cfg.red != null || cfg.green != null || cfg.blue != null || cfg.saturation != null || cfg.brightness != null) {
        var cs = new ColorSwap();
        if (cfg.red != null) cs.r = cfg.red;
        if (cfg.green != null) cs.g = cfg.green;
        if (cfg.blue != null) cs.b = cfg.blue;
        if (cfg.saturation != null) cs.saturation = cfg.saturation;
        if (cfg.brightness != null) cs.brightness = cfg.brightness;
        spr.shader = cs.shader;
    }

    PlayState.instance.add(spr);
    echoSprites.set(echoId, spr);

    if (cfg.wiik2) createWiik2Sprites(echoId);

    var songLower = getSongLower();
    if (songLower == 'hyper destination 3' || songLower == 'final destination old' || songLower == 'vc disadvantage') {
        spr.flipX = true;
        e[6] = true;
        echoDirectionFlip = true;
    }
}

function onEventLoaded(name, position, value1, value2) {
    if (!charsEnabled()) return;

    var v1 = Std.parseFloat(value1);
    var v2 = Std.parseFloat(value2);

    if (name == 'punch' || name == 'slash') {
        var echoName = (name == 'punch') ? '_EVENT_punch' : '_EVENT_slash';
        for (i in 1...(Std.int(v1) + 1)) {
            nextEchoId++;
            var newEcho = [
                Std.parseFloat(position) + (Conductor.crochet * 4 * (i - 1) * v2),
                echoName,
                false, false, false,
                punchFrame,
                FlxG.random.bool(50),
                FlxG.random.int(0, 2) == 1,
                false, false,
                "echo" + nextEchoId,
                false
            ];
            echos.push(newEcho);
            createEchoSprite(newEcho);
        }
    }
}

function createPost() {
    if (!charsEnabled()) return;
    var ps = PlayState.instance;
    if (ps == null) return;

    for (note in ps.unspawnNotes) {
        if (note == null) continue;
        var cfg = notas.get(note.arrow_Type);
        if (cfg == null || cfg.sheet == null) continue;

        var isPlayerNote:Bool = note.mustPress;
        var allowBf:Bool = (cfg.appearBf != null) ? cfg.appearBf : ((cfg.appearbf != null) ? cfg.appearbf : true);
        var allowDad:Bool = (cfg.appearDad != null) ? cfg.appearDad : ((cfg.appeardad != null) ? cfg.appeardad : false);

        if (isPlayerNote ? !allowBf : !allowDad) continue;

        echoDirectionFlip = !echoDirectionFlip;
        nextEchoId++;
        var newEcho = [
            note.strumTime,
            note.arrow_Type,
            false, false, false,
            cfg.delay != null ? cfg.delay : punchFrame,
            echoDirectionFlip,
            FlxG.random.int(0, 2) == 1,
            false, false,
            "echo" + nextEchoId,
            isPlayerNote
        ];
        echos.push(newEcho);
        createEchoSprite(newEcho);
    }
}

function update(elapsed) {
    if (!charsEnabled()) return;

    var ps = PlayState.instance;
    if (ps == null) return;

    var sp = Conductor.songPosition;
    var songLower = getSongLower();

    for (i in (echos.length - 1)...-1) {
        var e = echos[i];
        if (e == null) continue;

        var cfg = notas.get(e[1]);
        if (cfg == null) continue;

        var time = e[0];
        var echoId:String = e[10];
        var isPlayerNote:Bool = (e.length > 11 && e[11] == true);
        var targetChar = getTargetChar(isPlayerNote);
        if (targetChar == null) continue;

        var spr = echoSprites.get(echoId);
        if (spr == null) continue;

        if (sp >= time - e[5] && !e[2]) {
            var offsetX = cfg.offset != null ? cfg.offset[0] : -830;
            var offsetY = cfg.offset != null ? cfg.offset[1] : -60;

            if (cfg.wiik2) {
                offsetY = -450 + FlxG.random.int(-150, 100);
            } else if (cfg.sheet == 'MattSlash' && songLower == "vc disadvantage") {
                offsetX = -1200;
                offsetY = -320;
            } else if (cfg.sheet == 'Echo Matt Wiik 4 VIP' && songLower == "rejected vip" && ps.curStep >= 9824 && ps.curStep < 10336) {
                offsetX = -1200;
                offsetY = -450;
            } else if (cfg.sheet == 'Echo Matt Wiik 3 VIP' && songLower == "rejected vip" && ps.curStep >= 9824 && ps.curStep < 10336) {
                offsetX = -800;
                offsetY = -150;
            }

            spr.flipX = e[6];
            if (spr.flipX) {
                offsetX = -offsetX - spr.width;
                if (cfg.wiik2) offsetX += 1050;
            }

            spr.setPosition(targetChar.x + offsetX + FlxG.random.int(-100, 150), targetChar.y + offsetY + FlxG.random.int(-20, 20));
            spr.visible = true;
            spr.alpha = 1;
            spr.animation.play('attack', true);

            var baseLayer = getActorLayer(isPlayerNote ? 'boyfriend' : 'dad');
            spr.zIndex = spr.flipX ? baseLayer - 1 : baseLayer + 1;
            e[2] = true;
        }

        if (cfg.wiik2) {
            updateWiik2(e, echoId, spr, sp, time, targetChar.x, targetChar.y, isPlayerNote);
        }

        if (sp >= time + 500 && !e[3]) {
            FlxTween.tween(spr, {alpha: 0}, 0.2);
            e[3] = true;
        }

        if (sp >= time + 700 && !e[4]) {
            destroyEcho(echoId, cfg.wiik2);
            e[4] = true;
            echos.splice(i, 1);
        }
    }
}

function updateWiik2(e, echoId:String, spr:FlxSprite, sp:Float, time:Float, charX:Float, charY:Float, isPlayerNote:Bool):Void {
    var glove = echoSprites.get("echoglove" + echoId);
    var splash = echoSprites.get("splash" + echoId);

    if (sp >= time && !e[8]) {
        if (glove != null) {
            glove.setPosition(spr.flipX ? spr.x : spr.x + spr.width - 250, spr.y + 100);
            glove.visible = true;
            glove.animation.play('echoglove', true);

            var targetx = charX;
            var targety = charY + 250;
            var ang = Math.atan2(glove.x - targetx, glove.y - targety) / (Math.PI / 180);
            if (spr.flipX) ang -= 180;
            glove.angle = ang + 180;
            FlxTween.tween(glove, {x: targetx, y: targety}, 0.1);
        }
        e[8] = true;
    }

    if (sp >= time + 100 && !e[9]) {
        if (glove != null) glove.visible = false;
        if (splash != null) {
            splash.setPosition(charX - 130, charY + 190);
            splash.visible = true;
            splash.animation.play('splash', true);
            splash.zIndex = getActorLayer(isPlayerNote ? 'boyfriend' : 'dad');
        }
        e[9] = true;
    }
}

function destroyEcho(echoId:String, isWiik2:Bool):Void {
    var spr = echoSprites.get(echoId);
    if (spr != null) {
        spr.destroy();
        echoSprites.remove(echoId);
    }

    if (isWiik2) {
        for (key in ["splash" + echoId, "echoglove" + echoId]) {
            var sprite = echoSprites.get(key);
            if (sprite != null) {
                sprite.destroy();
                echoSprites.remove(key);
            }
        }
    }
}

function hasAnimation(char, animName:String):Bool {
    if (char == null || animName == "" || animName == null) return false;
    return char.hasAnim != null ? char.hasAnim(animName) : (char.animOffsets != null && char.animOffsets.exists(animName));
}

function playCharAnim(char, customAnim:String, data:Int, fallbackDodge:Bool):Void {
    if (char == null) return;
    var anim:String = customAnim != null ? customAnim : "";

    if (anim == "" && fallbackDodge) {
        var dir = dirNames[Std.int(data) % 4];
        if (hasAnimation(char, "dodge" + dir)) anim = "dodge" + dir;
        else if (hasAnimation(char, "dodge")) anim = "dodge";
        else if (hasAnimation(char, "sing" + dir + "-dodge")) anim = "sing" + dir + "-dodge";
    }

    if (anim != "" && hasAnimation(char, anim)) {
        char.playAnim(anim, true);
        char.preventDanceForAnim = true;
    }
}

function handleNoteHit(data, ntype:String, isPlayerHit:Bool):Void {
    var cfg = notas.get(ntype);
    if (cfg == null) return;

    var ps = PlayState.instance;
    if (ps == null) return;

    playCharAnim(ps.dad, cfg.dadAnim, data, !isPlayerHit && cfg.sheet != null);
    playCharAnim(ps.boyfriend, cfg.bfAnim, data, true);
}

function playerOneSing(data, time, ntype, strumTime) {
    handleNoteHit(data, ntype, true);
}

function playerTwoSing(data, time, ntype, strumTime) {
    handleNoteHit(data, ntype, false);
}

function goodNoteHit(note, diff) {
    if (note != null) handleNoteHit(note.noteData, note.arrow_Type, true);
}

function opponentNoteHit(note) {
    if (note != null) handleNoteHit(note.noteData, note.arrow_Type, false);
}