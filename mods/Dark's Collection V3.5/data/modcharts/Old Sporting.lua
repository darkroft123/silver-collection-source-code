function hud(s,step,c,ease)
    tween("healthBar",{alpha = s},step*0.001*c,ease)
    tween("healthBarBG",{alpha = s},step*0.001*c,ease)
    tween("iconP1",{alpha = s},step*0.001*c,ease)
    tween("iconP2",{alpha = s},step*0.001*c,ease)
    tween("scoreTxt",{alpha = s},step*0.001*c,ease)
    tween("timeBar",{alpha = s},step*0.001*c,ease)
    tween("ratingText",{alpha = s},step*0.001*c,ease)
end
local ts
function createPost()
    ts = tweenShader
      hud(0, crochet,1, 'cubeOut')
    makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0, 'blackBG')
    setActorLayer('blackBG', getActorLayer('girlfriend'))
 
    local shaders = { 
         {"GreyscaleEffect", "GreyscaleEffect", {strength = 1}},
        {"mirror", "BarrelBlurEffect", {zoom = 1.25, angle = 0, x = 0, y = 0, barrel = 0,Ydirection = 0,Xdirection = 0, doChroma = true}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0,Ydirection = 0,Xdirection = 0, doChroma = false}},
        {"BloomEffect", "BloomEffect", {contrast = 1.25 , brightness = 0}},
        {"zoomblur", "AnotherBlur", {amt = 2}},
        {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0 , angle2 = 0}},
        {"pixel", "MosaicEffect", {strength = 0}},
       -- {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0,Ydirection = 0,Xdirection = 0, doChroma = false}},
        {"vignette", "vignette", {strength = 15, size = 0.3}},
        {"goodchrom", "goodchrom", {amount = 1,Chrom = true}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
    
end
local ranges = {
    {128, 192, 16},
    {192, 224, 8},
    {224, 240, 4},
}

local perlinX,perlinY,perlinZ ,time = 0, 0, 0,0
local perlinSpeed,perlinXRange,perlinYRange,perlinZRange = 2.5, 0.095, 0.095,5
local bf,matt = false,false
function update(elapsed)
    time = time + elapsed
    zoom = lerp(zoom, 1, elapsed * 5)
    setShaderProperty('bump', 'zoom', zoom)
    if matt then
        set("camFollow.x", getActorX("dad") + 250)
        set("camFollow.y", getActorY("dad") + 250)
        set("defaultCamZoom", 1)
    elseif bf then
        set("camFollow.x", getActorX("boyfriend") + 250)
        set("camFollow.y", getActorY("boyfriend") + 150)
        set("defaultCamZoom", 1)
    end
     x = lerp(x, 0, elapsed * 8)
    y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle,0,elapsed*8)
    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed
    perlinZ = perlinZ + elapsed * math.random() * perlinSpeed
    local perlinOffsetX = (-0.5 + perlin(perlinX, 0, 0)) * perlinXRange
    local perlinOffsetY = (-0.5 + perlin(0, perlinY, 0)) * perlinYRange
    local perlinOffsetZ = (-0.5 + perlin(0, 0, perlinZ)) * perlinZRange
    setShaderProperty('bump', 'x', x + perlinOffsetX)
    setShaderProperty('bump', 'y', y + perlinOffsetY)
    setShaderProperty('bump', 'angle', angle + perlinOffsetZ)
end

function startSong()
    ts('mirror','zoom',1, crochet*0.032)
    ts('zoomblur','amt',0, crochet*0.032)
    ts('bars','effect',0.07, crochet*0.032,"cubeOut")
end
function BloomEffect(contrast,value1,speed,curStep,ease)
	setShaderProperty("BloomEffect","contrast",contrast)
	ts("BloomEffect","contrast",value1,speed*0.001*curStep,ease)

    setShaderProperty("BloomEffect","brightness",-0.2)
	ts("BloomEffect","brightness",0,speed*0.001*curStep,ease)
