
function createPost()

    initShader('perlinmirro', 'PerlinMirrorRepeatEffect', 'PerlinMirrorRepeatEffect')
    setCameraShader('game', 'perlinmirro')
    setCameraShader('hud', 'perlinmirro')
    setShaderProperty('perlinmirro', 'zoom', 1.0)
    setShaderProperty('perlinmirro', 'angle', 0)
    setShaderProperty('perlinmirro', 'x', 0)
    setShaderProperty('perlinmirro', 'y', 0)
    setShaderProperty('perlinmirro', 'warp', 0)
    setShaderProperty('perlinmirro', 'speed', 1)
    setShaderProperty('perlinmirro', 'xRange', 0.02)
    setShaderProperty('perlinmirro', 'yRange', 0.02)
    setShaderProperty('perlinmirro', 'angleRange', 0.02)

    initShader('barrel', 'BarrelBlurEffect') -- Solo 1 Barrel para no sobrecargar
    setCameraShader('game', 'barrel')
    setCameraShader('hud', 'barrel')
    setShaderProperty('barrel', 'zoom', 0.0)
    setShaderProperty('barrel', 'angle', 720)
    setShaderProperty('barrel', 'x', 0)
    setShaderProperty('barrel', 'y', 0)
    setShaderProperty('barrel', 'warp', 0)
    setShaderProperty('barrel', 'barrel', 10)
    setShaderProperty('barrel', 'dist', 0.0)
    setShaderProperty('barrel', 'Xdirection', 0)
    setShaderProperty('barrel', 'Ydirection', 0)
    setShaderProperty('barrel', 'doChroma', true)

    initShader('bloom', 'BloomEffect')
    setCameraShader('game', 'bloom')
    setCameraShader('hud', 'bloom')
    setShaderProperty('bloom', 'contrast', 1.0)
    setShaderProperty('bloom', 'brightness', 0.0)
    setShaderProperty('bloom', 'effect', 15.0)
    setShaderProperty('bloom', 'strength', 0.0)

    initShader('greyscale', 'GreyscaleEffect')
    setCameraShader('game', 'greyscale')
    setCameraShader('hud', 'greyscale')
    setShaderProperty('greyscale', 'strength', 0)

    initShader('pixel', 'MosaicEffect')
    setCameraShader('game', 'pixel')
    setCameraShader('hud', 'pixel')
    setShaderProperty('pixel', 'strength', 50)

    initShader('static', 'StaticEffect') -- Effecto de statica como en expurgation OG
    setCameraShader('game', 'static')
    setCameraShader('hud', 'static')
    setShaderProperty('static', 'strength', 10)

    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    --setCameraShader('hud', 'bars')
    setShaderProperty('bars', 'effect', 0.56)
    setShaderProperty('bars', 'effect2', 0.0)
    setShaderProperty('bars', 'angle1', 0.0)
    setShaderProperty('bars', 'angle2', 0)

    initShader('vignette', 'VignetteEffect')
    setCameraShader('hud', 'vignette')
    setCameraShader('game', 'vignette')
    setShaderProperty('vignette', 'strength', 15)

    setShaderProperty('vignette', 'size', 0.3)

    makeText("tricky_text", "FUCK YOU!", 0, 0, 200)
    setActorFont("tricky_text", "tricky.ttf")
    setActorScroll(0, 0, 'tricky_text')
    setObjectCamera('tricky_text', 'game')
    center('tricky_text')
    setActorY(getActorY("tricky_text") + 50, 'tricky_text')
    setActorTextColor("tricky_text", "RED")
    setActorAlpha(0, 'tricky_text')

    makeSprite('black', '', 0, 0, 1)
    setObjectCamera('black', 'hud')
    makeGraphic('black', 4000, 2000, 'BLACK')
    actorScreenCenter('black')
    setActorAlpha(0, 'black')
end

function songStart()
    tweenShaderProperty("bars", 'effect', 0.0, stepCrochet * 0.001 * 36, "sineinout")
    tweenShaderProperty('barrel', 'zoom', 1, stepCrochet * 0.001 * 63, 'cubeInOut')
    tweenShaderProperty('barrel', 'barrel', 0, stepCrochet * 0.001 * 63, 'cubeOut')
    tweenShaderProperty('barrel', 'angle', 0, stepCrochet * 0.001 * 64, 'cubeInOut')
    tweenShaderProperty('pixel', 'strength', 0, stepCrochet * 0.001 * 64, 'backIn')
