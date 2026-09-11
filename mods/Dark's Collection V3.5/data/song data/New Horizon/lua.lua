local characters = {"dadCharacter0", "dadCharacter1", "boyfriend"}
local charPos = {}
local actorsData = {}
--ylosspritesylospsirtes
--hoynomanañanano

local characters2 = {"dadCharacter0", "dadCharacter1","boyfriend"}
local yPositions = {-60, 200, 600}  --1050,1000,1040 -- 150 , 400, 440
local xPositions = {-20, 40, 8} --5,13,10  -- 16,0 -- 2, 0,16
local originalPositions = {}
function posiciones(context, spacing, targetCharacter)
    spacing = spacing or 50

    for i, character in ipairs(characters2) do
        if (not targetCharacter) or (character == targetCharacter) then

            if context == "other" then
                set(character .. ".x", xPositions[i] * spacing)
                set(character .. ".y", yPositions[i] or 0)

            elseif context == "game" then
                local originalPos = originalPositions[character]
                if originalPos then
                    set(character .. ".x", originalPos.x)
                    set(character .. ".y", originalPos.y)
                end
            end

            setCamera(character, context)
        end
    end
end

function movimiento(nuevasPosiciones, duration, ease, moverDadCharacters, axis)

    axis = axis or "x" -- ahora X es el default

    for i, nuevaPos in ipairs(nuevasPosiciones) do
        
        local valor = nuevaPos * 50
        local props = {}
        props[axis] = valor

        if moverDadCharacters then
            
            -- controla cada dad individualmente
            if characters[i] == "dadCharacter0" then
                tween("dadCharacter0", props, crochet * 0.001 * duration, ease)
            end
            
            if characters[i] == "dadCharacter1" then
                tween("dadCharacter1", props, crochet * 0.001 * duration, ease)
            end

        else
            
            -- solo mueve boyfriend
            if characters[i] == "boyfriend" then
                tween("boyfriend", props, crochet * 0.001 * duration, ease)
            end

        end
    end
end

local sprites = {
    {'uno', 'cosmicuno', 125, 50,1.5,"other"},
    {'dos', 'cosmicdos', 125, 50,1.5,"other"},
    {'tres', 'cosmictres', 125, 50,1.5,"other"},
    {'cuatro', 'cosmiccuatro', 125, 50,1.5,"other"},
    {'nh', 'Songs IMGS/nuevoorizonte/texto', -100, 150, 1.25,"other"}
   
}

function createPost()
  

  

  for i, character in ipairs(characters) do
        originalPositions[character] = {x = get(character .. ".x"), y = get(character .. ".y")}
    end


    hudTween(0, crochet, 1, "cubeOut")
     local shaders = {
         {"pixel", "MosaicEffect", {strength = 0},{"game","other"}},
        {"greyscale", "GreyscaleEffect", {strength = 1},{"game","other"}},   
        {"ca", "ChromAbBlueSwapEffect", {strength = 0.0015},{"game","other"}},
        {"bloom", "BloomEffect", {contrast = 0 , brightness = -0.04,strength = 0.2},{"game","other"}},
        {"mirror", "BarrelBlurEffect", {zoom = 1.5, angle = 25, x = 0, y = 0,warp= 0, dist = 0},{"game"}},
        {"mirror3", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, dist = 0, doChroma = false},{"game","other"}},
        {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, dist = 0, doChroma = false},{"game","other"}},
            {"zoomblur", "zoomblur", {focusPower = 1.5, posX = -1,posY = 1},{"game"}},
          {"bars", "bars", {effect = 0,effect2 = 0, angle1 = 0 , angle2 = 0},{"game","other"}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, dist = 0, doChroma = false},{"game"}}, --lolxd
        {"shakker", "ShakkerStren", {strength = 0},{"game","other"}},
        {"fish", "EyeFishEffect", {power = 0.0},{"game","other"}},
        {"color", "SwapManiaColor", {hueShift = 0,saturationBoost = 0,strength = 1,brightnessBoost= -0.02,blendOverlay = false},{"game","other"}},
        {"jitter", "JitterGlitchDS", {gAmnt = 0.0, scale = 17.5 , chaos = 1,speed = 1,opacity = 1},{"game","other"}},

     
             {"vignette", "vignette", {strength = 15, size = 0.4},{"game"}}
     }
    for _,shader in ipairs(shaders) do

        local name,effect,properties,cameras = shader[1],shader[2],shader[3],shader[4]
        initShader(name,effect)
        for _,cam in ipairs(cameras) do
            setCameraShader(cam,name)
        end
        for prop,value in pairs(properties) do
            setShaderProperty(name,prop,value)
        end

    end

    for _, s in ipairs(sprites) do
        makePerspectiveSprite(s[1], s[2], s[3], s[4], s[5])
        setObjectCamera(s[1], s[6])

        if s[1] == 'uno' then
          set(s[1] .. '.alpha', 0)
        end

        if s[1] == 'dos' or s[1] == 'cuatro' then
          set(s[1] .. ".z",800)
          set(s[1] .. ".angleY", 90)
          set(s[1] .. ".angle", 30)
        elseif s[1] == 'tres' or s[1] == 'nh' then
          set(s[1] .. ".angleY", -90)
        end
        if s[1] == 'nh' then
          set(s[1] .. ".angle", -30)
        end
    end


           makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.5, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dadCharacter0'))
            initShader("glou", "GlowingBlack")
            setActorShader("blackBG","glou")
             setShaderProperty('glou',"strength",0.5)
              setShaderProperty('glou',"money",0.8)
                setShaderProperty('glou',"saturation",0.6)
    setProperty('', 'centerCamera', true)
   
      tweenCameraZoom(1,crochet*0.000011)

      setActorProperty('camOther','zoom', 0.7)
   
 
end
function coloresActor(set,tueen,actor,v1,v2,v3,v4,tiempo,s,ease)
    if set then
      setActorRTXProperty(actor,"CFred",v1)
      setActorRTXProperty(actor,"CFgreen",v2)
      setActorRTXProperty(actor,"CFblue",v3)
      setActorRTXProperty(actor,"CFfade",v4)
    end
    if tueen then
         tweenActorRTXProperty(actor,"CFred",v1,tiempo*0.001*s,ease)
        tweenActorRTXProperty(actor,"CFgreen",v2,tiempo*0.001*s,ease)
         tweenActorRTXProperty(actor,"CFblue",v3,tiempo*0.001*s,ease)
        tweenActorRTXProperty(actor,"CFfade",v4,tiempo*0.001*s,ease)
    end
end
function centerActors(actors, enable)
    for _, a in ipairs(actors) do
        if enable then
            if not actorsData[a] then
                actorsData[a] = {
                    x = getActorX(a),
                    y = getActorY(a)
                }
            end
            setActorScroll(0, 0, a)
            actorScreenCenter(a)

            if a == "dadCharacter0" then
                setActorX(getActorX(a) - 250, a)

            elseif a == "dadCharacter1" then
                setActorX(getActorX(a) + 200, a)
                setActorY(getActorY(a) + 150, a)
            end
            
        else
            if actorsData[a] then
                setActorX(actorsData[a].x, a)
                setActorY(actorsData[a].y, a)
                setActorScroll(1, 1, a) 
            end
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
function startSong()

     tweenCamOffset(nil,0,crochet,32,"cubeIn")
    bloom(0,1,crochet,16,"")
    tweenCameraZoom(0.6,crochet*0.032,"cubeInOut")

        mirror(false,true,"","zoom",0,1,26,crochet,"cubeOut")
    mirror(false,true,"","angle",0,0,26,crochet,"cubeOut")
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end

local speedxd = 4

local bump1,bloom1 = 0, 1
local bloom2 = 1.0
local perlinX,perlinY,perlinZ ,time = 0, 0, 0,0
local perlinSpeed,perlinXRange,perlinYRange,perlinZRange = 1.25, 0.1, 0.1,15
local centrado, sxm = false
local sxm = false
local bf = false
local lolxd = true
function update(elapsed)
     time = time + elapsed

        setShaderProperty("glou","iTime",time)
        setShaderProperty("jitter","iTime",time*5)
        setShaderProperty("shakker","iTime",time/4)
        setShaderProperty("color","iTime",time*speedxd)

    if curStep >= 1260 and curStep < 1664 then
        setShaderProperty("bloom","contrast",bloom1)
        bloom1 = lerp(bloom1, bloom2, elapsed*6)
    end
    
    setShaderProperty("shakker","strength",bump1)


    if centrado then
        set("defaultCamZoom", 0.45) 
        set("camFollow.x", 670)
        set("camFollow.y", 850)
    end

    if sxm then
        set("defaultCamZoom", 0.8) 
        set("camFollow.x", 120)
        set("camFollow.y", 950)
    end

    if bf then
        set("defaultCamZoom", 0.8) 
        set("camFollow.x", 1050)
        set("camFollow.y", 1150)
    end

    x = lerp(x, 0, elapsed * 8)
    y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle,0,elapsed*8)
    bump1 = lerp(bump1, 0, elapsed*4)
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
shakeX = true
shakeSign = -1
lastShakeStep = -1

