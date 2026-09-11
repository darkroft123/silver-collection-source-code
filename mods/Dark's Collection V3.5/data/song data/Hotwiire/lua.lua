local sprites = {
    {'uno','corrupt/1', 0, 0, 1},
    {'dos','corrupt/2', 0, 0, 1},
    {'tres','corrupt/3', 0, 0, 1},
}
function createPost()
        set("camHUD.alpha", 0)
       makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.25, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dad')-3)
        for i, sprite in ipairs(sprites) do
        makePerspectiveSprite(sprite[1], sprite[2], sprite[3], sprite[4], sprite[5])
        setObjectCamera(sprite[1], "hud")
        set(sprite[1] .. ".angleX",-90)
    end
     local shaders = {  
        
    {"ImageFloat", "ImageFloat", {strength=0}},
    {"bloom", "BloomEffect", {contrast = 4.5 , brightness = -1.5,effect = 15,strength = 0}},
    {"coso", "glitcheffect2", {amount = 0.4 , mode = 2}},
    {"mirror", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0}},
    {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
    {"vcrchroma", "vcrchroma", {strength = 1,speed = 1.2}},
    {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0.3 , angle2 = 0}},
    {"bloom2", "BloomEffect", {contrast = 1 , brightness = 0}},
    {"scanline", "ScanlineEffect", {strength = 0.25, pixelsBetweenEachLine = 5}},
    {"color", "coloreffect", {money = 0}},
    {"ca", "ChromAbEffect", {strength=0,strengthY = 0}},
    {"jitter", "JitterGlitchDS", {gAmnt=0.075, scale=155, chaos=0, speed=2,opacity = 0.7}},
    {"pez", "EyeFishEffect", {power = 0 }}
}

for _, shader in ipairs(shaders) do
    local name, effect, properties = shader[1], shader[2], shader[3]
    initShader(name, effect)

    setCameraShader('game', name)

    if name == "ImageFloat" or name == "ca" or name == "jitter" or name == "bump" then
        setCameraShader('hud', name)
    end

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
time,a = 0,0
centrado = false
function update(elapsed)
    time = time + elapsed
     setShaderProperty("color","uTime",time*10)
     setShaderProperty("vcrchroma","iTime",time)
     setShaderProperty("ImageFloat","iTime",time)
      setShaderProperty("coso","iTime",time)
       
    setShaderProperty("jitter","iTime",time)
    if centrado then
        set("camFollow.x",1800)
        set("camFollow.y",300)
    end
end
function startSong()
     tween("camHUD", {alpha = 1}, crochet * 0.004,"cubeIn")
       -- mirror(false,true,"","zoom",0,3,4,crochet,"cubeIn")
  --  mirror(false,true,"","angle",0,0,8,crochet,"cubeOut")
   tweenShader('bars','effect',0.025,crochet*0.004)
  -- tweenShader('pixel','strength',0,crochet*0.004,'linear')
    
