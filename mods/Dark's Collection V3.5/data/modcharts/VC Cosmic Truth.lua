local unfair = 0
local perlinX = 0
local perlinY = 0
local perlinZ = 0
local perlinSpeed = 0.0
local perlinXRange = 0.0
local perlinYRange = 0.0
local perlinZRange = 0.0
function createPost() -- Perdoname dark si es confuso pero asi trabajo, que puta hueva hacer por lane el modchart queda mejor pero pues mejor creo un editor como el de vc

    -- texto shaggy

    makeSprite('like', 'Songs IMGS/Cosmic Truth/Like R', 0, 0, 1)
    setObjectCamera('like', 'hud')
    actorScreenCenter('like')
    setActorAlpha(0, "like")

    makeSprite('dude', 'Songs IMGS/Cosmic Truth/Dude R', 0, 0, 1)
    setObjectCamera('dude', 'hud')
    actorScreenCenter('dude')
    setActorAlpha(0, "dude")

    makeSprite('if i', 'Songs IMGS/Cosmic Truth/if i R', 0, 0, 0.5)
    setObjectCamera('if i', 'hud')
    center('if i', "y")
    setActorAlpha(0, "if i")

    makeSprite('keep training', 'Songs IMGS/Cosmic Truth/Keep training R', 280, 255, 0.45) -- porque le hize remake 
    setObjectCamera('keep training', 'hud')
    setActorAlpha(0, "keep training")

    makeSprite('do you think', 'Songs IMGS/Cosmic Truth/do you think R', -50, 250, 0.65)
    setObjectCamera('do you think', 'hud')
    center('do you think')
    setActorAlpha(0, "do you think")

    makeSprite('i could', 'Songs IMGS/Cosmic Truth/i could R', -135, 250, 0.55)
    setObjectCamera('i could', 'hud')
    center('i could', "y")
    setActorAlpha(0, "i could")

    makeSprite('get even', 'Songs IMGS/Cosmic Truth/get even R', 435, 250, 0.55)
    setObjectCamera('get even', 'hud')
    center('get even', "y")
    setActorAlpha(0, "get even")

    makeSprite('stronger', 'Songs IMGS/Cosmic Truth/stronger  R', 500, 250, 0.75)
    setObjectCamera('stronger', 'hud')
    center('stronger')
    setActorAlpha(0, "stronger")

    makeSprite('hmph', 'Songs IMGS/Cosmic Truth/laugther', 150, 250, 0.7)
    setObjectCamera('hmph', 'hud')
    center('hmph')
    setActorAlpha(0, "hmph")

    makeSprite('like2', 'Songs IMGS/Cosmic Truth/well that', -250, 250, 0.65)
    setObjectCamera('like2', 'hud')
    center('like2')
    setActorAlpha(0, "like2")

    makeSprite('thats little', 'Songs IMGS/Cosmic Truth/a little', 400, 250, 0.65)
    setObjectCamera('thats little', 'hud')
    center('thats little')
    setActorAlpha(0, "thats little")

    makeSprite('scary to', 'Songs IMGS/Cosmic Truth/scary', -120, 250, 0.7)
    setObjectCamera('scary to', 'hud')
    center('scary to')
    setActorAlpha(0, "scary to")

    makeSprite('think about', 'Songs IMGS/Cosmic Truth/to think about', 480, 250, 0.55)
    setObjectCamera('think about', 'hud')
    center('think about')
    setActorAlpha(0, "think about")

    -- texto bring in the ruckus

    makeSprite('bring', 'Songs IMGS/Cosmic Truth/bring', 0, -300, 0.9)
    setObjectCamera('bring', 'hud')
    setActorAlpha(1, "bring")

    makeSprite('in', 'Songs IMGS/Cosmic Truth/in', 250, -300, 0.9)
    setObjectCamera('in', 'hud')
    setActorAlpha(1, "in")

    makeSprite('the', 'Songs IMGS/Cosmic Truth/the', 500, 700, 0.9)
    setObjectCamera('the', 'hud')
    setActorAlpha(1, "the")

    makeSprite('ru', 'Songs IMGS/Cosmic Truth/ru', 190, 730, 0.9)
    setObjectCamera('ru', 'hud')
    setActorAlpha(1, "ru")

    makeSprite('ckus', 'Songs IMGS/Cosmic Truth/ckus', 200, 690, 0.9)
    setObjectCamera('ckus', 'hud')
    setActorAlpha(1, "ckus")

    initShader('static', 'StaticEffect')
    setCameraShader('game', 'static')
    setCameraShader('hud', 'static')
    setShaderProperty('static', 'strength', 0.2)

    initShader('mirror', 'MirrorRepeatEffect')
    setCameraShader('game', 'mirror')
    setShaderProperty('mirror', 'zoom', 1.0)
    setShaderProperty('mirror', 'angle', 0)
    setShaderProperty('mirror', 'x', 0)
    setShaderProperty('mirror', 'y', 0)

    initShader('mirrorHUD', 'MirrorRepeatEffect')
    setCameraShader('hud', 'mirrorHUD')
    setShaderProperty('mirrorHUD', 'zoom', 1.0)
    setShaderProperty('mirrorHUD', 'angle', 0)
    setShaderProperty('mirrorHUD', 'x', 0)
    setShaderProperty('mirrorHUD', 'y', 0)

    initShader('smoke', 'PerlinSmokeEffect')
    setCameraShader('game', 'smoke')
    setShaderProperty('smoke', 'smokeStrength', 0.5)

    initShader('bloom', 'BloomEffect')
    setCameraShader('game', 'bloom')
    setCameraShader('hud', 'bloom')
    setShaderProperty('bloom', 'contrast', 1.0)
    setShaderProperty('bloom', 'brightness', 0.0)
    setShaderProperty('bloom', 'effect', 15.0)
    setShaderProperty('bloom', 'strength', 0.0)

    initShader('blur', 'zoomblur')
    setCameraShader('game', 'blur')
    setCameraShader('hud', 'blur')
    setShaderProperty('blur', 'posX', 0.5)
    setShaderProperty('blur', 'posY', 0.5)
    setShaderProperty('blur', 'focusPower', 10)

    initShader('greyscale', 'GreyscaleEffect')
    setCameraShader('game', 'greyscale')
    setCameraShader('hud', 'greyscale')
    setShaderProperty('greyscale', 'strength', 0)

    initShader('pincush', 'PincushEffect')
    setCameraShader('game', 'pincush')
    setCameraShader('hud', 'pincush')
    setShaderProperty('pincush', 'distort', 0)

    initShader('glitch', 'glitchChromatic')
    setCameraShader('game', 'glitch')
    setCameraShader('hud', 'glitch')
    setShaderProperty('glitch', 'GLITCH', 0)

    --color fill eleminado por que por alguna razon quita el RTX asi que toca usar la alternativa

    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    setShaderProperty('bars', 'effect', 0.4)
    setShaderProperty('bars', 'effect2', 0.0)
    setShaderProperty('bars', 'angle1', 0.0)
    setShaderProperty('bars', 'angle2', 0)
    setShaderProperty('bars', 'color', 0)
    setShaderProperty('bars', 'barsStyle', 0)

    initShader('mirrorP', 'MirrorRepeatEffect')
    setCameraShader('game', 'mirrorP')
    setCameraShader('hud', 'mirrorP')
    setShaderProperty('mirrorP', 'zoom', 1.0)
    setShaderProperty('mirrorP', 'angle', 0)
    setShaderProperty('mirrorP', 'x', 0)
    setShaderProperty('mirrorP', 'y', 0)

    initShader('distorcion', 'DistortionEffect')
    setCameraShader('game', 'distorcion')
    setCameraShader('hud', 'distorcion')
    setShaderProperty('distorcion', 'size', 0)

    makeSprite('bgdim', '', -500, -500) -- BG DIM
    makeGraphic('bgdim', 4000, 2000, 'BLACK')
    setActorScroll(0, 0, 'bgdim');
    setActorAlpha(0, 'bgdim')
    setActorLayer("bgdim", 4)
    actorScreenCenter('bgdim')


    makeSprite('black', '', 0, 0, 1)
    setObjectCamera('black', 'game')
    makeGraphic('black', 6000, 2000, 'BLACK')
    actorScreenCenter('black')
    setActorAlpha(1, 'black')


    setProperty("camHUD", "alpha", "0")
    setProperty("timeBar", "visible", "false")