function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end

function stepHit()

    if curStep == 120 then
        tweenShader('bump','barrel',-1,crochet*0.002,"cubeIn") 
      tweenShader('bloom','contrast',5,crochet*0.002,"cubeIn") 
            tweenShader('zoomblur','focusPower',0,crochet*0.002,"cubeIn") 
        tweenShader('greyscale','strength',0.75,crochet*0.002,"cubeIn") 
          tweenShader('vignette','size',0.2,crochet*0.002,"cubeIn") 
    elseif curStep == 128 then
                 tween("blackBG",{alpha = 0},crochet*0.032,"cubeIn")
          bloom(4,1,crochet,2,"cubeOut")
          tweenShader('bump','barrel',-0.5,crochet*0.004,"cubeOut") 
    elseif curStep == 240 then
        mirror(false,true,"","warp",0,1,1,crochet,"cubeOut")
                 tweenShader('bars','effect',0.15,crochet*0.002,"cubeOut") 
           mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
          tweenShader('bump','barrel',-2,crochet*0.004,"cubeIn") 
      tweenShader('bloom','brightness',1,crochet*0.004,"cubeIn") 
    elseif curStep == 244 then
         mirror(false,true,"","angle",0,180,1,crochet,"cubeIn")
    elseif curStep == 248 then
         mirror(false,true,"","zoom",0,1.75,1,crochet,"cubeOut")
         tweenShader('bars','effect',0.07,crochet*0.002,"cubeIn") 
          tweenShader('greyscale','strength',0,crochet*0.002,"cubeIn") 
          tweenShader('vignette','size',0.1,crochet*0.002,"cubeIn") 
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
        mirror(true,true,"angle","angle",-180,0,2,crochet,"cubeOut")
    elseif curStep == 252 then
         mirror(false,true,"","zoom",0,3,1,crochet,"cubeIn")
    elseif curStep == 256 then
            mirror(false,true,"","warp",0,-0.2,1,crochet,"cubeOut")
        mirror(true,true,"zoom","zoom",0.5,1,4,crochet,"cubeInOut")
        mirror(true,true,"y","y",0.5,0,4,crochet,"cubeOut")
            tweenShader('bump','barrel',0,crochet*0.002,"cubeOut") 
      tweenShader('bloom','brightness',-0.04,crochet*0.002,"cubeOut") 
    elseif curStep == 504 then
           mirror(false,true,"","warp",0,1,1,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,3,1,crochet,"cubeOut")
        tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn") 
    elseif curStep == 508 then
           mirror(false,true,"","warp",0,0.5,1,crochet,"cubeIn")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 512 then
              tween("blackBG",{alpha = 0.3},crochet*0.001,"cubeOut")
                  tweenShader('vignette','size',0.3,crochet*0.001,"cubeOut") 
         tweenShader('bump','barrel',-0.5,crochet*0.001,"cubeOut")
                       setStageColorSwap('hue', 1.1)
                       setStageColorSwap('speed', 0.5)
         tweenShader('bars','effect',0.1,crochet*0.002,"cubeOut")
         tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut") 
    elseif curStep == 540 then
        mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeIn")
    elseif curStep == 544 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
    elseif curStep == 558 or curStep == 566 or curStep == 574  then
         mirror(false,true,"","angle",0,10,0.5,crochet,"cubeIn")
    elseif curStep == 560 or curStep == 564 or curStep == 568 or curStep == 572 or curStep == 576 then
         mirror(false,true,"","angle",0,0,0.5,crochet,"cubeOut")
        elseif curStep == 562 or curStep == 570 then
         mirror(false,true,"","angle",0,-10,0.5,crochet,"cubeIn")
    end
    if curStep == 572 or curStep == 684 then
          tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
         mirror(true,true,"y","y",0,1,2,crochet,"cubeInOut")
    elseif curStep == 588 or curStep == 700 then
                  tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
        mirror(false,true,"","y",0,2,2,crochet,"cubeInOut")
    elseif curStep == 604 or curStep == 652 then
                  tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
         mirror(false,true,"","x",0,1,2,crochet,"cubeInOut")
    elseif curStep == 620 or curStep == 668 then
                  tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
         mirror(true,true,"x","x",-1,0,2,crochet,"cubeInOut")
    elseif curStep == 640 or curStep == 736 then
        tweenShader('bars','effect',0.1,crochet*0.002,"cubeOut")
    elseif curStep == 576 or curStep == 592 or curStep == 608 or curStep == 624 
    or curStep == 656 or curStep == 672 or curStep == 688 or curStep == 704 then
                  tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
    end
    if curStep == 624 or curStep == 720 then
             tweenShader('zoomblur','focusPower',3,crochet*0.004,"cubeIn") 
    elseif curStep == 640 or curStep == 736 then
             tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
    elseif curStep == 744 then
         mirror(false,true,"","zoom",0,0.8,2,crochet,"cubeInOut")
    elseif curStep == 752 then
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeIn")
          tweenShader('bars','effect',0.2,crochet*0.001,"cubeIn")
    elseif curStep == 756 then
          mirror(false,true,"","zoom",0,2,0.5,crochet,"backOut")
          tweenShader('bars','effect',0.25,crochet*0.0005,"backOut")
        elseif curStep == 760 then
        
              tweenShader('pixel','strength',50,crochet*0.002,"cubeIn") 
                         tweenShader('bump','barrel',-2,crochet*0.002,"cubeIn") 
             tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn") 
          mirror(false,true,"","zoom",0,2.5,0.5,crochet,"backOut")
            mirror(false,true,"","angle",0,360,4,crochet,"cubeInOut")
          tweenShader('bars','effect',0.3,crochet*0.0005,"backOut")
        elseif curStep == 764 then
          mirror(false,true,"","zoom",0,3,0.5,crochet,"backOut")
          tweenShader('bars','effect',0.35,crochet*0.0005,"backOut")
    end
    if curStep == 768 or curStep == 832 then
             tweenShader('bump','barrel',-0.5,crochet*0.002,"cubeOut") 
           tween("blackBG",{alpha = 0.8},crochet*0.001,"cubeOut")
        setShaderProperty("bars","angle1",90)
               mirror(true,true,"zoom","zoom",0.8,2,1,crochet,"cubeOut")
         tweenShader('bars','effect',0.1,crochet*0.001,"cubeOut") 
         tweenShader('bloom','brightness',0,crochet*0.001,"backOut") 
         if curStep == 768 then
               flashCamera("hud","",crochet*0.001)
                 set("defaultCamZoom", 0.75) 
         setStageColorSwap('hue', 0.05)
              tweenShader('pixel','strength',0,crochet*0.001,"cubeOut") 
          setCamOffset(-200, 50)
         end
    elseif curStep == 772 or curStep == 804 or curStep == 836 or curStep == 868 then
         tween("blackBG",{alpha = 0.2},crochet*0.001,"cubeIn")
        tweenShader('bars','effect',0.2,crochet*0.001,"cubeIn") 
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
         mirror(false,true,"","y",0,2,2,crochet,"cubeInOut")
        tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
    elseif curStep == 776 or curStep == 808 or curStep == 840 or curStep == 872 then
                   tween("blackBG",{alpha = 0.8},crochet*0.001,"cubeOut")
         tweenShader('bars','effect',0.1,stepCrochet*0.003,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
           mirror(false,true,"","x",0,1,1.5,crochet,"backOut")
        tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
         mirror(false,true,"","zoom",0,1.5,3,stepCrochet,"cubeOut")
    elseif curStep == 779 or curStep == 785 or curStep == 811 or curStep == 843 or curStep == 815 then
          tween("blackBG",{alpha = 0.2},stepCrochet*0.003,"cubeIn")
          mirror(false,true,"","zoom",0,1,3,stepCrochet,"cubeIn")
             tweenShader('bars','effect',0.2,stepCrochet*0.003,"cubeIn") 
          tweenShader('zoomblur','focusPower',3,stepCrochet*0.003,"cubeIn") 
    elseif curStep == 782 or curStep == 846 then
           tweenShader('bars','effect',0.1,stepCrochet*0.003,"cubeOut") 
         mirror(false,true,"","zoom",0,1.5,3,stepCrochet,"cubeOut")
          mirror(false,true,"","x",0,2,1.5,crochet,"backOut")
        tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
         tween("blackBG",{alpha = 0.8},stepCrochet*0.003,"cubeOut")
    elseif curStep == 788 or curStep == 852 then
           tween("blackBG",{alpha = 0.2},stepCrochet*0.004,"cubeIn")
         tweenShader('bars','effect',0.2,stepCrochet*0.004,"cubeIn") 
                tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
          mirror(false,true,"","zoom",0,1.5,3,stepCrochet,"backOut")
     elseif curStep == 792 or curStep == 856 then
              tween("blackBG",{alpha = 0.5},stepCrochet*0.004,"backOut")
            tweenShader('bars','effect',0.1,stepCrochet*0.002,"backOut") 
            mirror(true,true,"angle","angle",-15,0,4,stepCrochet,"backOut")
         mirror(false,true,"","zoom",0,2,3,stepCrochet,"backOut")
     elseif curStep == 796 or curStep == 860 then
          tween("blackBG",{alpha = 0.8},stepCrochet*0.004,"backOut")
         tweenShader('bars','effect',0.55,stepCrochet*0.004,"cubein") 
         mirror(true,true,"angle","angle",15,0,4,stepCrochet,"backOut")
         mirror(false,true,"","zoom",0,2.5,3,stepCrochet,"backOut")
     elseif curStep == 800 or curStep == 864 then
        setCamOffset(300, 170)
          set("defaultCamZoom", 1.1) 
           bloom(4,1,crochet,2,"cubeOut")
          mirror(true,true,"zoom","zoom",0.8,1.5,4,stepCrochet,"cubeOut")
         tweenShader('bars','effect',0.2,stepCrochet*0.006,"backOut") 
     elseif curStep == 814 or curStep == 878 then
           tweenShader('bars','effect',0.1,stepCrochet*0.003,"cubeOut") 
               mirror(false,true,"","x",0,16,5,crochet,"cubeInOut")
         if curStep == 814 then
              mirror(false,true,"","zoom",0,1.5,3,stepCrochet,"cubeOut")
          mirror(false,true,"","x",0,0,1.5,crochet,"backOut")
         end
        tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
     elseif curStep == 824 then
        tweenShader('bump','barrel',1,crochet*0.002,"cubeIn") 
         mirror(false,true,"","zoom",0,3,2,crochet,"cubeIn")
           mirror(false,true,"","angle",0,360,4,crochet,"cubeInOut")
     elseif curStep == 880 then
        mirror(false,true,"","warp",0,-0.3,4,crochet,"cubeIn")
          mirror(true,true,"angle","angle",0,90,4,crochet,"cubeIn")
          tweenShader('zoomblur','focusPower',3,crochet*0.004,"cubeIn") 
     elseif curStep == 888 then
         tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn") 
         mirror(false,true,"","zoom",0,10,2,crochet,"cubeIn")
     elseif curStep == 896 then
           mirror(false,true,"","warp",0,0,1,crochet,"cubeOut")
         tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
         mirror(true,true,"zoom","zoom",0.8,1,2,crochet,"cubeOut")
          mirror(true,true,"y","y",0.3,0,3,crochet,"cubeOut")
           mirror(true,true,"angle","angle",-90,0,2,crochet,"cubeOut")
         setCamOffset(0, 0)
         tweenShader('zoomblur','focusPower',0,crochet*0.001,"backOut") 
                           tweenShader('vignette','size',0.1,crochet*0.001,"cubeOut") 
           tween("blackBG",{alpha = 0.1},stepCrochet*0.002,"backOut")
          set("defaultCamZoom", 0.55) 
               -- setShaderProperty("bars","angle1",0)
    -- elseif curStep == 804 then
      --   mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    end
    if curStep == 908 or curStep == 940 or curStep == 972 then
        mirror(true,true,"y","y",0,1,2.5,crochet,"cubeInOut")
          tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
    elseif curStep == 912 or curStep == 944 or curStep == 976 then
              local zoom = (curStep == 912) and 1.5 or 0.8

        tweenShader('zoomblur', 'focusPower', 0, crochet * 0.001, "cubeOut")
        mirror(false, true, "", "zoom", 0, zoom, 1, crochet, "cubeOut")
    elseif curStep == 920 or curStep == 984 then
           mirror(false,true,"","zoom",0,1.25,0.5,crochet,"cubeOut")

        elseif curStep == 924 or curStep == 988 then
          tweenShader('zoomblur','focusPower',3,crochet*0.001,"cubeIn") 
           mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
        mirror(true,true,"y","y",1,2,2.5,crochet,"cubeInOut")
        elseif curStep == 928 or curStep == 992 then
            tweenShader('zoomblur','focusPower',0,crochet*0.001,"cubeOut") 
        elseif curStep == 952 then
               mirror(false,true,"","zoom",0,3,2,crochet,"cubeIn")
   mirror(false,true,"","angle",0,180,2,crochet,"cubeIn")
    tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn") 
        elseif curStep == 960 then
mirror(false,true,"","angle",0,360,2,crochet,"cubeOut")
                     tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
         mirror(true,true,"zoom","zoom",0.8,1,2,crochet,"cubeOut")
          mirror(true,true,"y","y",0.3,0,3,crochet,"cubeOut")
        elseif curStep == 1004 then
              mirror(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
        elseif curStep == 1016 then
          tween("blackBG",{alpha = 1},stepCrochet*0.008,"cubeIn")
              tweenShader('bars','effect',0.55,crochet*0.002,"cubeIn") 
             tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn") 
            mirror(false,true,"","zoom",0,3,2,crochet,"cubeIn")
            mirror(true,true,"angle","angle",0,-180,2,crochet,"cubeIn")
        elseif curStep == 1024 then
                      setShaderProperty('glou',"money",1.1)
             centerActors({"dadCharacter0", "dadCharacter1"},true)
            setShaderProperty("bars","angle1",0)
             tweenCameraZoom(0.9,crochet*0.002,"cubeInOut")
              tweenShader('bloom','brightness',-0.1,crochet*0.002,"cubeOut") 
            mirror(true,true,"angle","angle",0,0,2,crochet,"cubeOut")
            mirror(true,true,"x","x",0,6,16,crochet,"")
        elseif curStep == 1080 then
              tweenCameraZoom(1.2,crochet*0.002,"cubeInOut")
              tween("boyfriend",{alpha = 0},crochet*0.002,"cubeIn")
            tween("dadCharacter0",{x = getActorX("dadCharacter0")-500,alpha = 0},crochet*0.002,"cubeIn")
            tween("dadCharacter1",{x = getActorX("dadCharacter1")+500,alpha = 0},crochet*0.002,"cubeIn")
        elseif curStep == 1088 then
              tween("boyfriend",{alpha = 1},crochet*0.002,"cubeOut")
              centerActors({"boyfriend"},true)
            mirror(true,true,"x","x",0,6,16,crochet,"")
        elseif curStep == 1112 then
              tween("boyfriend",{x = getActorX("boyfriend")+250},crochet*0.002,"cubeInOut")
        elseif curStep == 1120 then
             tweenCameraZoom(0.9,crochet*0.002,"cubeInOut")
                 
            tween("dadCharacter0",{x = getActorX("dadCharacter0")+500,alpha = 1},crochet*0.002,"cubeOut")
          elseif curStep == 1152 or curStep == 1216 then
            mirror(true,true,"x","x",0,6,16,crochet,"")
          elseif curStep == 1256 then
            tween("blackBG",{alpha = 0},stepCrochet*0.008,"linear")
            tweenCameraZoom(0.55,crochet*0.002,"cubeInOut")
            set("dadCharacter1.x",get("dadCharacter1.x")-1500)
              tween("dadCharacter1",{x = getActorX("dadCharacter1")+500,alpha = 1},crochet*0.002,"cubeInOut")
              centerActors({"dadCharacter0", "dadCharacter1","boyfriend"},false)
          elseif curStep == 1260 then
            mirror(false,true,"","angle",0,-30,4,stepCrochet,"cubeIn")
          elseif curStep == 1264 then
            set('uno.alpha', 1)
            tween("uno",{angleX = -90, angle = -30},crochet*0.001,"quadIn")
            mirror(false,true,"","warp",0,0,1,crochet,"cubeOut")
            tweenShader('bars','effect',0.0,crochet*0.001,"cubeOut") 
             mirror(false,true,"","zoom",0,2,4,stepCrochet,"cubeOut")
             mirror(false,true,"","angle",0,0,4,stepCrochet,"cubeOut")
          elseif curStep == 1268 then
            tween("dos",{angleY = 0, angle = 0, z = 0},crochet*0.001,"quadOut")
            tween("dos",{alpha = 0},crochet*0.001,"quadIn")
            tweenShader('bars','angle1',90,stepCrochet*0.002,"cubeOut") 
            tweenShader('bars','effect',0.2,stepCrochet*0.002,"cubeOut") 
            mirror(true,true,"angle","angle", 15, 0,4,stepCrochet,"cubeOut")
            mirror(true,true,"zoom","zoom", 5, 1.5, 4,stepCrochet,"cubeOut")
          elseif curStep == 1270 then
            tweenShader('bars','angle1',0,stepCrochet*0.002,"cubeIn") 
            tweenShader('bars','effect',0.0,stepCrochet*0.002,"cubeIn") 
          elseif curStep == 1272 then
            tween("tres",{angleY = 0},crochet*0.001,"quadOut")
            tween("tres",{alpha = 0, angleX = 90},crochet*0.001,"quadIn")
            setShaderProperty('bars','angle1', -30) 
            tweenShader('zoomblur','focusPower',3,stepCrochet*0.008,"cubeIn") 
            tweenShader('bars','effect',0.2,stepCrochet*0.004,"cubeOut") 
            tweenShader('bars','angle1',0,crochet*0.001,"cubeIn") 
            tweenShader('fish','power',0.25,crochet*0.002,"cubeIn") 
            tweenShader('bump','dist',-0.2,crochet*0.002,"cubeIn")
            mirror(false,true,"","angle", 0, -90,4,stepCrochet,"cubeOut")
            tweenShader('bloom','brightness',1,crochet*0.002,"linear") 
            mirror(true,true,"zoom","zoom", 2, 5, 4,stepCrochet,"cubeOut")
          elseif curStep == 1276 then
            tween("cuatro",{angleY = 0, angle = 0, z = 0},crochet*0.001,"quadOut")
            tween("cuatro",{alpha = 0, angleX = -90},crochet*0.001,"quadIn")
            mirror(true,true,"angle","angle",30, 0,4,stepCrochet,"cubeOut")
            tweenShader('bars','effect',0.1,stepCrochet*0.004,"cubeIn") 
            mirror(false,true,"","zoom",0, 1, 2,stepCrochet,"cubeOut")
          elseif curStep == 1278 then
            mirror(false,true,"","zoom",0, 5, 2,stepCrochet,"cubeIn")
          elseif curStep == 1280 then
            centrado = true
            movimiento({2,13},4,"cubeOut",true,"x")
            posiciones("other",50,"dadCharacter0")
            posiciones("other",50,"dadCharacter1")
            tweenShader('zoomblur','focusPower',0,stepCrochet*0.004,"cubeOut") 
            mirror(true,true,"x","x", 0, 2 ,8,stepCrochet,"expoOut")
            setShaderProperty("jitter","gAmnt",0.07)
            mirror(false,true,"","warp",0,1,1,crochet,"cubeOut")
            tweenShader('bump','dist',-0.05,crochet*0.002,"cubeOut")
            tweenShader('jitter','gAmnt',0.03,crochet*0.001,"cubeOut")
            tween("blackBG",{alpha = 0.2},crochet*0.01,"cubeOut")
            triggerEvent('screen shake', (crochet * 0.0064) .. ',0.011')
            tweenShader('fish','power',0.3,crochet*0.001,"cubeOut")
              tweenShader('bars','effect',0,crochet*0.002,"cubeOut") 
             tweenShader('bloom','brightness',-0.15,crochet*0.002,"cubeOut") 
             mirror(true,true,"zoom","zoom",3, 1.5, 1,crochet,"cubeOut")
             tweenCameraZoom(0.55,crochet*0.002,"cubeInOut")
             tweenShader('pixel','strength',50,crochet*0.002,"cubeIn") 
             setActorProperty("boyfriend",'alpha', 0)
          elseif curStep == 1284 then
            mirror(false,true,"","zoom",0 ,5, 4,stepCrochet,"cubeIn")
          elseif curStep == 1288 then
            tweenShader('pixel','strength',0,crochet*0.001,"cubeOut") 
            mirror(true,true,"zoom","zoom",1.75, 1, 2,crochet,"cubeIn")
          elseif curStep == 1296 then
            mirror(false,true,"","zoom",0 ,2, 4,stepCrochet,"cubeOut")
          elseif curStep == 1304 then
            tweenShader('greyscale','strength',1,stepCrochet*0.007,"linear") 
            st(true, true, 'pixel', 'strength','strength', 50, 0, 1, crochet, "cubeOut")
            mirror(false,true,"","zoom", 0, 1, 2,crochet,"cubeIn")
          elseif curStep == 1312 then
            setShaderProperty("greyscale","strength",0.0)
            st(true, true, 'pixel', 'strength','strength', 50, 0, 1, crochet, "cubeOut")
            mirror(false,true,"","zoom",0 ,3, 16,stepCrochet,"cubeIn")
          elseif curStep == 1316 then
            tweenShader('pixel','strength',50,crochet*0.001,"cubeIn")
          elseif curStep == 1320 then
            tweenShader('pixel','strength',0,crochet*0.001,"cubeOut") 
            tweenShader('mirror3','angle',360,stepCrochet*0.016,"expoInOut")
            mirror(false,true,"","zoom",0 ,1.5, 2,crochet,"cubeIn")
          elseif curStep == 1328 then
            movimiento({35,-15},3.5,"cubeIn",true,"x")
            mirror(false,true,"","zoom",0 ,1, 16,stepCrochet,"cubeIn")
          elseif curStep == 1336 then
            tweenShader('fish','power',0.5,stepCrochet*0.008,"cubeIn")
            tweenShader('bloom','brightness',-0.6,stepCrochet*0.003,"linear") 
            tweenShader('jitter','gAmnt',0.1,stepCrochet*0.007,"cubeIn") 
            tweenShader('greyscale','strength',1,stepCrochet*0.007,"linear") 
            tweenShader('mirror3','angle',0,stepCrochet*0.016,"expoInOut")
            mirror(false,true,"","zoom",0 ,1, 2,crochet,"expoIn")
          elseif curStep == 1340 then
            st(true, true, 'bloom', 'brightness','brightness', 0.0, -0.8, 3, stepCrochet, "cubeOut")
          elseif curStep == 1344 then
            posiciones("game")
            tweenShader('fish','power',0.3,stepCrochet*0.004,"backOut")
            setShaderProperty("bloom","brightness",-0.15)
            setShaderProperty("jitter","gAmnt",0.03)
            setShaderProperty("greyscale","strength",0.0)
            mirror(false,true,"","zoom",0 ,0.75, 2,crochet,"expoIn")
            set("dadCharacter0.x",get("dadCharacter0.x")+1400)
            set("dadCharacter1.x",get("dadCharacter1.x")-400)
            tweenShader('bars','effect',0.1,crochet*0.002,"backOut") 
            tween("dadCharacter0",{x = getActorX("dadCharacter0")-700},crochet*0.002,"cubeOut")
            tween("dadCharacter1",{x = getActorX("dadCharacter1")+800},crochet*0.002,"cubeOut")
          elseif curStep == 1352 or curStep == 1368 then
            tweenShader('bars','effect',0.2,crochet*0.002,"backIn") 
            mirror(false,true,"","zoom",0 ,2, 2,crochet,"expoIn")
          elseif curStep == 1360 then
            tweenShader('bars','effect',0.15,crochet*0.002,"backIn") 
            mirror(false,true,"","zoom",0 ,1.25, 2,crochet,"expoIn")
          elseif curStep == 1376 then
            tweenShader('bars','effect',0.1,crochet*0.002,"backIn") 
            mirror(false,true,"","zoom",0 , 1, 2,crochet,"expoIn")
          elseif curStep == 1380 then
            tweenShader('bars','effect',0.15,crochet*0.002,"backIn")
            tweenShader('mirror3','zoom',0.75,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1384 then
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1388 then
            tweenShader('bars','effect',0.15,crochet*0.002,"backIn") 
            tweenShader('mirror3','angle',-60,stepCrochet*0.008,"cubeIn")
            tweenShader('mirror3','zoom',2,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1392 then
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1396 then
            tweenShader('mirror3','angle',180,stepCrochet*0.006,"cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1400 then
            tweenShader('bars','effect',0.0,crochet*0.002,"cubeIn") 
            tweenShader('bars','angle1',-360,crochet*0.004,"expoInOut") 
            tween("dadCharacter1",{x = getActorX("dadCharacter1")-1200},crochet*0.002,"cubeIn")
            tweenShader('bloom','brightness',1,stepCrochet*0.008,"cubeIn") 
            tweenShader('jitter','gAmnt',0.1,stepCrochet*0.008,"cubeIn") 
            tweenShader('mirror3','zoom',5,stepCrochet*0.008,"expoIn")
          elseif curStep == 1402 then
            tweenShader('mirror3','angle',420,stepCrochet*0.006,"cubeIn")
          elseif curStep == 1408 then
            setActorProperty("dadCharacter0",'alpha', 0)
            setActorProperty("dadCharacter1",'alpha', 0)
            setActorProperty("boyfriend",'alpha', 1)
            setShaderProperty("color","hueShift",1.1)
            movimiento({0,0,4},4,"cubeOut",false,"y")
            posiciones("other",50,"boyfriend")
            tweenShader('bloom','brightness',-0.15,stepCrochet*0.004,"cubeOut") 
            tweenShader('jitter','gAmnt',0.03,stepCrochet*0.004,"cubeOut") 
            tweenShader('mirror3','angle',360,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1412 then
            st(true, true, 'mirror3', 'angle','angle', 0, 15, 4, stepCrochet, "cubeIn")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1416 then
            tweenShader('mirror3','angle',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1424 then
            st(true, true, 'mirror3', 'angle','angle', -15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',0.9,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1428 then
            tweenShader('mirror3','angle',15,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1430 then
            tweenShader('mirror3','angle',0,stepCrochet*0.002,"cubeOut")
          elseif curStep == 1432 then
            tweenShader('mirror2','dist',-0.2,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror2','y',2,stepCrochet*0.008,"expoIn")
            tweenShader('jitter','gAmnt',0.06,stepCrochet*0.008,"cubeIn") 
            st(true, true, 'mirror3', 'angle','angle', -15, 15, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.004,"cubeOut")
            st(true, true, 'bars', 'angle1','angle1', 0.0, -360, 16, stepCrochet, "expoInOut")
          elseif curStep == 1436 then
            tweenShader('mirror2','dist',0.0,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','angle',0,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','zoom', 0.5,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1440 then
            tweenShader('jitter','gAmnt',0.02,stepCrochet*0.008,"cubeOut")
            st(true, true, 'mirror3', 'angle','angle', -15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1444 then
            tweenShader('mirror3','angle',15,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1448 then
            tweenShader('mirror3','angle',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1456 then
            st(true, true, 'mirror3', 'angle','angle', -15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.003,"cubeOut")
          elseif curStep == 1459 then
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.003,"cubeIn")
          elseif curStep == 1460 then
            tweenShader('mirror3','angle',15,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1462 then
            tweenShader('mirror3','angle',0,stepCrochet*0.002,"cubeOut")
            tweenShader('mirror3','zoom',1.0,stepCrochet*0.002,"cubeOut")
          elseif curStep == 1464 then
            st(true, true, 'bars', 'angle1','angle1', 0.0, -30, 4, stepCrochet, "cubeOut")
            tweenShader('mirror2','dist',-0.2,stepCrochet*0.004,"cubeOut")
            st(true, true, 'mirror2', 'y','y', 0, 2, 8, stepCrochet, "cubeIn")
            st(true, true, 'mirror3', 'angle','angle', -15, 15, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.002,"cubeOut")
          elseif curStep == 1466 then
            tweenShader('mirror3','zoom',1.15,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1468 then
            st(true, true, 'bars', 'angle1','angle1', -30.0, 360, 8, stepCrochet, "cubeOut")
            tweenShader('mirror2','dist',0.0,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','angle',-15,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1472 then
            st(true, true, 'mirror3', 'angle','angle', 180, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1476 then
            tweenShader('mirror3','angle',-15,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1480 then
            tweenShader('mirror3','angle',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1484 then
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1488 then
            st(true, true, 'mirror3', 'angle','angle', 15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1492 then
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1494 then
            st(true, true, 'mirror3', 'angle','angle', -15, -7, 2, stepCrochet, "cubeOut")
          elseif curStep == 1496 then
            st(true, true, 'mirror3', 'angle','angle', 15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.008,"cubeIn")
          elseif curStep == 1500 then
            tweenShader('mirror3','angle',-360,stepCrochet*0.008,"expoInOut")
          elseif curStep == 1504 then
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1508 then
            st(true, true, 'mirror3', 'angle','angle', 0, -15, 4, stepCrochet, "cubeIn")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1512 then
            tweenShader('mirror3','angle',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1516 then
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1520 then
            movimiento({0,0,20},3.5,"cubeIn",false,"y")
            st(true, true, 'mirror3', 'angle','angle', 15, 0, 4, stepCrochet, "cubeOut")
          elseif curStep == 1524 then
            tweenShader('mirror3','angle',180,stepCrochet*0.012,"expoIn")
            tweenShader('mirror3','zoom',5,stepCrochet*0.012,"expoIn")
          elseif curStep == 1528 then
            tweenShader('bloom','brightness',1,stepCrochet*0.008,"cubeIn") 
            tweenShader('fish','power',0.5,stepCrochet*0.004,"cubeIn")
            tweenShader('jitter','gAmnt',0.1,stepCrochet*0.008,"cubeIn") 
          elseif curStep == 1536 then
            tween("blackBG",{alpha = 0.2},stepCrochet*0.004,"cubeOut")
            setShaderProperty("color","hueShift",1.0)
            posiciones("game")
            setActorProperty("dadCharacter0",'alpha', 1)
            setActorProperty("dadCharacter1",'alpha', 1)
            set("boyfriend.x",get("boyfriend.x")+500)
            set("dadCharacter1.x",get("dadCharacter1.x")-400)
            st(true, true, 'bars', 'angle1','angle1', 0.0, 30, 4, stepCrochet, "cubeOut")
            tween("dadCharacter1",{x = getActorX("dadCharacter1")+400},crochet*0.002,"cubeOut")
            tween("boyfriend",{x = getActorX("boyfriend")-500},crochet*0.002,"cubeOut")
            tweenShader('bloom','brightness',-0.15,stepCrochet*0.004,"cubeOut") 
            tweenShader('bars','effect',0.1,crochet*0.001,"cubeOut") 
            tweenShader('fish','power',0.2,stepCrochet*0.004,"backOut")
            tweenShader('jitter','gAmnt',0.02,stepCrochet*0.008,"cubeOut") 
            tweenShader('mirror3','angle',350,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
            set("defaultCamZoom", 0.5)
            setProperty('', 'cameraSpeed', 0)
          elseif curStep == 1540 then
            tweenShader('bars','angle1',-390,stepCrochet*0.008,"expoInOut") 
            tweenShader('bloom','brightness',-0.6,stepCrochet*0.003,"cubeIn") 
            st(true, true, 'mirror3', 'y','y', 0, -0.5, 4, stepCrochet, "expoIn")
            tweenShader('mirror3','angle',330,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1544 then
            tweenShader('bars','effect',0.2,crochet*0.001,"backOut") 
            tweenShader('mirror3','dist',-0.3,stepCrochet*0.003,"cubeOut")
            tweenShader('pixel','strength',50,crochet*0.006,"cubeIn")
            st(true, true, 'bloom', 'brightness','brightness', 1, 0, 3, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'x','x', 0.4, 0, 2, stepCrochet, "cubeOut")
            tweenShader('mirror3','y',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','angle',540,stepCrochet*0.002,"cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.003,"cubeOut")
          elseif curStep == 1546 then
            tweenShader('mirror3','dist',0.0,stepCrochet*0.004,"cubeIn")
            st(true, true, 'mirror3', 'x','x', -0.4, 0, 4, stepCrochet, "cubeIn")
            tweenShader('mirror3','angle',735,stepCrochet*0.002,"cubeOut")
          elseif curStep == 1547 then
            tweenShader('bloom','brightness',-0.6,stepCrochet*0.002,"cubeIn") 
            tweenShader('mirror3','zoom',1,stepCrochet*0.003,"cubeIn")
          elseif curStep == 1548 then
            tweenShader('mirror3','angle',705,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1550 then
            tweenShader('bars','effect',0.1,crochet*0.001,"backOut") 
            tweenShader('bars','angle1',-330,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'bloom', 'brightness','brightness', 1, 0, 4, stepCrochet, "cubeOut")
            tweenShader('pixel','strength',0,crochet*0.004,"cubeOut")
            st(true, true, 'mirror3', 'x','x', 0.4, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','angle',720,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1554 then
            tweenShader('bloom','brightness',-0.6,stepCrochet*0.005,"cubeIn") 
            tweenShader('mirror3','y',0.25,stepCrochet*0.006,"cubeIn")
            st(true, true, 'mirror3', 'angle','angle', 0, -30, 6.5, stepCrochet, "cubeIn")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.006,"cubeIn")
          elseif curStep == 1560 then
            sxm = true
            centrado = false
            tweenShader('bars','effect',0.2,crochet*0.001,"cubeIn") 
            tweenActorColor('dadCharacter0',255,255,255,0,0,0,stepCrochet*0.002, 'cubeOut')
            tweenActorColor('dadCharacter1',255,255,255,0,0,0,stepCrochet*0.002, 'cubeOut')
            tweenActorColor('boyfriend',255,255,255,0,0,0,stepCrochet*0.002, 'cubeOut')
            tweenShader('bars','angle1',-360,stepCrochet*0.004,"cubeOut") 
            tweenShader('mirror3','dist',-0.3,stepCrochet*0.004,"cubeOut")
            st(true, true, 'bloom', 'brightness','brightness', 1, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'jitter', 'gAmnt','gAmnt', 0.1, 0.02, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', 1, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'angle','angle', 15, 0, 4, stepCrochet, "cubeOu")
            tweenShader('mirror3','zoom',2,stepCrochet*0.002,"cubeOut")
          elseif curStep == 1562 then
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1564 then
            sxm = false
            bf = true
            tweenShader('bars','effect',0.1,crochet*0.001,"cubeOut") 
            tweenShader('bars','angle1',-390,stepCrochet*0.002,"cubeOut") 
            tweenShader('mirror3','dist',0.0,stepCrochet*0.004,"cubeIn")
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.6, 3, stepCrochet, "cubeIn")
            st(true, true, 'jitter', 'gAmnt','gAmnt', 0.1, 0.02, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', -1, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'angle','angle', -15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.002,"cubeOut")
          elseif curStep == 1566 then
            tweenShader('bars','angle',-340,stepCrochet*0.002,"cubeIn") 
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1568 then
            bf = false
            centrado = true
            setShaderProperty('bloom','brightness',-0.15)
            tweenActorColor('dadCharacter0',0,0,0,255,255,255,crochet*0.001, 'cubeOut')
            tweenActorColor('dadCharacter1',0,0,0,255,255,255,crochet*0.001, 'cubeOut')
            tweenActorColor('boyfriend',0,0,0,255,255,255,crochet*0.001, 'cubeOut')
            tweenShader('bars','angle1',-360,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'mirror3', 'y','y', 1, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'angle','angle', -90, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1572 then
            tweenShader('mirror3','x',1,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1576 then
            setActorProperty("boyfriend",'alpha', 0)
            movimiento({2,13},0.6,"cubeOut",true,"x")
            posiciones("other",50,"dadCharacter0")
            posiciones("other",50,"dadCharacter1")
            tweenShader('bars','effect',0.05,crochet*0.001,"cubeOut") 
            tweenShader('bars','angle1',-375,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.6, 6, stepCrochet, "cubeOut")
            tweenShader('mirror3','dist',0.2,stepCrochet*0.003,"cubeOut")
            tweenShader('greyscale','strength',1,stepCrochet*0.004,"cubeOut") 
            tweenShader('jitter','gAmnt',0.04,stepCrochet*0.003,"cubeOut") 
            tweenShader('mirror3','x',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','angle',15,stepCrochet*0.003,"cubeOut")
            tweenShader('mirror3','zoom',0.9,stepCrochet*0.003,"cubeOut")
          elseif curStep == 1579 then
            movimiento({35,-15},0.6,"cubeIn",true,"x")
            tweenShader('mirror3','dist',0.0,stepCrochet*0.003,"cubeIn")
            tweenShader('jitter','gAmnt',0.02,stepCrochet*0.003,"cubeIn") 
            tweenShader('mirror3','y',-1,stepCrochet*0.003,"cubeIn")
            tweenShader('mirror3','angle',-15,stepCrochet*0.003,"cubeIn")
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.003,"cubeIn")
          elseif curStep == 1582 then
            posiciones("game")
            setActorProperty("boyfriend",'alpha', 1)
            tweenShader('bars','effect',0.5,crochet*0.001,"cubeIn") 
            tweenShader('bars','angle1',-360,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'bloom', 'brightness','brightness', 1, 0, 4, stepCrochet, "cubeOut")
            setShaderProperty('greyscale','strength',0) 
            tweenShader('mirror3','y',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','angle',0,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1.25,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1586 then
            movimiento({0,0,4},4,"cubeOut",false,"y")
            posiciones("other",50,"boyfriend")
            setActorProperty("dadCharacter1",'alpha', 0)
            setActorProperty("dadCharacter0",'alpha', 0)
            tweenShader('bars','effect',0.15,stepCrochet*0.003,"cubeOut") 
            tweenShader('bars','angle1', 0,stepCrochet*0.012,"expoInOut") 
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.4, 4, stepCrochet, "cubeOut")
            tweenShader('fish','power',0.3,stepCrochet*0.004,"cubeOut")
            tweenShader('greyscale','strength',1,stepCrochet*0.004,"cubeOut") 
            tweenShader('jitter','gAmnt',0.0,stepCrochet*0.004,"cubeOut") 
            tween("blackBG",{alpha = 1},stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','y',1,stepCrochet*0.006,"expoIn")
            tweenShader('mirror3','angle',-180,stepCrochet*0.014,"cubeIn")
            tweenShader('mirror3','zoom',0.9,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1589 then
            tweenShader('bars','effect',0.25,stepCrochet*0.003,"cubeIn") 
          elseif curStep == 1592 then
            tweenShader('bars','effect',0.1,stepCrochet*0.006,"backOut") 
            st(true, true, 'bloom', 'brightness','brightness', 1, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','y',2,stepCrochet*0.008,"cubeOut")
            tweenShader('mirror3','zoom',3,stepCrochet*0.008,"cubeIn")
          elseif curStep == 1596 then
            tweenShader('bloom','brightness',1,stepCrochet*0.004,"cubeIn")
            tweenShader('greyscale','strength',0,stepCrochet*0.004,"cubeIn") 
            tween("blackBG",{alpha = 0.2},stepCrochet*0.004,"cubeIn")
          elseif curStep == 1600 then
            posiciones("game")
            setActorProperty("dadCharacter1",'alpha', 1)
            setActorProperty("dadCharacter0",'alpha', 1)
            tween("boyfriend",{y = getActorY("boyfriend")},crochet*0.001,"cubeOut")
            tweenShader('bars','effect',0.2,stepCrochet*0.004,"backOut") 
            tweenShader('bars','angle1', -30,stepCrochet*0.004,"cubeOut") 
            tweenShader('bloom','brightness',-0.15,stepCrochet*0.004,"cubeOut")
            tweenShader('fish','power',0.2,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','dist',-0.3,stepCrochet*0.004,"cubeOut")
            tweenShader('jitter','gAmnt',0.02,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'mirror3', 'y','y', 0.1, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','angle',-360,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1604 then
            tweenShader('mirror3','dist',0.0,stepCrochet*0.004,"cubeIn")
            tweenShader('mirror3','zoom',1.0,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1608 then
            centrado = false
            sxm = true
            tweenShader('bars','effect',0.15,stepCrochet*0.004,"backOut") 
            st(true, true, 'bars', 'angle1','angle1', 30, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.15, 3, stepCrochet, "cubeOut")
            st(true, true, 'pixel', 'strength','strength', 50, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', 0.4, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'angle','angle', -15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.006,"cubeIn")
          elseif curStep == 1611 then
            tweenShader('bloom','brightness',-0.6,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1614 then
            bf = true
            sxm = false
            tweenShader('bars','effect',0.1,stepCrochet*0.004,"backOut") 
            st(true, true, 'bars', 'angle1','angle1', -30, 15, 4, stepCrochet, "cubeOut")
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.15, 4, stepCrochet, "cubeOut")
            st(true, true, 'pixel', 'strength','strength', 50, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', -0.4, 0, 4, stepCrochet, "cubeIn")
            st(true, true, 'mirror3', 'angle','angle', 15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1.0,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1618 then
            bf = false
            centrado = true
            tweenShader('bars','effect',0.15,stepCrochet*0.004,"cubeOut") 
            tweenShader('bars','angle1', 15,stepCrochet*0.004,"cubeOut") 
            tweenShader('fish','power',0.3,stepCrochet*0.004,"cubeOut")
            tweenShader('jitter','gAmnt',0.04,stepCrochet*0.003,"cubeOut") 
            st(true, true, 'mirror3', 'y','y', -0.5, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.003,"cubeOut")
          elseif curStep == 1621 then
            tweenShader('jitter','gAmnt',0.02,stepCrochet*0.002,"cubeIn") 
            tweenShader('mirror3','zoom',1.5,stepCrochet*0.003,"cubeIn")
          elseif curStep == 1624 then
            centrado = false
            bf = true
            tweenShader('bars','effect',0.15,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'bars', 'angle1','angle1', -30, -50, 4, stepCrochet, "cubeOut")
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.15, 4, stepCrochet, "cubeOut")
            tweenShader('fish','power',0.2,stepCrochet*0.004,"cubeOut")
            tweenShader('mirror3','dist',-0.3,stepCrochet*0.004,"cubeOut")
            st(true, true, 'jitter', 'gAmnt','gAmnt', 0.1, 0.02, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', 0.4, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','angle',30,stepCrochet*0.002,"cubeOut")
            tweenShader('mirror3','zoom',2,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1626 then
            tweenShader('mirror3','angle',40,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1628 then
            bf = false
            sxm = true
            tweenShader('bars','effect',0.2,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'bars', 'angle1','angle1', 50, 15, 4, stepCrochet, "cubeOut")
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.15, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','dist',0.0,stepCrochet*0.004,"cubeIn")
            st(true, true, 'jitter', 'gAmnt','gAmnt', 0.1, 0.02, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', -0.4, 0, 4, stepCrochet, "cubeIn")
            tweenShader('mirror3','angle',-180,stepCrochet*0.002,"cubeOut")
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1630 then
            tweenShader('mirror3','angle',0,stepCrochet*0.002,"cubeIn")
          elseif curStep == 1632 then
            sxm = false
            centrado = true
            tweenShader('bars','effect',0.1,stepCrochet*0.004,"cubeOut") 
            st(true, true, 'bars', 'angle1','angle1', -90, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'bloom', 'brightness','brightness', 1, -0.15, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'y','y', 0.4, 0, 4, stepCrochet, "cubeOut")
            st(true, true, 'mirror3', 'angle','angle', 15, 0, 4, stepCrochet, "cubeOut")
            tweenShader('mirror3','zoom',1.0,stepCrochet*0.004,"cubeOut")
          elseif curStep == 1636 then
            tweenShader('bars','angle1', 15,stepCrochet*0.004,"cubeIn") 
            tweenShader('greyscale','strength',1,stepCrochet*0.003,"cubeIn") 
            tweenShader('mirror3','zoom',0.8,stepCrochet*0.004,"cubeIn")
          elseif curStep == 1640 then
            setShaderProperty('greyscale','strength',0) 
            tweenShader('bars','angle1', 90,stepCrochet*0.003,"cubeIn") 
            tweenShader('bloom','brightness', 1,stepCrochet*0.006,"cubeIn") 
            tweenShader('fish','power',0.4,stepCrochet*0.004,"cubeOut")
            tweenShader('jitter','gAmnt',0.1,stepCrochet*0.006,"cubeIn") 
            tweenShader('mirror3','angle',-180,stepCrochet*0.006,"expoIn")
            tweenShader('mirror3','zoom',5,stepCrochet*0.005,"expoIn")
            tweenShader('bars','effect',0.0,stepCrochet*0.005,"cubeOut") 
            set("defaultCamZoom", 0.6) 
          elseif curStep == 1646 then
            speedxd = 0.78
            set('dadCharacter0.alpha', 0)
            set('dadCharacter1.alpha', 0)
            set('boyfriend.alpha', 0)
            setShaderProperty("color","hueShift",1.1)
            setShaderProperty("bars","angle1",-90)
            tween("blackBG",{alpha = 0.0},stepCrochet*0.004,"cubeOut")
            tweenShader('fish','power',0.2,stepCrochet*0.008,"backOut")
            tweenShader('jitter','gAmnt',0.01,stepCrochet*0.008,"cubeOut") 
            tweenShader('mirror3','angle',-360,stepCrochet*0.008,"backOut")
            tweenShader('bloom','brightness', -0.15,stepCrochet*0.008,"cubeOut") 
            st(true, true, 'mirror3', 'zoom','zoom', 0.8, 1, 8, stepCrochet, "backOut")
            tweenShader('bars','effect',0.15,stepCrochet*0.008,"backOut") 
            tweenShader('bars','angle1',0.0,stepCrochet*0.008,"backOut") 
            tween("nh",{angle = 0, angleY = 0},stepCrochet*0.008,"backOut")
            set("defaultCamZoom", 0.45) 
          elseif curStep == 1654 then
            tween("nh",{angle = -50, angleY = 90, z = 800},stepCrochet*0.012,"expoIn")
            tweenShader('mirror3','angle',-340,stepCrochet*0.012,"expoIn")
            tweenShader('mirror3','y',-0.4,stepCrochet*0.012,"expoIn")
            tweenShader('greyscale','strength',1,stepCrochet*0.012,"linear") 
            tweenShader('bars','effect',0.5,stepCrochet*0.012,"expoIn") 
            tweenShader('bars','angle1',-90.0,stepCrochet*0.012,"expoIn") 
            tweenShader('bloom','brightness', -1,stepCrochet*0.012,"expoIn") 
            tweenShader('jitter','gAmnt',0.1,stepCrochet*0.012,"expoIn") 
            tweenCameraZoom(0.9,stepCrochet*0.012,"expoIn")
          

    end
    --eldog

    if curStep >= 1408 and curStep < 1536 then
      if curStep % 2 == 0 then
        mirror(true,true,"x","x",0, 2, 2,stepCrochet,"")
      end
      if curStep % 8 == 0 then
        tweenShader('bars','effect',0.1,crochet*0.001,"cubeOut") 
      elseif curStep % 8 == 4 then
        tweenShader('bars','effect',0.25,crochet*0.001,"cubeIn") 
      end
    end

    if curStep >= 1336 and curStep < 1384 then
        if curStep % 8 == 0 then
            mirror(true,true,"x","x", 0, -2, 8,stepCrochet,"expoIn")
        end
    end

    if curStep>=1280 and curStep<1336 and curStep % 8== 0 then

        local i=(curStep-1280)/8
        local pattern={{2,-15,"cubeOut"},{0,0,"cubeIn"},{-2,15,"cubeOut"},{0,0,"cubeIn"}}
        local p=pattern[(i%4)+1]
        tweenShader('mirror','x',p[1],stepCrochet*0.008,p[3])

        if curStep < 1320 then
          tweenShader('mirror3','angle',p[2],stepCrochet*0.008,p[3])
        end

    end

    if curStep >= 1536 and curStep < 1584 or curStep >= 1600 and curStep < 1646 then
        local s = curStep % 32 
        if s == 0 or s == 8 or s == 14 or s == 24 or s == 28 then
            bump1, bloom1 = 2, 3
            st(true, true, 'mirror2', 'barrel','barrel', -1, -0.15, 3, stepCrochet, "cubeOut")
            hue(0.5,crochet*0.001,"cubeOut")
        end

    end
    if curStep >= 1280 and curStep < 1536  then 
        if curStep % 8 == 0 or curStep % 32 == 22 then
            bump1, bloom1 = 2, 3
            st(true, true, 'mirror2', 'barrel','barrel', -2, -0.25, 3, stepCrochet, "cubeOut")
            if curStep < 1408 then hue(0.5,crochet*0.001,"cubeOut") end
        end
    end
    if curStep >= 1260 and curStep < 1280 then
        if curStep % 4 == 0 then
            bloom1 = 8
            setShaderProperty("jitter","gAmnt",0.07)
            tweenShader('jitter','gAmnt',0,crochet*0.001,"cubeOut") 
            
        end
    end
    if curStep >= 1024 and curStep < 1264 then
        local s = curStep % 32 
        if s == 0 or s == 6 or s == 12 then
            bloom(4,1,crochet,1.5,"")
            mirror(false,true,"","y",0,0,1,crochet,"cubeOut")
            tweenShader('bars','effect',0.1,crochet*0.001,"cubeOut") 
           local characters = {"dadCharacter0", "dadCharacter1", "boyfriend"}

            for i, char in ipairs(characters) do
                local randomDir = math.random(0, 3)       
                FDGODTrail(char, randomDir, 1)
            end
        elseif s == 30 or s == 4 or s == 10 then
            tweenShader('bars','effect',0.2,crochet*0.0005,"cubeIn") 
            mirror(false,true,"","y",0,0.25,0.5,crochet,"cubeIn")
        end
        if curStep % 4 == 0 then
            mirror(false,true,"","zoom",0,1.15,0.5,crochet,"cubeOut")
        elseif curStep % 4 == 2 then
                    mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
        end
   end
    if (curStep >= 624 and curStep <= 638 or curStep >= 720 and curStep <= 734) and curStep % 2 == 0 then
       local baseStep = curStep >= 720 and 720 or 624
        local i = (curStep - baseStep) / 2


        local zoom = 1.5 + i * 0.25
        local angle = (i % 2 == 0) and 15 or 0
        local x = (i % 2 == 0) and -0.1 or 0
        local ease = (i % 2 == 0) and "cubeOut" or "cubeIn"

        if i == 4 then angle,x = 15,-0.1
        elseif i == 2 or i == 6 then angle,x = -15,0.1 end

        if curStep == 638 or curStep == 734 then zoom = 1; angle = 0; x = 0 end

        mirror(false,true,"","zoom",0,zoom,0.5,crochet,ease)
        mirror(false,true,"","angle",0,angle,0.5,crochet,ease)
        mirror(false,true,"","x",0,x,0.5,crochet,ease)
        
    end

        
    if (
        (curStep >= 624 and curStep <= 636) or
        (curStep >= 720 and curStep <= 732)
    ) and curStep % 4 == 0 then

        local baseStep = curStep >= 720 and 720 or 624
        local j = (curStep - baseStep) / 4

        if j < 3 then
            local barValue = 0.1 + j * 0.1
            tweenShader('bars','effect',barValue,crochet*0.001,"cubeOut")
        else
            tweenShader('bars','effect',0.55,crochet*0.001,"cubeIn")
        end
    end



    if curStep >= 128 and curStep < 240 then
    if curStep % 4 == 0 then
         mirror(true,true,"zoom","zoom",0.9,1,1,crochet,"cubeOut")
    end
   end
   if curStep >= 256 and curStep < 513 then
    local zoomValue = 0.87
        if curStep % 32 == 0 then
            zoomValue = 0.8
        end

        if curStep % 16 == 0 or curStep % 16 == 6 then
            tweenShader('bump','barrel',0,crochet*0.001,"cubeOut")
            tweenShader('bump','zoom', 1, crochet*0.001,"cubeOut") 
            tweenCameraZoom(0.6, crochet*0.0005,"cubeOut")
        elseif curStep % 16 == 4 or curStep % 16 == 14 then
            tweenCameraZoom(0.5, crochet*0.0005,"cubeIn")
            tweenShader('bump','barrel',-0.2, crochet*0.0005,"cubeIn")
            tweenShader('bump','zoom', zoomValue, crochet*0.0005,"cubeIn") 
        end

        if curStep % 32 == 0 then
            bloom(4,1,crochet,2,"cubeOut")
            tweenShader('bars','effect',0.07,crochet*0.002,"cubeOut") 
            mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")

        elseif curStep % 32 == 24 then
            local sign = (math.floor(curStep / 32) % 2 == 0) and 1 or -1
            local angle = 15 * sign

            mirror(false,true,"","angle",0,angle,2,crochet,"cubeIn")
            bloom(1,4,crochet,2,"cubeIn")
            tweenShader('bars','effect',0.25,crochet*0.002,"cubeIn") 
            end
        
   end

    if curStep >= 512 and curStep < 752 then
        if curStep % 32 == 0 then
            bloom(4,1,crochet,2,"cubeOut")
        end
        if (curStep % 16 == 0 or curStep % 16 == 4 or curStep % 16 == 8 or curStep % 16 == 11 or curStep % 16 == 14)
        and curStep ~= lastShakeStep then

            lastShakeStep = curStep

            tweenShader('bump','barrel',0,crochet*0.0005,"cubeOut")
            tweenShader('bump','zoom', 1, crochet*0.0005,"cubeOut") 
            tweenCameraZoom(0.6, crochet*0.0005,"cubeOut")

            if shakeX then
                x = 0.015 * shakeSign
                y = 0
            else
                x = 0
                y = 0.015 * shakeSign
            end

            shakeX = not shakeX
            shakeSign = -shakeSign

        elseif curStep % 16 == 3 or curStep % 16 == 7 or curStep % 16 == 10 or curStep % 16 == 13 or curStep % 16 == 15 then
            tweenCameraZoom(0.5, crochet*0.0005,"cubeIn")
            tweenShader('bump','barrel',-0.2, stepCrochet*0.001,"cubeIn")
            tweenShader('bump','zoom', 0.87, stepCrochet*0.001,"cubeIn") 
        end
    end


   if curStep >= 768 and curStep < 1008 then
        if curStep % 32 == 0 or curStep % 32 == 8 or curStep % 32 == 14 or curStep % 32 == 24 or curStep % 32 == 28 then
            setShaderProperty("bump","zoom",0.7)
            tweenShader('bump','zoom', 1, crochet*0.001,"backOut") 
            local characters = {"dadCharacter0", "dadCharacter1", "boyfriend"}

            for i, char in ipairs(characters) do
                local randomDir = math.random(0, 3)       
                local randomAmount = math.random(1, 4) 
                FDGODTrail(char, randomDir, randomAmount)
            end
        end
    end



end

function hue(range,time,ease)
    local h=math.random()
    local t=math.max(0,math.min(1,h+(math.random()*range*2-range)))

    setShaderProperty("color","hueShift",h)
    tweenShader('color','hueShift',t,time,ease)
end

local trailCount = 0
local trailLimit = 10
local angleShift = 15 


function FDGODTrail(character, data, amount)
    amount = amount or 1
    local charX = getActorX(character)
    local charY = getActorY(character)

    for i = 1, amount do
        local name = 'trail_' .. os.clock() .. '_' .. trailCount
        trailCount = trailCount + 1

        makeSpriteCopy(name, character)
        set(name .. ".alpha", 1)

        if character == 'dadCharacter0' then
            setActorColor(name, 255, 120, 0)
        elseif character == 'dadCharacter1' then
            setActorColor(name, 0, 220, 255)
        else
            setActorColor(name, 255, 255, 255)
        end

        tween(name, { alpha = 0 }, stepCrochet * 0.001 * 16, "cubeInOut", function()
            destroySprite(name)
        end)
        tweenScaleX(name, 1.25, stepCrochet * 0.001 * 8, 'cubeOut')
        tweenScaleY(name, 1.25, stepCrochet * 0.001 * 8, 'cubeOut')

        local angle = (data or math.random(0,3)) * (math.pi / 2)
        local shift = math.rad(angleShift * ((i % 2 == 0) and 1 or -1))

        local offsetX = charX + 300 * math.sin(angle + shift)
        local offsetY = charY + 100 * math.cos(angle + shift)
        tweenActorProperty(name, 'x', offsetX, stepCrochet * 0.001 * 8, "quadInOut")
        tweenActorProperty(name, 'y', offsetY, stepCrochet * 0.001 * 8, "quadInOut")

        setActorLayer(name, getActorLayer(character) + 1)
        setBlendMode(name, "ADD")
    end
end