end
function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end
function stepHit()
    if curStep == 8 or curStep == 136 then
         tweenShader("pez","power",1,crochet*0.002,"cubeIn")
    elseif curStep == 16 or curStep == 144 or curStep == 960 then
                        hudTween(1, crochet, 2, "cubeOut")
                        centrado = false
             if not shaders then
            flashCamera('game', "", crochet*0.001)
            else
                  tweenShader("pez","power",0,crochet*0.004,"cubeOut")
                  tweenShader("jitter","gAmnt",0,crochet*0.002,"cubeout")
                st(true,true,'bloom2','brightness','brightness',1,0,8,crochet,"cubeout")
              --   st(true,true,'bloom','contrast','contrast',10,4.5,12,crochet,"cubeout")
            end

        elseif curStep == 384 then
                hudTween(0, crochet, 4, "cubeIn")
              tweenShader('bars','effect',0.55,crochet*0.004,"cubeIn")
             tweenShader("pez","power",1,crochet*0.004,"cubeIn")
        elseif curStep == 404 then
                 tweenShader("pez","power",0,crochet*0.0001,"cubeout")
        elseif curStep == 408 then
              tweenShader('bars','effect',0.07,crochet*0.002,"cubeIn")
        elseif curStep == 412 or curStep == 1228 then
             tweenShader("bloom2","contrast",2.5,crochet*0.001,"cubeIn")
            tweenShader("bloom2","brightness",1,crochet*0.001,"cubeIn")
        elseif curStep == 416 or curStep == 816 or curStep == 1232 then
                local shakeTime = (curStep == 416 or curStep == 1232) and (stepCrochet * 0.256) or (stepCrochet * 0.128)

                triggerEvent('screen shake', shakeTime .. ',0.01')

                if curStep == 416 or curStep == 1232 then
                    setShaderProperty("color","money",1.1)
                      tweenCameraZoom(0.4,stepCrochet*0.004)
                end
            

            st(true,true,'bloom2','brightness','brightness',1,0,12,crochet,"cubeout")
              st(true,true,'bloom','contrast','contrast',10,4.5,8,crochet,"cubeout")
         elseif curStep == 544 then
           tweenShader('bars','effect',0.1,crochet*0.028)
             elseif curStep == 656 or curStep == 928 or curStep == 1200 then
         tweenShader('bars','effect',0.55,crochet*0.004,"cubeIn")
          elseif curStep == 672 or curStep == 1216 then
                setShaderProperty("color","money",0)
                if curStep == 672 then
                   tweenShader("bloom2","contrast",1,crochet*0.001,"cubeIn")
                end
            elseif curStep == 680 or curStep == 952 or curStep == 1224 then
                tweenCameraZoom(0.4,stepCrochet*0.00001)
            tweenShader('bars','effect',0.025,crochet*0.002,"cubeIn")
            elseif curStep == 688 then
             st(true,true,'bloom2','brightness','brightness',1,0,8,crochet,"cubeout")
     setActorColor("dad", 0,0,0)
             setActorColor("boyfriend", 0,0,0)
                 setActorColor("gfCharacter0", 0,0,0)
             setActorColor("gfCharacter1", 0,0,0)
            elseif curStep == 800 then
tweenActorColor("dad",0,0,0,255,255,255,crochet*0.004,"cubeIn")
tweenActorColor("boyfriend",0,0,0,255,255,255,crochet*0.004,"cubeIn")
tweenActorColor("gfCharacter0",0,0,0,255,255,255,crochet*0.004,"cubeIn")
tweenActorColor("gfCharacter1",0,0,0,255,255,255,crochet*0.004,"cubeIn")
    
                  elseif curStep == 808 then
             tweenShader("bloom2","contrast",2.5,crochet*0.002,"cubeIn")
               elseif curStep == 812 or curStep == 1484 then
            tweenShader("bloom2","brightness",1,crochet*0.001,"cubeIn")
               elseif curStep == 944 then
                 tweenShader("bloom2","contrast",1,crochet*0.0001,"cubeIn")
               elseif curStep == 1084 then
                                hudTween(0, crochet, 1, "cubeIn")
             tweenShader("bloom2","contrast",2.5,crochet*0.001,"cubeIn")
             tweenShader("mirror","zoom",0.9,crochet*0.001,"cubeIn")
               elseif curStep == 1088 or curStep == 1488 then
                if curStep == 1088 then
                 tweenCameraZoom(0.5,stepCrochet*0.004)
               end
 st(true,true,'bloom2','brightness','brightness',1,0,12,crochet,"cubeout")
  st(true,true,'bloom','contrast','contrast',10,4.5,8,crochet,"cubeout")
               triggerEvent('screen shake', (stepCrochet * 0.128) .. ',0.015')
                if curStep == 1488 then
                                tweenShader("pez","power",0,crochet*0.004,"cubeOut")
               end
                    setShaderProperty("color","money",1.1)
                 elseif curStep == 1104 or curStep == 1168 then
             tweenShader("mirror","zoom",1,crochet*0.0005,"cubeout") 
               elseif curStep == 1120 or curStep == 1184 then
             tweenShader("mirror","zoom",0.95,crochet*0.0005,"cubeout") 
            elseif curStep == 1152 then
             tweenShader("mirror","zoom",0.9,crochet*0.0005,"cubeout") 
            elseif curStep == 1472 then
             tweenShader("pez","power",1,crochet*0.004,"cubeIn")
            elseif curStep == 1504 then
                 tweenShader("bars","effect",0.55,crochet*0.028,"cubeIn")
                  tweenShader("pez","power",1,crochet*0.028,"cubeIn")
    end
    if curStep == 146 or curStep == 414 then
          st(true,true,'ca','strength','strength',0.012,0,1,crochet,"cubeout")
                st(true,true,'jitter','gAmnt','gAmnt',0.05,0,1,crochet,"cubeout")
             st(true,true,'ImageFloat','strength','strength',0.7,0,1,crochet,"cubeout")
            st(true,true,'bump','zoom','zoom',0.93,1,1,crochet,"cubeout")
    
    end
