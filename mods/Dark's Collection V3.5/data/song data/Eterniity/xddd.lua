

local qlol = '#000000'
local lastColor = qlol
function createPost()
    local shaders = { 
                 {"ImageFloat", "ImageFloat", {strength=0}},
        {"mirror", "BarrelBlurEffect", {zoom = 5, angle = 0, x = 0, y = 0, dist = -0.05, doChroma = true}},
         {"glitchChromatic", "glitchChromatic", {GLITCH = 0.003}},
        {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0 , angle2 = 0}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = false}},
        {"greyscale", "GreyscaleEffect", {strength = 1}},
        {"vignette", "vignette", {strength = 15, size = 0.15}},
        {"bloom", "BloomEffect", {contrast = 1 , brightness = -0.05,effect = 3, strength = 0.6}},
        {"ca", "ChromAbEffect", {strength = 0.002}}
     }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
       
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end

    setProperty('', 'centerCamera', true)
    set("dad.drawReflection",true)
    set("boyfriend.drawReflection",true)
    

    set("dad.reflectionYOffset",get("dad.y")+400)
    set("boyfriend.reflectionYOffset",get("boyfriend.y")+700)
    makeStageSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), "#000000")
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.3, 'blackBG')

end
function coloresActor(set,tueen,actor,v1,v2,v3,v4,tiempo,s,ease)
    if set then
      setActorColor(actor,v1,v2,v3,v4)
    end
    if tueen then
         tweenActorColor(actor,"CFred",v1,tiempo*0.001*s,ease)
    end
end

function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShader('mirror',value2,valor2, speed*0.001*s,ease)
    end
end
function songStart()
    mirror(false,true,"","zoom",0,0.7,4,crochet,"expoin")
   tweenShader("bars","effect",0,crochet*0.004,"expoin")
end
local perlinX,perlinY,perlinZ ,time = 0, 0, 0,0
local perlinSpeed,perlinXRange,perlinYRange,perlinZRange = 2.2, 0.075, 0.075,5
akiro,bf = false,false
   local bumpSteps = {168,172,224,228,232,236,272,276,280,282,286,312,316,356,376,380}

function update(elapsed)

       setShaderProperty("glitchChromatic","iTime",time)
     glitch = lerp(glitch, 0, elapsed * 4)
    setShaderProperty('glitchChromatic', 'GLITCH', glitch)

    if akiro then
        set("camFollow.x", get("dad.x")+400)
        set("camFollow.y", get("dad.y")+300)
    end
    if bf then
        set("camFollow.x", get("boyfriend.x")+200)
        set("camFollow.y", get("boyfriend.y")+450)
    end
    x = lerp(x, 0, elapsed * 6)
    y = lerp(y, 0, elapsed * 6)
    angle = lerp(angle,0,elapsed*6)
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
function stepHit()
    if curStep == 16 then
        bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","zoom",0,1,1.5,crochet,"cubeout")
        tweenShader("greyscale","strength",0.5,crochet*0.0015,"cubeout")
        tweenShader("bars","effect",0.07,crochet*0.0015,"cubeout")
    elseif curStep == 136 then
         tweenShader("bump","barrel",-2,crochet*0.002,"expoin")
         bloom(1,15,crochet,2,"expoin")
         mirror(false,true,"","zoom",0,3,2,crochet,"expoin")
    elseif curStep == 144 then
        tweenShader("greyscale","strength",0,crochet*0.0015,"cubeout")
         bloom(15,1,crochet,2,"cubeout")
         tweenShader("bump","barrel",0,crochet*0.001,"cubeout")
         mirror(true,true,"zoom","zoom",0,1,2,crochet,"cubeout")
    end
    if curStep == 224 then
         mirror(false,true,"","zoom",0,0.9,0.5,crochet,"cubeout")
    elseif curStep == 228 then
         mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeout")
     elseif curStep == 232 then
         mirror(false,true,"","zoom",0,0.7,0.5,crochet,"cubeout")
     elseif curStep == 236 then
        tweenShader("bump","barrel",-2,crochet*0.001,"expoin")
         bloom(1,15,crochet,1,"expoin")
         mirror(false,true,"","zoom",0,0.6,0.5,crochet,"cubeout")
     elseif curStep == 240 then
        bloom(15,1,crochet,2,"cubeout")
         tweenShader("bump","barrel",0,crochet*0.001,"cubeout")
         mirror(false,true,"","zoom",0,1,2,crochet,"cubeout")
     elseif curStep == 252 or curStep == 300 then
        mirror(false,true,"","zoom",0,0.7,1,crochet,"cubein")
     elseif curStep == 268 or curStep == 284 or curStep == 348 then
         tweenShader("greyscale","strength",1,crochet*0.001,"expoin")
        mirror(false,true,"","zoom",0,1,1,crochet,"expoIn")
     elseif curStep == 272 then
        --coloresActor(false,true,"gfCharacter1",255,255,255,0,crochet,2,"expoin")
       -- coloresActor(false,true,"gfCharacter0",255,255,255,0,crochet,2,"expoin")
       --  coloresActor(false,true,"boyfriend",255,255,255,0,crochet,2,"expoin")
       -- coloresActor(false,true,"dad",255,255,255,0,crochet,2,"expoin")
        tween("blackBG",{alpha = 1},crochet*0.002,"expoIn")
         tweenShader("bump","barrel",-2,crochet*0.004,"expoin")
         bloom(1,15,crochet,4,"expoin")
      tweenShader("greyscale","strength",0,crochet*0.001,"cubeout")
     elseif curStep == 280  then
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeout")
     elseif curStep == 288 then
         tween("blackBG",{alpha = 0.3},crochet*0.002,"cubeout")
        -- coloresActor(false,true,"gfCharacter1",255,255,255,1,crochet,2,"cubeout")
        --coloresActor(false,true,"gfCharacter0",255,255,255,1,crochet,2,"cubeout")
       --  coloresActor(false,true,"boyfriend",255,255,255,1,crochet,2,"cubeout")
       -- coloresActor(false,true,"dad",255,255,255,1,crochet,2,"cubeout")
         tweenShader("bump","barrel",0,crochet*0.001,"cubeout")
         bloom(15,1,crochet,2,"cubeout")
      tweenShader("greyscale","strength",0,crochet*0.001,"cubeout")
     elseif curStep == 352 then
           glitch,angle = 1,25
          mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeout")
     elseif curStep == 354 then
        tweenShader("greyscale","strength",0,crochet*0.0005,"expoin")
          mirror(false,true,"","zoom",0,1,0.5,crochet,"expoin")
     elseif curStep == 356 then
         bloom(4,1,crochet,1,"cubeout")
    end

    for _,step in ipairs(bumpSteps) do
        if curStep == step then
            bump()
            glitch = 0.35
        end
    end

    if (curStep >= 144 and curStep < 168) or
    (curStep >= 176 and curStep < 224) or
    (curStep >= 240 and curStep < 272) or
    (curStep >= 288 and curStep < 312) or
    (curStep >= 320 and curStep < 374) then

        local a = curStep % 16

        if a == 0 or a == 10 then
            bump()
        elseif a == 4 then
            angle = 5
        elseif a == 12 then
            angle = -5
        end
    end
end
function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end
function bump()
                 st(true,true,'ImageFloat','strength','strength',1,0,1,crochet,"cubeOut")
              x = 0.015
            st(true,true,'bump','zoom','zoom',0.8,1,1.5,crochet,"cubeOut")
end