end
function stepHit()
    if curStep == 112 then
        ts('mirror','barrel',-1, crochet*0.004,"cubeIn")
        ts('BloomEffect','contrast',4, crochet*0.004,"cubeIn")
    elseif curStep == 128 then
        ts('mirror','barrel',0, crochet*0.002,"cubeOut")
        ts('GreyscaleEffect','strength',0, crochet*0.032,"cubeIn")
        ts('BloomEffect','contrast',1.15, crochet*0.004,"cubeOut")
    elseif curStep == 188 then
        zoom = 0.87
    elseif curStep == 240 then
        ts('mirror','zoom',2, crochet*0.002,"cubeOut")
        ts('mirror','angle',-180, crochet*0.004,"cubeIn")
    elseif curStep == 248 then
        ts('mirror','zoom',0.8, crochet*0.002,"cubeIn")
    elseif curStep == 256 then
        hud(1, crochet,8, 'cubeOut')
        BloomEffect(4,1.25,crochet,2,"cubeOut")
        ts('mirror','angle',-360, crochet*0.002,"cubeOut")
        ts('mirror','zoom',1, crochet*0.002,"cubeOut")
    elseif curStep == 496 then
        setShaderProperty("mirror","angle",0)
          ts('GreyscaleEffect','strength',1, crochet*0.002,"cubeOut")
        ts('mirror','angle',-15, crochet*0.002,"cubeOut")
        ts('mirror','zoom',0.7, crochet*0.002,"cubeOut")
    elseif curStep == 504 then
          ts('mirror','angle',25, crochet*0.001,"quadOut")
        ts('mirror','zoom',2, crochet*0.001,"quadOut")
     elseif curStep == 508 then
          ts('mirror','angle',180, crochet*0.001,"cubeIn")
        ts('mirror','zoom',1, crochet*0.001,"cubeIn")
     elseif curStep == 512 then
        matt = true
        ts('GreyscaleEffect','strength',0, crochet*0.002,"cubeOut")
       BloomEffect(4,1.25,crochet,2,"cubeOut")
        ts('mirror','angle',360, crochet*0.003,"cubeOut")
     elseif curStep == 576 then
        bf,matt = true,false
     elseif curStep == 640 then
        bf = false
    set("defaultCamZoom", 0.6)
     elseif curStep == 656 then
         ts('mirror','zoom',2, crochet*0.002,"cubeOut")
     elseif curStep == 672 then
        ts('BloomEffect','contrast',0, crochet*0.004)
         ts('GreyscaleEffect','strength',1, crochet*0.004,"cubeIn")
         ts('mirror','zoom',3, crochet*0.002,"cubeOut")
     elseif curStep == 680 then
            ts('mirror','zoom',1, crochet*0.002,"cubeIn")
     elseif curStep == 688 then
        BloomEffect(4,1.25,crochet,2,"cubeOut")
            ts('GreyscaleEffect','strength',0, crochet*0.004)
        elseif curStep == 736 then
            ts('GreyscaleEffect','strength',1, crochet*0.004,"cubeOut")
            ts('mirror','zoom',3, crochet*0.004,"cubeOut")
        ts('zoomblur','amt',2, crochet*0.004,"cubeOut")
        elseif curStep == 752 then
            ts('BloomEffect','contrast',0, crochet*0.004)
              ts('mirror','zoom',1, crochet*0.004,"cubeIn")
        elseif curStep == 768 then
            --ts('mirror','barrel',-1, crochet*0.002,"cubeOut")
            ts('GreyscaleEffect','strength',0, crochet*0.004)
             BloomEffect(4,1.25,crochet,2,"cubeOut")
           ts('zoomblur','amt',0, crochet*0.002,"cubeOut")
           set("defaultCamZoom", 0.6)
        elseif curStep == 1024 or curStep == 1088 or curStep == 1152 or curStep == 1216 or curStep == 1856 then
            if curStep == 1216 then
                ts('GreyscaleEffect','strength',1, crochet*0.016,"cubeIn")
                 ts('mirror','barrel',1, crochet*0.016,"cubeIn")

            end
             BloomEffect(4,1.25,crochet,4,"cubeOut")
          elseif curStep == 1264 then
             ts('BloomEffect','contrast',0, crochet*0.004)
            ts('mirror','zoom',2, crochet*0.002,"cubeOut")
          elseif curStep == 1272 then
             ts('mirror','zoom',0.5, crochet*0.002,"cubeIn")
          elseif curStep == 1280 then
            matt = true
             ts('mirror','barrel',0, crochet*0.002,"cubeOut")
             setShaderProperty("zoomblur","amt",3)
             ts('zoomblur','amt',0, crochet*0.032)
            ts('GreyscaleEffect','strength',0, crochet*0.032,"cubeIn")
            ts('BloomEffect','contrast',1, crochet*0.032)
            ts('mirror','zoom',1, crochet*0.032)
          elseif curStep == 1344 then
            bf,matt = true,false
          elseif curStep == 1472 then
            ts('mirror','zoom',2, crochet*0.012,"cubeIn")
          elseif curStep == 1408 or curStep == 1776 then
            bf = false
            set("defaultCamZoom", 0.6)
          elseif curStep == 1516 then
            ts('bars','effect2',0.1, crochet*0.001,"cubeIn")
          elseif curStep == 1520 then
             ts('BloomEffect','contrast',0, crochet*0.003)
            ts('bars','effect',0.2, crochet*0.001,"cubeIn")
            ts('mirror','zoom',0, crochet*0.004,"cubeIn")
            ts('mirror','angle',-90, crochet*0.004,"cubeIn")
             ts('pixel','strength',50, crochet*0.004,"cubeIn")
        elseif curStep == 1524 then
            ts('bars','effect2',0.3, crochet*0.001,"cubeIn")
          elseif curStep == 1528 then
            ts('bars','effect',0.3, crochet*0.001,"cubeIn")
          elseif curStep == 1532 then
            ts('bars','effect2',0.5, crochet*0.001,"cubeIn")
             ts('bars','effect',0.5, crochet*0.001,"cubeIn")
          elseif curStep == 1536 then
             matt = true
                set("cameraSpeed", 3)
               BloomEffect(4,1.25,crochet,4,"cubeOut")
            ts('bars','effect',0, crochet*0.001,"cubeOut")
            ts('bars','effect2',0.2, crochet*0.002,"cubeOut")
            ts('pixel','strength',5, crochet*0.002,"cubeOut")
              setShaderProperty("mirror","angle",90)
            ts('mirror','angle',0, crochet*0.002,"cubeOut")
            ts('mirror','zoom',1, crochet*0.004,"cubeOut")
          elseif curStep == 1568 or curStep == 1648 then
             setShaderProperty("mirror","angle",15)
             ts('mirror','angle',0, crochet*0.002,"cubeOut")
            elseif curStep == 1584 or curStep == 1632 then
             setShaderProperty("mirror","angle",-15)
             ts('mirror','angle',0, crochet*0.002,"cubeOut")
              elseif curStep == 1592 or curStep == 1656 or curStep == 1720 then
                ts('bars','effect2',0.55, crochet*0.002,"cubeIn")
              elseif curStep == 1600 or curStep == 1664 or curStep == 1728 then
                if curStep == 1600 or curStep == 1728 then
                bf,matt = true,false
                elseif curStep == 1664 then
                    matt,bf = true,false
                end
                ts('bars','effect2',0.2, crochet*0.002,"cubeOut")
            elseif curStep == 1784 then
                 ts('bars','effect2',0.55, crochet*0.002,"cubeIn")
                 ts('BloomEffect','contrast',0, crochet*0.002)
                 ts('mirror','zoom',3, crochet*0.002,"cubeIn")
            elseif curStep == 1788 then
                
                ts('bars','effect2',0, crochet*0.002,"cubeOut")
                ts('bars','effect',0.07, crochet*0.002,"cubeOut")
             ts('mirror','angle',-90, crochet*0.001,"cubeIn")
             ts('GreyscaleEffect','strength',1, crochet*0.001,"cubeIn")
             ts('pixel','strength',0, crochet*0.001,"cubeIn")
            elseif curStep == 1792 then
                ts('mirror','angle',0, crochet*0.008,"cubeOut")
                 ts('mirror','barrel',0, crochet*0.002,"cubeOut")
             setShaderProperty("zoomblur","amt",3)
             ts('zoomblur','amt',0, crochet*0.016,"cubeIn")
            ts('GreyscaleEffect','strength',0, crochet*0.016,"cubeIn")
            ts('BloomEffect','contrast',1, crochet*0.016)
            ts('mirror','zoom',1, crochet*0.016)
              set("cameraSpeed", 1)
            elseif curStep == 2016 or curStep == 2272 then
                ts('mirror','zoom',3, crochet*0.004,"cubeOut")
            elseif curStep == 2032 or curStep == 2288 then
            ts('zoomblur','amt',3, crochet*0.004)
            ts('GreyscaleEffect','strength',1, crochet*0.004)
                 ts('mirror','zoom',1, crochet*0.004,"cubeIn")
                 ts('mirror','y',6, crochet*0.004,"cubeIn")
            elseif curStep == 2048 then
                
                flashCamera("game","Black",crochet*0.016)
                ts('zoomblur','amt',0, crochet*0.032)
            ts('GreyscaleEffect','strength',0, crochet*0.032)
            elseif curStep == 2304 then
                  hud(1, crochet,8, 'cubeOut')
        BloomEffect(4,1.25,crochet,2,"cubeOut")
                        flashCamera("game","",crochet*0.002)
                ts('zoomblur','amt',0, crochet*0.002)
            ts('GreyscaleEffect','strength',0, crochet*0.002)
        ts('mirror','zoom',1, crochet*0.002,"cubeOut")
    end 

     if curStep >= 2048 and curStep < 2272 then
       local s = curStep % 32
        local angle = 0

        if s == 0 or s == 16 or s == 28 then
            angle = 15
        elseif s == 8 or s == 22 then
            angle = -15
        end

        if angle ~= 0 then
            setShaderProperty("mirror", "angle", angle)
            ts("mirror", "angle", 0, crochet * 0.002, "cubeOut")
        end
     end

     if curStep >= 768 and curStep < 1264 then
        if curStep % 32 == 8 then
             ts('mirror','zoom',0.8, crochet*0.002,"cubeIn")
        elseif curStep % 32 == 16 then
             ts('mirror','zoom',1, crochet*0.002,"cubeOut")
        end
     end

    for _, r in ipairs(ranges) do
        local start, finish, interval = r[1], r[2], r[3]
        if curStep >= start and curStep < finish and curStep % interval == 0 then
            zoom = 0.87
        end
    end
   if curStep >= 256 and curStep < 496 then
        local lol = curStep - 16
        local hits = {0, 12, 20, 28, 32, 44, 52, 60}
        for _, v in ipairs(hits) do
            if lol % 64 == v then
                zoom = 0.87
            end
        end
        if lol % 128 == 62 then
            zoom = 0.87
        end
        if curStep % 16 == 0 then
           set("defaultCamZoom", math.random() * 0.3 + 0.5)

        end
    end

end