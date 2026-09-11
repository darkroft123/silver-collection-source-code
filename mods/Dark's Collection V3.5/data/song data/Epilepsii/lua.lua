function createPost()
    hudTween(0, crochet, 1, "quadOut")
    setCamZoom(1)

    local shaders = {
       
        {"bloom", "BloomEffect", {contrast = 1.5, brightness = -0.1, effect = 1, strength = 0}},
         {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = -0.05, doChroma = false}},
        {"mirror", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0,dist = 0}},
        
        
       {"bars", "bars", {effect = 0.55, effect2 = 0, angle1 = 0, angle2 = 0}},
        {"2", "glitchchromatic2", {density = 0.001}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader("game", name)

        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShaderProperty('mirror',value2,valor2, speed*0.001*s,ease)
    end
end
local time = 0
local glitchTimer = 0
local nextChange = 0.2

local baseGlitch = 0.007
local currentGlitch = 0.007
local targetGlitch = 0.007


local mirrorGlitch = false
local mirrorTimer = 0
local mirrorSpeed = 0.08

function update(elapsed)
    time = time + elapsed
    glitchTimer = glitchTimer + elapsed

    setShaderProperty("2", "iTime", time)

    if glitchTimer >= nextChange then
        glitchTimer = 0

        local extra = math.random(0, 10) / 1000
        targetGlitch = baseGlitch + extra

        nextChange = math.random(10, 40) / 100
    end

    currentGlitch = lerp(currentGlitch, targetGlitch, elapsed * 4)

    if currentGlitch < baseGlitch then
        currentGlitch = baseGlitch
    end
    mirrorTimer = mirrorTimer + elapsed

    if mirrorGlitch then
        if mirrorTimer >= mirrorSpeed then
            mirrorTimer = 0

            setShaderProperty("bump", "x", math.random(-50,50)/100)
            setShaderProperty("bump", "y", math.random(-50,50)/100)
            setShaderProperty("bump", "angle", math.random(-360,360))
        end
    else
  
        setShaderProperty("bump", "x", 0)
        setShaderProperty("bump", "y", 0)
        setShaderProperty("bump", "angle", 0)
    end
    setShaderProperty("2", "density", currentGlitch)
end

function startSong()
     tweenCameraZoom(0.65,crochet*0.004,"cubeOut")
    tweenShader("bars", "effect", 0.07, crochet * 0.002, "quadOut")
end
local glitchSteps = {
    [112] = 0.015,
    [124] = 0.02,
    [128] = 0,
    [256] = 0.01,
    [496] = 0.025,
    [500] = 0.035,
    [502] = 0.01,
    [507] = 0.03,
    [512] = 0,
    [768] = 0.01,
    [882] = 0.025,
    [884] = 0,
    [887] = 0.02,
    [890] = 0,
    [892] = 0.035,
    [896] = 0.01,
    [1100] = 0.04,
    [1104] = 0.01
}
function bloomBurst(s, t, ease)

    setShaderProperty('bloom', 'strength', s)
    tweenShader('bloom', 'strength', 0.2, stepCrochet * 0.001 * t, ease)
end
function stepHit()
    local val = glitchSteps[curStep]
    if val ~= nil then
        baseGlitch = val
        if targetGlitch < baseGlitch then
            targetGlitch = baseGlitch
        end
    end
  
    if curStep == 56 or curStep == 120 or curStep == 312  or curStep == 376  or curStep == 568
     or curStep == 696 or curStep == 824  or curStep == 984 then
         tweenShader("bloom", "strength",5, crochet * 0.002, "expoin")
            mirror(true,true,"angle","angle",0,180,2,crochet,"expoin")
            if curStep == 120 then
             tweenShader("bars", "effect", 0.55, crochet * 0.002, "expoin")
            end
    elseif curStep == 64 or curStep == 128 or curStep == 320  or curStep == 384   or curStep == 576 
     or curStep == 704 or curStep == 832  or curStep == 992 then
         tweenShader("bars", "effect", 0.07, crochet * 0.002, "quadOut")
         tweenShader("bloom", "strength",0, crochet * 0.002, "cubeout")
        mirror(false,true,"","angle",0,360,1.5,crochet,"cubeout")
    elseif curStep == 88 then
        
         tweenCamOffset(-650,50,crochet,1.5,"cubeInOut")
         tweenCameraZoom(0.75,crochet*0.0015,"cubeInOut")
    elseif curStep == 98 then
        tweenCameraZoom(0.6,crochet*0.004,"cubeOut")
     tweenCamOffset(0,0,crochet,2,"cubeInOut")
    end
    if curStep == 128 then
        hudTween(1, crochet, 3, "quadOut")
         bloomBurst(5, 6, "cubeOut")
              tweenCameraZoom(0.5,crochet*0.004,"cubeOut")
    elseif curStep == 168 or curStep == 424 or curStep == 808 then
        mirror(false,true,"","zoom",0,0.9,0.5,crochet,"cubeOut")
     elseif curStep == 171 or curStep == 427 or curStep == 811 then
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeOut")
         elseif curStep == 174 or curStep == 430 or curStep == 814 then
        mirror(false,true,"","zoom",0,0.6,0.5,crochet,"cubeOut")
         elseif curStep == 184 then
        mirror(false,true,"","zoom",0,1,3,crochet,"backinout")
     end
     if curStep == 240 or curStep == 752 then
         tweenShader("bars", "effect", 0.2, crochet * 0.002, "quadOut")
        mirror(false,true,"","zoom",0,2.5,2,crochet,"cubeout")
     elseif curStep == 248  or curStep == 760 then
         tweenShader("bars", "effect", 0.55, crochet * 0.002, "cubein")
          mirror(true,true,"y","y",0,4,4,crochet,"cubeInout")
        mirror(false,true,"","zoom",0,0,2,crochet,"cubein")
     elseif curStep == 256  or curStep == 768 then
        hudTween(0, crochet, 2, "quadOut")
         bloomBurst(5, 6, "cubeOut")
          tweenShader("bars", "effect", 0.1, crochet * 0.001, "quadOut")
        mirror(true,true,"zoom","zoom",1.5,1,2,crochet,"cubeout")
     end
   if curStep == 256 or curStep == 768 then
        tweenCameraZoom(0.8, crochet * 0.001, "cubeOut")
        setCamOffset(-250, 150)

    elseif curStep == 312 or curStep == 824 then
        tweenCameraZoom(0.6, crochet * 0.004, "cubeOut")
        tweenCamOffset(250, 0, crochet, 4, "cubeInOut")

    elseif curStep == 376 or curStep == 888 then
        tweenCameraZoom(0.55, crochet * 0.004, "cubeInOut")
        tweenCamOffset(0, 0, crochet, 4, "cubeInOut")

    elseif curStep == 440 or curStep == 446  then
        setCamOffset(-350, 150)
        tweenCameraZoom(0.7, crochet * 0.004, "backinout")

    elseif curStep == 443 then
        setCamOffset(0, 150)

    elseif curStep == 448 or curStep == 832 then
        mirror(false, true, "", "zoom", 0, 1, 2, crochet, "cubeout")
        tweenCamOffset(0, 0, crochet, 2, "cubeout")

    elseif curStep == 504 or curStep == 888 then
        tweenShader("bars", "effect", 0.55, crochet * 0.002, "expoin")
        mirror(false, true, "", "zoom", 1, 2, 2, crochet, "expoin")

    elseif curStep == 498 or curStep == 502 or curStep == 509
        or curStep == 882 or curStep == 887 or curStep == 892
        or curStep == 1056 then
        mirrorGlitch = true

    elseif curStep == 500 or curStep == 506 or curStep == 512
        or curStep == 885 or curStep == 890  or curStep == 896 then
        mirrorGlitch = false
    end
    if curStep == 512 or curStep == 896 then
          tweenCameraZoom(0.55,crochet*0.002,"cubeInOut")
                flashCamera("hud","",crochet*0.002)
           tweenShader("bars", "angle1", 90, crochet * 0.002, "cubeout")
            tweenShader("bars", "effect", 0.1, crochet * 0.002, "cubeout")
        mirror(true,true,"zoom","zoom",0.7,1.25,2,crochet,"cubeout")
    elseif curStep == 520 or curStep == 544 or curStep == 664 then
         tweenCameraZoom(0.7,crochet*0.002,"cubeInOut")
         tweenCamOffset(300,50,crochet,2,"cubeInOut")
    elseif curStep == 532 or curStep == 552 or curStep == 580 then
         tweenCameraZoom(0.7,crochet*0.002,"cubeInOut")
         tweenCamOffset(-300,50,crochet,2,"cubeInOut")
    elseif curStep == 560 or curStep == 704 then
          tweenCameraZoom(0.5,crochet*0.004,"cubeInOut")
         tweenCamOffset(0,0,crochet,4,"cubeInOut")
        elseif curStep == 600 then
         tweenCamOffset(0,50,crochet,2,"cubeInOut")
        elseif curStep == 624 then
        
            tweenShader("bloom", "brightness", -1, crochet * 0.004, "expoin")
         tweenCamOffset(0,-1000,crochet,3.9,"cubeIn")
        elseif curStep == 632 then

         tweenShader("bars", "effect", 0.55, crochet * 0.002, "expoin")
        mirror(false,true,"","zoom",0,1.5,2,crochet,"expoin")
        elseif curStep == 640 then
             setCamOffset(0,0)
                flashCamera("hud","",crochet*0.002)
             tweenCameraZoom(0.5,crochet*0.002,"cubeout")
           
             hudTween(1, crochet, 2, "quadOut")
         bloomBurst(5, 6, "cubeOut")
            mirror(true,true,"zoom","zoom",2,1,2,crochet,"cubeout")
               tweenShader("bloom", "brightness", -0.1, crochet * 0.002, "cubeout")
            tweenShader("bars", "angle1", 0, crochet * 0.002, "cubeout")
         tweenShader("bars", "effect", 0.07, crochet * 0.002, "cubeout")
        elseif curStep == 652 then
             tweenCameraZoom(0.7,crochet*0.002,"cubeInOut")
        elseif curStep == 940 or curStep == 1004 then
             mirror(true,true,"y","y",0,1,2,crochet,"cubeinout")
             elseif curStep == 956 or curStep == 1020 then
                        
           
             mirror(false,true,"","y",0,2,2,crochet,"cubeinout")
             elseif curStep == 972 or curStep == 1036 then
                        tweenCameraZoom(0.8,crochet*0.002,"cubeinout")
             elseif curStep == 1048 then
                mirror(false,true,"","zoom",0,5.5,2,crochet,"expoin")
                 tweenShader("bars", "effect", 0, crochet * 0.002, "expoin")
                 tweenShader("bloom", "brightness", 1, crochet * 0.002, "expoin")
             elseif curStep == 1056 then
                 tweenCameraZoom(1,crochet*0.002,"cubeInOut")
                  flashCamera("hud","",crochet*0.001)
                    mirror(true,true,"zoom","zoom",1,1.5,2,crochet,"cubeout")
                    tweenShader("bloom", "brightness", -0.5, crochet * 0.001, "cubeout")
    end
    if curStep == 896 then
        set("dad.alpha",0)
         set("boyfriend.alpha",0)
          set("gfCharacter0.alpha",0)
           set("gfCharacter1.alpha",0)
        mirrorGlitch = true

 mirrorSpeed =1

                 setProperty('', 'centerCamera', true)
         setShaderProperty('bloom',"brightness",-0.5)
    elseif curStep == 920 then
         tweenShader("bloom", "brightness", 1, crochet * 0.002, "expoin")
     tweenShader("bars", "effect", 0.55, crochet * 0.002, "expoin")
    elseif curStep == 928 then
        mirrorGlitch = false
          tweenCameraZoom(1,crochet*0.002,"cubeInOut")
                flashCamera("hud","",crochet*0.002)
          set("dad.alpha",1)
         set("boyfriend.alpha",1)
          set("gfCharacter0.alpha",1)
           set("gfCharacter1.alpha",1)
         tweenShader("bars", "effect", 0.07, crochet * 0.002, "cubeout")
         tweenShader("bars", "angle1", 0, crochet * 0.002, "cubeout")
         tweenShader("bloom", "brightness", -0.1, crochet * 0.002, "cubeout")
    elseif curStep == 1136 then
        tweenShader("bloom", "brightness", -1, crochet * 0.0015, "expoin")
    end
    if curStep == 1058 or curStep == 1104 or curStep == 1128 then
        
        mirrorSpeed =0.85
    elseif curStep == 1062 or curStep == 1068 or curStep == 1074 or curStep == 1079 or curStep == 1084 or curStep == 1092 or curStep == 1094 or curStep == 1100 
    or curStep == 1121 or curStep == 1124 or curStep == 1126 then
            mirrorSpeed =0.08 
     elseif curStep == 1064 or curStep == 1072 or curStep == 1077 or curStep == 1081 or curStep == 1088 or curStep == 1093 or curStep == 1098 or curStep == 1120
     or curStep == 1123 or curStep == 1125 then
        mirrorSpeed =1
    end
    if curStep >= 128 and curStep < 512 or curStep >= 640 and curStep < 892 then
        local s = curStep % 16
       
        if s == 0 or s == 6 or s == 10 or s == 14 then
            setShaderProperty('bump',"zoom",0.8)
            tweenShaderProperty('bump',"zoom",1, crochet*0.001,"backout")
            setShaderProperty('bump',"barrel",-0.75)
            tweenShaderProperty('bump',"barrel",0, crochet*0.001,"backout")
        end

        
    end
    if curStep >= 512 and curStep < 640 or curStep >= 928 and curStep < 1056 then
        local s = curStep % 16
       
        if s == 0 or s == 4 or s == 8 or s == 11  or s == 14 then
            setShaderProperty('bump',"zoom",0.8)
            tweenShaderProperty('bump',"zoom",1, crochet*0.001,"backout")
            setShaderProperty('bump',"barrel",-0.75)
            tweenShaderProperty('bump',"barrel",0, crochet*0.001,"backout")
        end

        
    end
end

