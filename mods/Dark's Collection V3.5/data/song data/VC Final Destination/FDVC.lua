local numbersXD = {
    {beats = {24, 280, 648}, num = "uno"},
    {beats = {26, 282, 650}, num = "dos"},
    {beats = {28, 284, 652}, num = "tres"},
    {beats = {30, 286, 654}, num = "cuatro"}
}

function createPost()
    setCamZoom(0.6)

    makeSprite('WhiteBG', 'WhiteBox', 0, 0)
	makeGraphic('WhiteBG', 2500, 2000, '#FFFFFF')
    setActorLayer('WhiteBG', getActorLayer('gf'))
    setActorAlpha(0, 'WhiteBG')
    setActorScroll(0,0,'WhiteBG')
    screenCenter('WhiteBG')

    local shadersConfig = {
        {tag = "mirror", shader = "MirrorRepeatWarpEffect", cameras = {'game', 'hud'}, props = {zoom = 0, angle = 0, x = 0, y = 0}},
        {tag = "gameMirror", shader = "MirrorRepeatWarpEffect", cameras = {'game'}, props = {zoom = 1, angle = 0, x = 0, y = 0, warp = 0}},
        {tag = "bloom", shader = "BloomEffect", cameras = {'game', 'hud'}, props = {contrast = 0}},
        {tag = "extraBloom", shader = "BloomEffect", cameras = {"game"}, props = {contrast = 1}},
        {tag = "bars", shader = "bars", cameras = {'game'}, props = {effect = 0}}
    }

    local counts = {
        {tag = "uno", path = "uno voiid"},
        {tag = "dos", path = "dos voiid"},
        {tag = "tres", path = "tres voiid"},
        {tag = "cuatro", path = "cuatro voiid"}
    }

    for _, s in ipairs(shadersConfig) do
        initShader(s.tag, s.shader)

        if s.cameras then
            for _, cam in ipairs(s.cameras) do
                setCameraShader(cam, s.tag)
            end
        end

        if s.props then
            for prop, value in pairs(s.props) do
                setShaderProperty(s.tag, prop, value)
            end
        end
    end

    for _, a in ipairs(counts) do
        makeSprite(a.tag, a.path)
        center(a.tag)
        setObjectCameras(a.tag, "hud")
        set(a.tag .. ".alpha", 0)
    end

    set('bfCharacter1.alpha', 0)
end
local flashContrastSteps = {80, 112, 240, 248, 256, 384, 640, 696, 768, 960, 1120, 1136, 1216, 1280, 1344, 1920, 1984, 2112, 2160}
local camFlash = {128, 896, 1152, 1408, 1856, 2368, 2624, 2880, 3136}
local shakeOnDad = false
local mattFlipAnims = false

function silhouettes(enable)
    local characters = {'bfCharacter0', 'dadCharacter0', 'dadCharacter1'} --its an event but fuck it xd
    if enable then
        for _, chars in ipairs(characters) do
            setActorColor(chars, 0, 0, 0, 255)
        end
        set('WhiteBG.alpha', 1)
    else
        set("WhiteBG.alpha", 0)
        for _, chars in ipairs(characters) do
            setActorColor(chars, 255, 255, 255, 0)
        end
    end
end

function songStart()
    local beat = crochet*0.001
    tweenShaderProperty("bloom", 'contrast', 1, beat*16, "cubeInOut")
    tweenShaderProperty("mirror", "zoom", 1, beat*16, "cubeInOut")
end

function playerTwoSing(data, time, note)
    if shakeOnDad then
        screenShake(0.04, 1, true, "both", "cubeOut")
    end

    --ya fue putos offsets
    if mattFlipAnims then
        if data == 5 then
            playCharAnim("dadCharacter1", "singRIGHT", true)
        elseif data == 8 then
            playCharAnim("dadCharacter1", "singLEFT", true)
        end
    end
end

function playerTwoSingHeld(data, time, note)
    if mattFlipAnims then
        if data == 5 then
            playCharAnim("dadCharacter1", "singRIGHT", true)
        elseif data == 8 then
            playCharAnim("dadCharacter1", "singLEFT", true)
        end
    end
end

function onEvent(n, p, a1, a2)
    if n == "Add Camera Zoom" then
        screenShake(0.04, 8, true, "both", "cubeOut")
    end
end

function num(val)
    set(val ..".alpha", 1)
    tween(val, {alpha = 0}, crochet*0.001*2, "cubeOut")
end