if curStep >= 144 and curStep < 392 then
    local s = curStep % 16
    local a = curStep % 64

    if s == 0 or s == 4 or s == 10
    or s == 11 or s == 12
    or a == 31 or a == 35
    or a == 61 or a == 63 then

        doBumpEffects({
            blockS = {10,11,12}
        })
    end
end
if curStep >= 416 and curStep < 672 or curStep >= 1232 and curStep < 1488  then
    local s = curStep % 16
    local a = curStep % 64

    if s == 0 or s == 3 or s == 6
    or s == 10 or s == 12
    or a == 59 then

        doBumpEffects({
            blockS = {10,11,12},
            blockA = {59},
            sectionStart = 416,
            loopBlock = {
                afterLoops = 4,
                blockA = {10,12}
            }
        })
    end
end
if curStep >= 816 and curStep < 944 then
    local s = curStep % 16
    local a = curStep % 64

    if s == 0 or s == 4 or s == 8
    or s == 11 or s == 14 then

       doBumpEffects()
    end
end

if curStep == 688 then
        tweenCameraZoomIn(1,stepCrochet*0.00001)
    centrado = true
          setCamOffset(-500,-500)
     tweenCamOffset(-500,0,crochet,8,"quadInOut")
elseif curStep == 720 then

       tweenCameraZoomIn(0.8,stepCrochet*0.00001)
      setCamOffset(500,500)
     tweenCamOffset(500,0,crochet,8,"quadInOut")
elseif curStep == 752 then
       tweenCameraZoomIn(1.2,stepCrochet*0.00001)
      setCamOffset(-500,250)
     tweenCamOffset(0,250,crochet,8,"quadInOut")
elseif curStep == 752+32 then
       tweenCameraZoom(0.5,stepCrochet*0.032)
      setCamOffset(0,-500)
     tweenCamOffset(0,0,crochet,8,"quadInOut")
end

   parte1bumps(16)
   parte1bumps(960)
end
function doBumpEffects(config)
    config = config or {}

    local s = curStep % 16
    local a = curStep % 64

    local caVal = (curStep % 2 == 0) and 0.012 or -0.012
    local jitterVal = (curStep % 2 == 0) and 0.035 or -0.035

    st(true,true,'ca','strength','strength',caVal,0,1,crochet,"cubeout")
    st(true,true,'jitter','gAmnt','gAmnt',jitterVal,0,1,crochet,"cubeout")
    st(true,true,'ImageFloat','strength','strength',0.7,0,1,crochet,"cubeout")
    st(true,true,'bump','zoom','zoom',0.93,1,1,crochet,"cubeout")

    local isBlocked = false

    if config.blockS then
        for _, v in ipairs(config.blockS) do
            if s == v then
                isBlocked = true
                break
            end
        end
    end

    if config.blockA then
        for _, v in ipairs(config.blockA) do
            if a == v then
                isBlocked = true
                break
            end
        end
    end

    if config.loopBlock and config.sectionStart then
        local loops = math.floor((curStep - config.sectionStart) / 64)
        if loops >= config.loopBlock.afterLoops then
            for _, v in ipairs(config.loopBlock.blockA or {}) do
                if a == v then
                    isBlocked = true
                    break
                end
            end
        end
    end

    if not isBlocked then
        local randX = (math.random() * 0.03) * (math.random() < 0.5 and -1 or 1)
        local randY = (math.random() * 0.03) * (math.random() < 0.5 and -1 or 1)

        local disableChance = math.random()

        if disableChance < 0.2 then
            randX, randY = 0, 0
        elseif disableChance < 0.4 then
            randX = 0
        elseif disableChance < 0.6 then
            randY = 0
        end

        st(true,true,'bump','x','x',randX,0,1,crochet,"cubeout")
        st(true,true,'bump','y','y',randY,0,1,crochet,"cubeout")
    end
    