end

local time = 0
function update(elapsed)
    time = time + elapsed

    setShaderProperty('glitch', 'iTime', time)
    setShaderProperty('smoke', 'iTime', time)
    setShaderProperty('distorcion', 'iTime', time)
    setShaderProperty('static', 'iTime', time)

    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed
    perlinZ = perlinZ + elapsed * math.random() * perlinSpeed
    setShaderProperty('mirrorP', 'x', ((-0.5 + perlin(perlinX, 0, 0)) * perlinXRange))
    setShaderProperty('mirrorP', 'y', ((-0.5 + perlin(0, perlinY, 0)) * perlinYRange))
    setShaderProperty('mirrorP', 'angle', ((-0.5 + perlin(0, 0, perlinZ)) * perlinZRange))
end

function startSong()
    tweenActorProperty("black", 'alpha', 0, crochet * 0.001 * 32, "sinein")
    tweenShaderProperty('blur', 'focusPower', 0, crochet * 0.001 * 16, "linear")
    tweenShaderProperty('bars', 'effect', 0.3, crochet * 0.001 * 16, "backout")
end

function stepHit(curStep)
	local section = math.floor(curStep / 16)

    if curStep == 41 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 64 then
        pianoroll(-0.1, 6, "cubicout")
    elseif curStep == 104 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 128 then
        flashCamera('hud', "#FFFFFF", 0.7)
        setProperty("camHUD", "alpha", "1")
        bloomBurst(2, 16, "sineout")
        tweenShaderProperty('bars', 'effect', 0.0, crochet * 0.001 * 4, "backout")
        setShaderProperty('greyscale', 'strength', 1)
        zoom(0.95, 0.1, 6, "cubeOut")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 134 then
        zoom(0.95, 0.1, 6, "cubeOut")
    elseif curStep == 140 then
        zoom(0.95, 0.1, 6, "cubeOut")
    elseif curStep == 168 then
        pianoroll(-0.1, 6, "cubicout")
    elseif curStep == 172 then
        zoom(0.95, 0.1, 6, "cubeOut")
    elseif curStep == 186 then
        zoom(0.95, 0.1, 2, "cubeOut")
    elseif curStep == 188 then
        zoom(0.95, 0.1, 4, "cubeOut")
    elseif curStep == 192 then
        bloomBurst(1.5, 16, "sineout")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 198 then
        zoom(0.95, 0.1, 6, "cubeOut")
    elseif curStep == 204 then
        zoom(0.95, 0.1, 6, "cubeOut")
    elseif curStep == 232 then
        pianoroll(-0.1, 6, "cubicout")
    elseif curStep == 236 then
        zoom(0.95, 0.1, 6, "cubeOut")
    elseif curStep == 248 then
        tweenShaderProperty('blur', 'focusPower', 5, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty('mirror', 'zoom', 2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty('mirrorHUD', 'zoom', 2, stepCrochet * 0.001 * 4, "cubeIn")
        setActorAlpha(1, 'black')
    elseif curStep == 250 then
        setActorAlpha(0, 'black')
    elseif curStep == 252 then
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('mirrorHUD', 'zoom', 1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 40, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty('mirrorHUD', 'angle', 40, stepCrochet * 0.001 * 4, "cubeIn")
        setActorAlpha(1, 'black')
    elseif curStep == 253 then
        setActorAlpha(0, 'black')
    elseif curStep == 254 then
        setActorAlpha(1, 'black')
    elseif curStep == 255 then
        setActorAlpha(0, 'black')
    elseif curStep == 256 then
        setActorAlpha(1, 'black')
        tweenActorProperty("black", 'alpha', 0, stepCrochet * 0.001 * 4, "backout")
        setShaderProperty('blur', 'focusPower', 10)
        setShaderProperty('bloom', 'brightness', -2.0)
        setShaderProperty('greyscale', 'strength', 0)
        setShaderProperty('bars', 'effect', 0.55)
        setShaderProperty('mirror', 'angle', 90)
        setShaderProperty('mirrorHUD', 'angle', 90)
        tweenShaderProperty('blur', 'focusPower', 0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('bloom', 'brightness', 0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 8, "backout")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('mirrorHUD', 'angle', 0, stepCrochet * 0.001 * 4, "cubeOut")
        bloomBurst(2, 16, "sineout")
        zoom(0.6, 0.1, 8, "cubeOut")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 272 then
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 288 then
        tweenShaderProperty('mirror', 'x', -1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', -20, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 295 then
        setShaderProperty('bloom', 'brightness', -0.5)
        setShaderProperty('pincush', 'distort', 0.1)
        setShaderProperty('glitch', 'GLITCH', 0.1)
        setShaderProperty('mirror', 'angle', 30)
        tweenShaderProperty('bloom', 'brightness', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('pincush', 'distort', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('glitch', 'GLITCH', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 304 then
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 4, "cubeIn")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'zoom', 4, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 312 then
        setShaderProperty('mirror', 'y', 4)
        tweenShaderProperty('mirror', 'x', 0, stepCrochet * 0.001 * 8, "cubicout")
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 360, stepCrochet * 0.001 * 8, "backin")
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "circOut")
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 8, "cubicout")
    elseif curStep == 320 then
        setShaderProperty('mirror', 'angle', -30)
        setShaderProperty('blur', 'focusPower', 10)
        tweenShaderProperty('blur', 'focusPower', 0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        zoom(0.9, 0.1, 8, "cubeOut")
        bloomBurst(2, 16, "sineout")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 336 then
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 352 then
        tweenShaderProperty('mirror', 'x', 1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 20, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 360 then
        setShaderProperty('bloom', 'brightness', -0.5)
        setShaderProperty('pincush', 'distort', 0.1)
        setShaderProperty('glitch', 'GLITCH', 0.1)
        setShaderProperty('mirror', 'angle', -30)
        tweenShaderProperty('bloom', 'brightness', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('pincush', 'distort', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('glitch', 'GLITCH', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        pianoroll(0.1, 6, "cubeOut")
    elseif curStep == 368 then
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 4, "cubeIn")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'zoom', 4, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 376 then
        setShaderProperty('mirror', 'y', 4)
        tweenShaderProperty('mirror', 'x', 0, stepCrochet * 0.001 * 8, "cubicout")
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 360, stepCrochet * 0.001 * 8, "backin")
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "circOut")
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 8, "cubicout")
    elseif curStep == 384 then
        setShaderProperty('mirror', 'angle', -30)
        setShaderProperty('blur', 'focusPower', 10)
        setShaderProperty('glitch', 'GLITCH', 0.1)
        tweenShaderProperty('blur', 'focusPower', 0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('glitch', 'GLITCH', 0, stepCrochet * 0.001 * 8, "cubeOut")
        bloomBurst(2, 16, "sineout")
        zoom(0.8, 0.1, 8, "cubeOut")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 400 then
        setShaderProperty('blur', 'focusPower', 5)
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 4, "backout")
        tweenShaderProperty("mirror", "zoom", 0.85, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("glitch", "GLITCH", 0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.08, stepCrochet * 0.001 * 2, "cubeOut")
    elseif curStep == 412 then
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 4, "backin")
        tweenShaderProperty('blur', 'focusPower', 0.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("mirror", "zoom", 1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("glitch", "GLITCH", 0.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.0, stepCrochet * 0.001 * 2, "cubeOut")
    elseif curStep == 426 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 432 then
        setShaderProperty('blur', 'focusPower', 5)
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 4, "backout")
        tweenShaderProperty("mirror", "zoom", 0.85, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("glitch", "GLITCH", 0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.08, stepCrochet * 0.001 * 2, "cubeOut")
        tweenShaderProperty("pincush", 'distort', 0.2, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 444 then
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 4, "backin")
        tweenShaderProperty('blur', 'focusPower', 0.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("mirror", "zoom", 1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("glitch", "GLITCH", 0.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.0, stepCrochet * 0.001 * 2, "cubeOut")
        tweenShaderProperty("pincush", 'distort', 0.0, stepCrochet * 0.001 * 4, "cubeOut")
    elseif curStep == 448 then
        setShaderProperty('mirror', 'angle', 30)
        setShaderProperty('blur', 'focusPower', 10)
        setShaderProperty('glitch', 'GLITCH', 0.1)
        tweenShaderProperty('blur', 'focusPower', 0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('glitch', 'GLITCH', 0, stepCrochet * 0.001 * 8, "cubeOut")
        bloomBurst(2, 16, "sineout")
        zoom(0.8, 0.1, 8, "cubeOut")
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 464 then
        setShaderProperty('blur', 'focusPower', 5)
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 4, "backout")
        tweenShaderProperty("mirror", "zoom", 0.85, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("glitch", "GLITCH", 0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.08, stepCrochet * 0.001 * 2, "cubeOut")
    elseif curStep == 476 then
        tweenShaderProperty('bars', 'effect', 0.0, stepCrochet * 0.001 * 4, "backin")
        tweenShaderProperty('blur', 'focusPower', 0.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("mirror", "zoom", 1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("glitch", "GLITCH", 0.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.0, stepCrochet * 0.001 * 2, "cubeOut")
    elseif curStep == 488 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 496 then
        setShaderProperty('blur', 'focusPower', 5)
        tweenShaderProperty('bars', 'effect', 0.1, stepCrochet * 0.001 * 4, "backout")
        tweenShaderProperty("mirror", "zoom", 0.85, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("glitch", "GLITCH", 0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.08, stepCrochet * 0.001 * 2, "cubeOut")
        tweenShaderProperty("pincush", 'distort', 0.2, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 504 then
        tweenShaderProperty('bars', 'effect', 0.2, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty('blur', 'focusPower', 10.0, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("mirror", "zoom", 3, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty("glitch", "GLITCH", 0.1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("bloom", "brightness", -0.0, stepCrochet * 0.001 * 2, "cubeOut")
        tweenShaderProperty("pincush", 'distort', -0.5, stepCrochet * 0.001 * 8, "cubeOut")
        tweenActorProperty("bgdim", 'alpha', 0.5, 0.5, "sinein")
    elseif curStep == 512 then
        setShaderProperty('glitch', 'GLITCH', 0.1)
        setShaderProperty('mirror', 'angle', -30)
        setShaderProperty('blur', 'posX', 0)
        setShaderProperty('mirror', 'y', -4)
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('bars', 'effect', 0.05, stepCrochet * 0.001 * 4, "backout")
        bloomBurst(3, 16, "sineout")
        zoom(0.8, 0.1, 8, "cubeOut")

        perlinSpeed = 2
        perlinXRange = 0.1
        perlinYRange = 0.1
        perlinZRange = 10
    elseif curStep == 520 then
        tweenShaderProperty('mirror', 'zoom', 2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 528 then
        tweenShaderProperty('mirror', 'y', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 536 then
        tweenShaderProperty('mirror', 'y', 2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 544 then
        tweenShaderProperty('mirror', 'x', 2, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 30, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 552 then
        setShaderProperty('bloom', 'brightness', -0.5)
        setShaderProperty('pincush', 'distort', 0.1)
        setShaderProperty('mirror', 'angle', -30)
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('bloom', 'brightness', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('pincush', 'distort', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'y', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 560 then
        setShaderProperty('greyscale', 'strength', 1)
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty('mirror', 'x', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "backout")
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "cubeOut")
        bloomBurst(3, 16, "sineout")
    elseif curStep == 576 then
        tweenShaderProperty('mirror', 'angle', -360, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty('mirror', 'zoom', 1.5, stepCrochet * 0.001 * 12, "cubeOut")
    elseif curStep == 592 then
        tweenShaderProperty('mirror', 'y', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 600 then
        tweenShaderProperty('mirror', 'y', 2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 576 then
        tweenShaderProperty('mirror', 'x', 2, stepCrochet * 0.001 * 8, "cubeOut")
        setShaderProperty('pincush', 'distort', 0.1)
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 12, "cubeOut")
        tweenShaderProperty('pincush', 'distort', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 616 then
        tweenShaderProperty('mirror', 'x', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 624 then
        setShaderProperty('greyscale', 'strength', 0)
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty('mirror', 'x', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "backout")
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('blur', 'posX', 1, stepCrochet * 0.001 * 8, "cubeOut")
        bloomBurst(3, 16, "sineout")
    elseif curStep == 640 then
        setShaderProperty('mirror', 'angle', 30)
        setShaderProperty('pincush', 'distort', 0.1)
        tweenShaderProperty('mirror', 'y', 2, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'angle', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('pincush', 'distort', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 656 then
        tweenShaderProperty('mirror', 'y', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 664 then
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 672 then
        tweenShaderProperty('mirror', 'x', 2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 680 then
        tweenShaderProperty('mirror', 'zoom', 1.5, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 688 then
        tweenShaderProperty('mirror', 'x', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 696 then
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 704 then
        tweenShaderProperty('mirror', 'y', 2, stepCrochet * 0.001 * 8, "cubeOut")
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        bloomBurst(3, 16, "sineout")
    elseif curStep == 720 then
        tweenShaderProperty('mirror', 'y', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 728 then
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 736 then
        tweenShaderProperty('mirror', 'x', 2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 744 then
        tweenShaderProperty('mirror', 'zoom', 1.5, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 752 then
        tweenShaderProperty('mirror', 'x', -2, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 760 then
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 768 then
        setShaderProperty('greyscale', 'strength', 1)
        tweenActorProperty("camGame", "zoom", get("camGame.zoom") + 0.1, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty('mirror', 'x', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('mirror', 'y', 0, stepCrochet * 0.001 * 8, "backout")
        tweenShaderProperty('mirror', 'zoom', 1, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('blur', 'posX', 0.5, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('blur', 'focusPower', 1, stepCrochet * 0.001 * 8, "cubeOut")
        bloomBurst(3, 16, "sineout")
        perlinSpeed = 0
        perlinXRange = 0.0
        perlinYRange = 0.0
        perlinZRange = 0
    elseif curStep == 800 then
        tweenShaderProperty('greyscale', 'strength', 0, stepCrochet * 0.001 * 32, "cubeOut")
        tweenShaderProperty('glitch', 'GLITCH', 0, stepCrochet * 0.001 * 32, "cubeOut")
    elseif curStep == 809 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 832 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 873 then
        pianoroll(0.1, 6, "cubicout")
    elseif curStep == 896 then
        setShaderProperty('blur', 'focusPower', 5)
        setShaderProperty('glitch', 'GLITCH', 0.05)
        setShaderProperty('distorcion', 'size', 0.01)
        setShaderProperty('pincush', 'distort', 0.1)
        tweenShaderProperty('bars', 'effect', 0.2, stepCrochet * 0.001 * 4, "backout")
        bloomBurst(3, 16, "sineout")
    

        --DarkRoft Moment
    elseif curStep == 1024 then
        setActorAlpha(0, 'bgdim')
    end

    if curStep == 1152 then
        unfair = 1
        setProperty("", "centerCamera", true) -- ni se si funciona
        setProperty('', 'lockedCamera', true)
    elseif curStep == 1280 then
        unfair = 0
        setProperty("", "centerCamera", false)
        setProperty('', 'lockedCamera', false)
    end

     -- text
    if curStep == 492 then
        tweenActorProperty("bring", 'y',100, stepCrochet*0.001*4, 'expoOut')
    elseif curStep == 496 then
        tweenActorProperty("in", 'y', 100, stepCrochet*0.001*4, 'expoOut')
    elseif curStep == 500 then
        tweenActorProperty("the", 'y',100, stepCrochet*0.001*4, 'expoOut')
    elseif curStep == 504 then
        tweenActorProperty("ru", 'y',350, stepCrochet*0.001*4, 'expoOut')
    elseif curStep == 508 then
        tweenActorProperty("ckus", 'y',350, stepCrochet*0.001*4, 'expoOut')
    elseif curStep == 512 then
        tweenActorProperty("bring", 'y', -400, stepCrochet*0.001*4, 'expoOut')
        tweenActorProperty("in", 'y', -400, stepCrochet*0.001*4, 'expoOut')
        tweenActorProperty("the", 'y', -400, stepCrochet*0.001*4, 'expoOut')
        tweenActorProperty("ru", 'y',750, stepCrochet*0.001*4, 'expoOut')
        tweenActorProperty("ckus", 'y', 750, stepCrochet*0.001*4, 'expoOut')
    end

    -- text Shaggy

    if curStep == 896 then
        setActorAlpha(1, "like")
        tweenActorProperty("like", 'alpha', 0, stepCrochet * 0.001 * 4, 'circIn')
    elseif curStep == 900 then
        setActorAlpha(1, "dude")
        tweenActorProperty("dude", 'alpha', 0, stepCrochet * 0.001 * 4, 'circIn')
    elseif curStep == 904 then
        setActorAlpha(1, "if i")
        tweenActorProperty("if i", 'alpha', 0, stepCrochet * 0.001 * 5, 'circIn')
    elseif curStep == 910 then
        setActorAlpha(1, "keep training")
        tweenActorProperty("keep training", 'alpha', 0, stepCrochet * 0.001 * 10, 'circIn')
    elseif curStep == 923 then
        setActorAlpha(1, "do you think")
        tweenActorProperty("do you think", 'alpha', 0, stepCrochet * 0.001 * 5, 'circIn')
    elseif curStep == 928 then
        setActorAlpha(1, "i could")
        tweenActorProperty("i could", 'alpha', 0, stepCrochet * 0.001 * 6, 'circIn')
    elseif curStep == 933 then
        setActorAlpha(1, "get even")
        tweenActorProperty("get even", 'alpha', 0, stepCrochet * 0.001 * 7, 'circIn')
    elseif curStep == 940 then
        setActorAlpha(1, "stronger")
        tweenActorProperty("stronger", 'alpha', 0, stepCrochet * 0.001 * 9, 'circIn')
    elseif curStep == 954 then
        setActorAlpha(0.5, "hmph")
        tweenActorProperty("hmph", 'alpha', 0, stepCrochet * 0.001 * 8, 'circIn')
    elseif curStep == 967 then
        setActorAlpha(1, "hmph")
        tweenActorProperty("hmph", 'alpha', 0, stepCrochet * 0.001 * 6, 'circIn')
    elseif curStep == 976 then
        setActorAlpha(1, "like2")
        tweenActorProperty("like2", 'alpha', 0, stepCrochet * 0.001 * 6, 'circIn')
    elseif curStep == 983 then
        setActorAlpha(1, "thats little")
        tweenActorProperty("thats little", 'alpha', 0, stepCrochet * 0.001 * 6, 'circIn')
    elseif curStep == 990 then
        setActorAlpha(1, "scary to")
        tweenActorProperty("scary to", 'alpha', 0, stepCrochet * 0.001 * 3, 'circIn')
    elseif curStep == 994 then
        setActorAlpha(1, "think about")
        tweenActorProperty("think about", 'alpha', 0, stepCrochet * 0.001 * 12, 'circIn')
    elseif curStep == 1008 then
        remove("like")
        remove("dude")
        remove("if i")
        remove("keep training")
        remove("do you think")
        remove("i could")
        remove("get even")
        remove("stronger")
        remove("hmph")
        remove("like2")
        remove("thats little")
        remove("scary to")
        remove("think about")
    end
end

function popUpScore(rating, combo) -- Unfrair Shit, yes fuck you
    if unfair == 1 then
        if rating == "sick" or rating == "marvelous" then
            setHealth(getHealth() - 0.0275)
        elseif rating == "good" then
            setHealth(getHealth() - 0.0175)
        elseif rating == "bad" then
            setHealth(getHealth() - 0.03)
        elseif rating == "shit" then
            setHealth(getHealth() - 0.06)
        end
    end
end

function playerTwoSing(data, time, type)
    if getHealth() - 0.02 * 0.45 > 0.2 then
        setHealth(getHealth() - 0.02 * 0.45)
    else
        setHealth(0.2)
    end
end

function playerTwoSingHeld()
    if getHealth() - 0.01 * 0.6 > 0.2 then
        setHealth(getHealth() - 0.01 * 0.6)
    else
        setHealth(0.2)
    end
end

function bloomBurst(s, t, ease)
    setShaderProperty('bloom', 'contrast', s)
    tweenShaderProperty('bloom', 'contrast', 1, stepCrochet * 0.001 * t, ease)
end

function pianoroll(s, t, ease)
    setShaderProperty('distorcion', 'size', s)
    tweenShaderProperty('distorcion', 'size', 0, stepCrochet * 0.001 * t, ease)
end

function zoom(s,p,t, ease)
    setShaderProperty('mirror', 'zoom', s)
    setShaderProperty('mirrorHUD', 'zoom', s)
    setShaderProperty('pincush', 'distort', p)
    tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * t, ease)
    tweenShaderProperty("mirrorHUD", 'zoom', 1, stepCrochet * 0.001 * t, ease)
    tweenShaderProperty("pincush", 'distort', 0, stepCrochet * 0.001 * t, "cubeOut")
end

function zoommirror(s, t, ease)
    setShaderProperty('mirror', 'zoom', s)
    setShaderProperty('mirrorHUD', 'zoom', s)
    tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * t, ease)
    tweenShaderProperty("mirrorHUD", 'zoom', 1, stepCrochet * 0.001 * t, ease)
end