function stepHit(step)
    local beat = crochet*0.001
    for _, s in ipairs(flashContrastSteps) do
        if step == s then
            setShaderProperty("bloom", 'contrast', 1.5)
            tweenShaderProperty("bloom", 'contrast', 1, beat*2, "cubeInOut")
        end
    end

    for _, s in ipairs(camFlash) do
        if step == s then
            flashCamera("game") --ggs el resto de params te los pone el engine
        end
    end

    if step == 96 or step == 104 or step == 112 or step == 120 then
        tweenShaderProperty("mirror", "zoom", 1.3, beat, "cubeOut")
    elseif step == 100 or step == 108 or step == 116 or step == 124 then
        tweenShaderProperty("mirror", "zoom", 1, beat, "cubeIn")
    elseif step == 240 or step == 248 then
        setShaderProperty("gameMirror", "x", 0)
        tweenShaderProperty("gameMirror", "x", 2, beat*2, "backOut")
    elseif step == 416 then
        tweenShaderProperty("mirror", "zoom", 1.5, beat*2, "cubeOut")
    elseif step == 416 + 8 then
        tweenShaderProperty("mirror", "zoom", 1, beat*2, "cubeOut")
    elseif step == 504 then
        tweenShaderProperty("mirror", "zoom", 1.5, beat, "quadOut")
        tweenShaderProperty("gameMirror", "x", 0, beat*2, "circIn")
    elseif step == 512 then
        tweenShaderProperty("mirror", "zoom", 1, beat, "cubeOut")
    elseif step == 560 then
        tweenShaderProperty("mirror", "zoom", 1.5, beat*2, "cubeOut")
    elseif step == 568 then
        tweenShaderProperty("mirror", "zoom", 1, beat*2, "cubeIn")
    elseif step == 896 then
        tweenShaderProperty("gameMirror", "zoom", 0.8, beat*2, "cubeOut")
    elseif step == 1152 then
        setShaderProperty("extraBloom", "contrast", 1.5)
    elseif step == 1216 or step == 1344 or step == 2688 or step == 2816 then
        tween("bfCharacter1", {alpha = 0.6}, beat*2, "cubeInOut")
    elseif step == 1280 or step == 1408 or step == 2752 or step == 2880 then
        tween("bfCharacter1", {alpha = 0}, beat*2, "cubeInOut")
    elseif step == 1408 then
        setShaderProperty("extraBloom", "contrast", 1)
    elseif step == 1456 then
        tweenShaderProperty("extraBloom", "contrast", 0, beat*3, "cubeInOut")
        tweenShaderProperty("gameMirror", "zoom", 1, beat, "linear")
    elseif step == 1464 then
        set("dadCharacter0.alpha", 0)
        set("dadCharacter1.alpha", 0)
        set("bfCharacter0.alpha", 0)
        set("gf.alpha", 0)
        set("dadCharacter1.flipX", true)
        mattFlipAnims = true
        set("bfCharacter0.x", get("bfCharacter0.x") - 700)
        set("dadCharacter1.x", get("bfCharacter0.x") + 700)
    elseif step == 1472 then
        silhouettes(true)
        tweenShaderProperty("extraBloom", "contrast", 1, beat*2, "cubeOut")
        hudTween(0, 2, crochet, "cubeOut")
    elseif step == 1536 or step == 1600 or step == 1664 or step == 1728 or step == 1792 then
        setShaderProperty("extraBloom", "contrast", 0)
        tweenShaderProperty("extraBloom", "contrast", 1, beat*4, "cubeOut")
        set("hud.alpha", 0)
        tween("hud", {alpha = 1}, beat*4, "cubeOut")
    elseif step == 1856 then
        mattFlipAnims = false
    elseif step == 1888 then
        tweenShaderProperty("mirror", "zoom", 1.5, beat*4, "cubeOut")
    elseif step == 1904 then
        tweenShaderProperty("mirror", "zoom", 1, beat*4, "cubeOut")
    elseif step == 1976 then
        tweenShaderProperty("gameMirror", "angle", 360, beat*4, "backInOut")
    elseif step == 2344 then
        tweenShaderProperty("extraBloom", "brightness", 1, beat*6, "cubeIn")
    elseif step == 2368 then
        tweenShaderProperty("extraBloom", "brightness", 0, beat*4, "cubeInOut")
        tweenShaderProperty("gameMirror", "zoom", 0.8, beat*3, "cubeIn")
    elseif step == 2480 then
        tweenShaderProperty("mirror", "zoom", 1.5, beat*2, "cubeOut")
    elseif step == 2488 then
        tweenShaderProperty("mirror", "zoom", 1, beat*2, "expoIn")
    elseif step == 2592 or step == 2600 or step == 2608 or step == 2616 then
        tweenShaderProperty("mirror", "zoom", 1.5, beat, "cubeOut")
    elseif step == 2596 or step == 2604 or step == 2612 or step == 2620 then
        tweenShaderProperty("mirror", "zoom", 1, beat, "cubeIn")
    elseif step == 2624 then
        tweenShaderProperty("gameMirror", "zoom", 1, beat*3, "cubeOut")
        setShaderProperty("extraBloom", "contrast", 1.5)
    elseif step == 2881 then
        setShaderProperty("extraBloom", "contrast", 1)
    elseif step == 3137 then
        tween("dadCharacter0", {x = get("dadCharacter0.x") - 700, alpha = 0}, beat*8, "cubeOut")
        tween("dadCharacter1", {x = get("dadCharacter1.x") - 700, alpha = 0}, beat*8, "cubeOut")
        tween("bfCharacter0", {x = get("bfCharacter0.x") + 700, alpha = 0}, beat*8, "cubeOut")
        tween("game", {alpha = 0}, beat*8, "cubeOut")
    end
end

function beatHit(beatTime)
    local beat = crochet*0.001
    for _, item in ipairs(numbersXD) do
        for _, b in ipairs(item.beats) do
            if beatTime == b then
                num(item.num) 
            end
        end
    end
    if beatTime == 368 then
        tween("dadCharacter0", {alpha = 1}, beat*2, "cubeInOut")
    elseif beatTime == 376 then
        tween("bfCharacter0", {alpha = 1}, beat*2, "cubeInOut")
    elseif beatTime == 384 then
        tween("dadCharacter1", {alpha = 1}, beat*2, "cubeInOut")
    elseif beatTime == 448 then
        shakeOnDad = true
    elseif beatTime == 456 then
        shakeOnDad = false
    elseif beatTime == 464 then
        silhouettes(false)
        set("gf.alpha", 1)
        set("dadCharacter1.flipX", false)
        set("bfCharacter0.x", get("bfCharacter0.x") + 700)
        set("dadCharacter1.x", get("bfCharacter0.x") - 1200)
        hudTween(1, 2, crochet, "cubeOut")
    end
end