end




function parte1bumps(s)
    if curStep == s+62 then
         tween("tres",{angleX = 0},crochet*0.0005,"cubeIn")
    elseif curStep == s+60 then
        mirror(false,true,"","zoom",0,0.5,1,crochet,"backIn")
        tweenShader('bars','effect',0.15,crochet*0.001,"backIn")
    elseif curStep == s+65 then
         tween("tres",{angleX = 90},stepCrochet*0.002,"cubeIn")
          tween("dos",{angleX = 0},stepCrochet*0.002,"cubeIn")
     elseif curStep == s+68 then
         tween("dos",{angleX = -90},stepCrochet*0.002,"cubeIn")
          tween("uno",{angleX = 0},stepCrochet*0.002,"cubeIn")
    elseif curStep == s+70 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        tweenShader('bars','effect',0.025,crochet*0.001,"cubeOut")
     elseif curStep == s+71 then
         tween("uno",{angleX = 90},stepCrochet*0.002,"cubeIn")
    end
    if curStep == s+10 or curStep == s+28 or curStep == s+30 or curStep == s+31
    or curStep == s+42 or curStep == s+58 or curStep == s+62 or curStep == s+74
    or curStep == s+92 or curStep == s+94 or curStep == s+95
    or curStep == s+106 or curStep == s+122 then

        if curStep >= s+80 then
            st(true,true,'ca','strength','strength',0.012,0,1,crochet,"cubeout")
            st(true,true,'jitter','gAmnt','gAmnt',0.05,0,1,crochet,"cubeout")
        end
        st(true,true,'ImageFloat','strength','strength',0.7,0,1,crochet,"cubeout")
        st(true,true,'bump','zoom','zoom',0.93,1,1,crochet,"cubeout")
        local randX = (math.random() * 0.03) * (math.random() < 0.5 and -1 or 1)
        local randY = (math.random() * 0.03) * (math.random() < 0.5 and -1 or 1)

        local disableChance = math.random()

        if disableChance < 0.2 then
            randX, randY = 0, 0
        elseif disableChance < 0.4 then
            randX = 0
        elseif disableChance < 0.6 then
            randY = 0
        end

        st(true,true,'bump','x','x',randX,0,1,crochet,"cubeout")
        st(true,true,'bump','y','y',randY,0,1,crochet,"cubeout")
    end

    if curStep >= s and curStep < s+128 then
        local s = curStep % 16
        if s == 0 or s == 3 or s == 6 then

            if curStep >= s+80 then
                            st(true,true,'ca','strength','strength',0.012,0,1,crochet,"cubeout")
                st(true,true,'jitter','gAmnt','gAmnt',0.05,0,1,crochet,"cubeout")
            end
            local randX = (math.random() * 0.03) * (math.random() < 0.5 and -1 or 1)
        local randY = (math.random() * 0.03) * (math.random() < 0.5 and -1 or 1)

        local disableChance = math.random()

        if disableChance < 0.2 then
            randX, randY = 0, 0
        elseif disableChance < 0.4 then
            randX = 0
        elseif disableChance < 0.6 then
            randY = 0
        end

        st(true,true,'bump','x','x',randX,0,1,crochet,"cubeout")
        st(true,true,'bump','y','y',randY,0,1,crochet,"cubeout")
             st(true,true,'ImageFloat','strength','strength',0.7,0,1,crochet,"cubeout")
            st(true,true,'bump','zoom','zoom',0.93,1,1,crochet,"cubeout")
        end
    end
end