end
local time = 0
function update(elapsed)
    time = time + elapsed
    setShaderProperty('perlinmirro', 'iTime', time)
    setShaderProperty('barrel', 'iTime', time)
    setShaderProperty('static', 'iTime', time)

    if elapsed > 0 then
        setActorX(getActorX('tricky_text') + randomInt(-6, 6), "tricky_text")
        setActorY(getActorY('tricky_text') + randomInt(-6, 6), "tricky_text")
        setActorAngle(randomInt(-5, 5), "tricky_text")
    end
end
-- No Grey Punch. Grey Belt
local leftPunchNoGrey = { 80, 320, 928, 1414, 1632}
local rightPunchNoGrey = { 192, 440, 1408, 1420, 1696}

local leftPunchGrey = { 120, 342, 568, 576, 1478, 1648, 1654 }
local rightPunchGrey = { 124, 336, 348, 572, 1472, 1484, 1660}
function stepHit(curStep)

    for i = 1, #leftPunchNoGrey do
        if curStep == leftPunchNoGrey[i] - 1 then
            tweenShaderProperty('perlinmirro', 'angle', 15, stepCrochet * 0.001, 'expoIn')
            tweenShaderProperty("perlinmirro", 'warp', -0.05, stepCrochet * 0.001, "cubeIn")
        elseif curStep == leftPunchNoGrey[i] then
            tweenShaderProperty('perlinmirro', 'angle', 0, stepCrochet * 0.001 * 4, 'cubeOut')
            tweenShaderProperty("perlinmirro", 'warp', 0, stepCrochet * 0.001 * 4, "cubeOut")
        end
    end
    for i = 1, #rightPunchNoGrey do
        if curStep == rightPunchNoGrey[i] - 1 then
            tweenShaderProperty('perlinmirro', 'angle', -15, stepCrochet * 0.001, 'expoIn')
            tweenShaderProperty("perlinmirro", 'warp', -0.05, stepCrochet * 0.001, "cubeIn")
        elseif curStep == rightPunchNoGrey[i] then
            tweenShaderProperty('perlinmirro', 'angle', 0, stepCrochet * 0.001 * 4, 'cubeOut')
            tweenShaderProperty("perlinmirro", 'warp', 0, stepCrochet * 0.001 * 4, "cubeOut")
        end
    end

    for i = 1, #leftPunchGrey do
        if curStep == leftPunchGrey[i] - 1 then
            tweenShaderProperty('barrel', 'Xdirection', 1, stepCrochet * 0.001, 'cubeIn')
            tweenShaderProperty('greyscale', 'strength', 1, stepCrochet * 0.001, 'cubeOut')
            tweenShaderProperty("perlinmirro", 'warp', -0.1, stepCrochet * 0.001, "cubeIn")
        elseif curStep == leftPunchGrey[i] then
            tweenShaderProperty('barrel', 'Xdirection', 0, stepCrochet * 0.001 * 4, 'circout')
            tweenShaderProperty('greyscale', 'strength', 0, stepCrochet * 0.001 * 4, 'circout')
            tweenShaderProperty("perlinmirro", 'warp', 0, stepCrochet * 0.001 * 4, "circout")
        end
    end
    for i = 1, #rightPunchGrey do
        if curStep == rightPunchGrey[i] - 1 then
            tweenShaderProperty('barrel', 'Xdirection', -1, stepCrochet * 0.001, 'cubeIn')
            tweenShaderProperty('greyscale', 'strength', 1, stepCrochet * 0.001, 'cubeOut')
            tweenShaderProperty("perlinmirro", 'warp', -0.1, stepCrochet * 0.001, "cubeIn")
        elseif curStep == rightPunchGrey[i] then
            tweenShaderProperty('barrel', 'Xdirection', 0, stepCrochet * 0.001 * 4, 'circout')
            tweenShaderProperty('greyscale', 'strength', 0, stepCrochet * 0.001 * 4, 'circout')
            tweenShaderProperty("perlinmirro", 'warp', 0, stepCrochet * 0.001 * 4, "circout")
        end
    end

	local section = math.floor(curStep / 16)
    if curStep == 64 then
        zooms95(6,"cubeOut")
    elseif curStep == 92 then
        zooms95(4, "cubeOut")
    elseif curStep == 96 then
        zooms95(6, "cubeOut")
    elseif curStep == 108 then
        zooms95(6, "cubeOut")
    elseif curStep == 128 then
        zooms95(6, "cubeOut")
    elseif curStep == 156 then
        zooms95(4, "cubeOut")
    elseif curStep == 160 then
        zooms95(6, "cubeOut")
    elseif curStep == 172 then
        zooms95(6, "cubeOut")
    elseif curStep == 188 then
        zooms95(4, "cubeOut")
    elseif curStep == 192 then
        zooms95(6, "cubeOut")
    elseif curStep == 220 then
        zooms95(4, "cubeOut")
    elseif curStep == 224 then
        zooms95(6, "cubeOut")
    elseif curStep == 236 then
        zooms95(6, "cubeOut")
    elseif curStep == 252 then
        zooms95(4, "cubeOut")
    elseif curStep == 256 then
        zooms95(6, "cubeOut")
    elseif curStep == 264 then
        zooms95(6, "cubeOut")
    elseif curStep == 272 then
        zooms95(6, "cubeOut")
    elseif curStep == 280 then
        zooms95(4, "cubeOut")
    elseif curStep == 284 then
        zooms95(4, "cubeOut")
    elseif curStep == 288 then
        zooms95(4, "cubeOut")
    elseif curStep == 292 then
        zooms95(4, "cubeOut")
    elseif curStep == 296 then
        zooms95(4, "cubeOut")
    elseif curStep == 300 then
        zooms95(4, "cubeOut")
    elseif curStep == 304 then
        zooms95(4, "cubeOut")
    elseif curStep == 308 then
        zooms95(4, "cubeOut")
    elseif curStep == 312 then
        zooms95(2, "cubeOut")
        tweenShaderProperty("barrel", 'barrel', -0.5, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 314 then
        zooms95(2, "cubeOut")
    elseif curStep == 316 then
        zooms95(2, "cubeOut")
    elseif curStep == 318 then
        zooms95(2, "cubeOut")
        setActorAlpha(1, 'tricky_text')
    elseif curStep == 320 then
        zooms95(8, "cubeOut")
        bloomBurst(2,16,"cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
        setActorAlpha(0, 'tricky_text')
    elseif curStep == 336 then
        tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 4, "backIn")
    elseif curStep == 352 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("bars", 'effect', 0.0, stepCrochet * 0.001 * 4, "backIn")
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 384 then
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 400 then
        tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 4, "backIn")
    elseif curStep == 416 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("bars", 'effect', 0.0, stepCrochet * 0.001 * 4, "backIn")
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 448 then
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 480 then
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 512 then
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 544 then
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 568 then
        tweenShaderProperty("barrel", 'barrel', -0.1, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'zoom', 1.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'Ydirection', 0.3, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 572 then
        tweenShaderProperty("barrel", 'barrel', -0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'zoom', 1.4, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'Ydirection', 0.6, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 576 then
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 32, "quadout")
        tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * 32, "quadout")
        tweenShaderProperty("bars", 'effect', 0, stepCrochet * 0.001 * 32, "quadout")
        tweenShaderProperty("barrel", 'Ydirection', 0.0, stepCrochet * 0.001 * 32, "quadout")
    elseif curStep == 608 then
        flashCamera('hud', "#FFFFFF", 0.5)
        tweenShaderProperty('barrel', 'Xdirection', -0.3, stepCrochet * 0.001 * 4, 'cubeIn')
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 624 then
        tweenShaderProperty('barrel', 'Xdirection', 0.3, stepCrochet * 0.001 * 4, 'cubeIn')
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 640 then
        tweenShaderProperty('barrel', 'Xdirection', -0.3, stepCrochet * 0.001 * 4, 'cubeIn')
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 656 then
        tweenShaderProperty('barrel', 'Xdirection', 0.3, stepCrochet * 0.001 * 4, 'cubeIn')
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 672 then
        tweenShaderProperty('barrel', 'Xdirection', 0.0, stepCrochet * 0.001 * 4, 'cubeIn')
        tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * 32, "quadout")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 712 then
        zooms95(4, "cubeOut")
    elseif curStep == 716 then
        zooms95(4, "cubeOut")
    elseif curStep == 720 then
        zooms97(4, "cubeOut")
        tweenShaderProperty('greyscale', 'strength', 1.0, stepCrochet * 0.001 * 4, 'cubeIn')
        tweenShaderProperty("barrel", 'barrel', -0.2, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'Ydirection', -0.5, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 724 then
        zooms97(4, "cubeOut")
        tweenShaderProperty("barrel", 'barrel', -0.4, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'Ydirection', -1, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 728 then
        zooms97(4, "cubeOut")
        tweenShaderProperty("barrel", 'barrel', -0.6, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'Ydirection', -2, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 732 then
        zooms97(4, "cubeOut")
        tweenShaderProperty("barrel", 'barrel', -0.8, stepCrochet * 0.001 * 4, "cubeIn")
        tweenShaderProperty("barrel", 'Ydirection', -3, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 736 then
        tweenShaderProperty('greyscale', 'strength', 0.0, stepCrochet * 0.001 * 1, 'cubeIn')
        tweenShaderProperty("bars", 'effect', 0.0, stepCrochet * 0.001 * 4, "backIn")
        tweenShaderProperty("barrel", 'Ydirection', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('barrel', 'Xdirection', -0.3, stepCrochet * 0.001 * 4, 'cubeIn')
        bloomBurst(2, 16, "cubeOut")
    elseif curStep == 752 then
        tweenShaderProperty('barrel', 'Xdirection', 0.3, stepCrochet * 0.001 * 4, 'cubeIn')
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 768 then
        tweenShaderProperty('barrel', 'Xdirection', 0.0, stepCrochet * 0.001 * 4, 'cubeIn')
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 32, "cubeIn")
    elseif curStep == 784 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 798 then
        tweenShaderProperty("barrel", 'zoom', 1.5, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 832 then
        tweenShaderProperty("barrel", 'zoom', 2, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 848 then
        tweenShaderProperty("barrel", 'zoom', 1.5, stepCrochet * 0.001 * 4, "cubeOut")
    elseif curStep == 854 then
        tweenShaderProperty("barrel", 'zoom', 1.7, stepCrochet * 0.001 * 4, "cubeOut")
    elseif curStep == 860 then
        tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * 4, "cubeOut")
    elseif curStep == 864 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
        bloomBurst(2, 16, "cubeOut")
    elseif curStep == 896 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 928 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 960 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 992 then
        tweenShaderProperty("barrel", 'zoom', 1.5, stepCrochet * 0.001 * 8, "cubeIn")
    elseif curStep == 1000 then
        tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1008 then
        tweenShaderProperty('barrel', 'Xdirection', -0.3, stepCrochet * 0.001 * 4, 'cubeIn')
    elseif curStep == 1024 then
        tweenShaderProperty('barrel', 'Xdirection', 0.0, stepCrochet * 0.001 * 4, 'cubeOut')
    elseif curStep == 1054 then
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1072 then
        tweenShaderProperty('barrel', 'Xdirection', 0.3, stepCrochet * 0.001 * 4, 'cubeIn')
    elseif curStep == 1088 then
        tweenShaderProperty('barrel', 'Xdirection', 0.0, stepCrochet * 0.001 * 4, 'cubeOut')
        zooms97(8, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1116 then
        tweenShaderProperty("barrel", 'zoom', 3, stepCrochet * 0.001 * 4, "cubeOut")
        tweenActorProperty("black", 'alpha', 1, stepCrochet * 0.001 * 4, "cubeOut")
        tweenShaderProperty("bars", 'effect', 0.3, stepCrochet * 0.001 * 4, "cubeIn")
    elseif curStep == 1120 then
        setShaderProperty('barrel', 'zoom', 2.8)
        tweenShaderProperty("barrel", 'zoom', 3, stepCrochet * 0.001 * 16, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
        tweenActorProperty("black", 'alpha', 0, stepCrochet * 0.001 * 128, "cubeOut")
        setShaderProperty('bloom', 'brightness', -0.5)
        tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 100, "cubeOut")
    elseif curStep == 1152 then
        setShaderProperty('barrel', 'zoom', 2.8)
        tweenShaderProperty("barrel", 'zoom', 3, stepCrochet * 0.001 * 16, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1184 then
        setShaderProperty('barrel', 'zoom', 2.8)
        tweenShaderProperty("barrel", 'zoom', 3, stepCrochet * 0.001 * 16, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1216 then
        setShaderProperty('barrel', 'zoom', 2.8)
        tweenShaderProperty("barrel", 'zoom', 3, stepCrochet * 0.001 * 16, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.6)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1248 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
        tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * 112, "linear")
    elseif curStep == 1280 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1312 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1344 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1360 then
        tweenShaderProperty("bloom", 'brightness', 0, stepCrochet * 0.001 * 8, "cubeOut")
        tweenShaderProperty('barrel', 'zoom', 0.8, stepCrochet * 0.001 * 4, 'backInOut')
    elseif curStep == 1360 + 4 and not opponentPlay then
        tweenShaderProperty('barrel', 'zoom', 0.6, stepCrochet * 0.001 * 4, 'backInOut')
    elseif curStep == 1360 + 8 and not opponentPlay then
        tweenShaderProperty('barrel', 'zoom', 0.4, stepCrochet * 0.001 * 4, 'backInOut')
    elseif curStep == 1360 + 12 and not opponentPlay then
        tweenShaderProperty('barrel', 'zoom', 0.25, stepCrochet * 0.001 * 4, 'backInOut')
    elseif curStep == 1360 + 16 then
        tweenShaderProperty('barrel', 'zoom', 1, stepCrochet * 0.001 * 4, 'backInOut')
        setShaderProperty('perlinmirro', 'xRange', 0.1)
        setShaderProperty('perlinmirro', 'yRange', 0.1)
        setShaderProperty('perlinmirro', 'angleRange', 1)
        setShaderProperty('perlinmirro', 'speed', 3)
    elseif curStep == 1376 then
        bloomBurst(2, 16, "cubeOut")
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1392 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1408 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1424 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1440 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1456 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1472 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1488 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1504 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1520 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1536 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1552 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1568 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1584 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1600 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1616 then
        tweenShaderProperty("barrel", 'barrel', -0.2, stepCrochet * 0.001 * 16, "cubeOut")
    elseif curStep == 1632 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
        setShaderProperty('perlinmirro', 'xRange', 0.05)
        setShaderProperty('perlinmirro', 'yRange', 0.05)
        setShaderProperty('perlinmirro', 'angleRange', 0.5)
        setShaderProperty('perlinmirro', 'speed', 1)
    elseif curStep == 1664 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1696 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1728 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1760 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1792 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1824 then
        setShaderProperty('barrel', 'barrel', -0.3)
        tweenShaderProperty("barrel", 'barrel', 0, stepCrochet * 0.001 * 8, "cubeOut")
    elseif curStep == 1904 then
        tweenShaderProperty("bloom", 'brightness', -1, stepCrochet * 0.001 * 32, "sineout")
    elseif curStep == 10000 then
    end

    if (section >= 86 and section < 118) then
        if curStep % 8 == 0 then
            tweenShaderProperty('perlinmirro', 'zoom', 0.7, stepCrochet * 0.001 * 8, 'cubeIn')
            tweenShaderProperty("bars", 'effect', 0.3, stepCrochet * 0.001 * 8, "cubeIn")
        elseif curStep % 8 == 4 then
            tweenShaderProperty('perlinmirro', 'zoom', 1, stepCrochet * 0.001 * 8, 'cubeOut')
            tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeOut")
        end
    end
end
function beatHit(curBeat)

    
end

function bloomBurst(s, t, ease)
    setShaderProperty('bloom', 'contrast', s)
    tweenShaderProperty('bloom', 'contrast', 1, stepCrochet * 0.001 * t, ease)
end
function zooms95(t,ease)
    setShaderProperty('barrel', 'zoom', 0.95)
    tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * t, ease)
end
function zooms97(t, ease)
    setShaderProperty('barrel', 'zoom', 0.97)
    tweenShaderProperty("barrel", 'zoom', 1, stepCrochet * 0.001 * t, ease)
end

function playerTwoSing(data, time, type)
    if getHealth() - 0.008 * 1.9> 0.09 then
        setHealth(getHealth() - 0.008 * 1.9)
    else
        setHealth(0.035)
    end
end

function playerTwoSingHeld(data, time, type)
    if getHealth() - 0.008  * 1.9 > 0.09 then
        setHealth(getHealth() - 0.008 * 1.9)
    else
        setHealth(0.035)
    end
end
