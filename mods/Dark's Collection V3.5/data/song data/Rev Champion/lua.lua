
function createPost()
 
    
       makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.3, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dad')-2)
  
    --setStageColorSwap("hue",0.475)
        local shaders = {  
              {"ImageFloat", "ImageFloat", {strength=0}},
          
              {"SunRayG", "Sunrays", {strength = 0.75}},
               
         {"color", "ColorOverrideEffect", {red = 1.3 ,blue = 1.7 , green = 1.3}},
            {"greyscale", "GreyscaleEffect", {strength = 0}},
              {"ca", "ChromAbEffect", {strength = 0}},
        {"bloom", "BloomEffect", {contrast = 1.75 , brightness = -0.4,effect = 1,strength = 0.1}},
        {"mirror1", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0}},
         {"bloom2", "BloomEffect", {contrast = 1.4,brightness = -0.1}},
         {"pixel", "MosaicEffect", {strength = 10}},
            {"blur", "zoomblur", {focusPower = 5, posY = -1}},

          {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0}},
        
       
        {"pez", "EyeFishEffect", {power = 0.2}},
        {"vignette", "vignette", {strength = 15,size = 0.25}},
        {"bars", "bars", {effect = 0,effect2 = 0, angle1 = 0.3 , angle2 = 0}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)

        setCameraShader('game', name)
        if name == "blur" or name == "bump"then
             setCameraShader('hud', name)
        end
      
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
     setCamOffset(330,-200)
    setCamZoom(1.5)
     fadeCamera("game","black",stepCrochet*0.000001)
    hudTween(0, crochet, 1, "quadOut")

         
end
function bloomBurst(s, t, ease)

    setShaderProperty('bloom', 'strength', s)
    tweenShader('bloom', 'strength', 0.2, stepCrochet * 0.001 * t, ease)
end
local perlinCa = 0
local perlinCaSpeed = 15.0
local perlinCaRange = 0.014
local time = 0

function update(elapsed)
    time = time + elapsed
    setShaderProperty('SunRayG', 'iTime', time)
    
      setShaderProperty("ImageFloat","iTime",time)
      if perlinCaRange == 0 then
        setShaderProperty('ca', 'strength', 0.002)
    else
        perlinCa = perlinCa + (elapsed * math.random() * perlinCaSpeed)
        local strength = (-0.5 + perlin(0, perlinCa, 0)) * perlinCaRange
        setShaderProperty('ca', 'strength', strength)
    end
  
end
function bump(dur3, dur4)

    st(true,true,'ImageFloat','strength','strength',
        1,0,dur4,crochet,"quadOut")

    st(true,true,'bump','zoom','zoom',
        0.75,1.025,dur3,crochet,"quadOut")

    st(true,true,'bump','x','x',
        0.015,0,dur3,crochet,"quadOut")
end


function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror1',value,valor)
    end
    if tween then
        tweenShaderProperty('mirror1',value2,valor2, speed*0.001*s,ease)
    end
end
function startSong()
      fadeCamera("game","black",crochet*0.032,true)
     tweenCamOffset(330,0,crochet,28,"quadOut")
      tweenCamZoom(0.55,crochet,28,"quadinOut")
 --tweenShader("pez", "power",0.05, crochet * 0.032, "quadOut")
    --tweenShader("bars", "effect",0.1, crochet * 0.032, "quadOut")
     tweenShader("pixel", "strength",0, crochet * 0.032)
     tweenShader("blur", "focusPower",0, crochet * 0.032)
   -- mirror(false,true,"","zoom",0,1,32,crochet,"quadOut")
end
function stepHit()
    if curStep == 120 then
         setCamOffset(-300,100)
        setCamZoom(1)
    elseif curStep == 124 then
        setCamOffset(900,100)
    end
    
    if curStep == 120  or curStep == 248 or curStep == 376 or curStep == 760 or curStep == 888
    or curStep == 1016 or curStep == 1656 or curStep == 1784 then
        mirror(false,true,"","zoom",0,2.5,1,crochet,"cubeOut")
        if curStep == 248  or curStep == 376 or curStep == 760 then
        tweenShader("bars", "effect",0.3, crochet * 0.001, "cubeOut")
         end
    elseif curStep == 126  or curStep == 254 or curStep == 382 or curStep == 766 or curStep == 894
    or curStep == 1022 or curStep == 1662 or curStep == 1790 then
         if curStep == 254  or curStep == 382 or curStep == 766 then
        tweenShader("bars", "effect",0, crochet * 0.0005, "cubeIn")
         end
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
    elseif curStep == 128 or curStep == 384 or curStep == 640 or curStep == 896
    or curStep == 1152 or curStep == 1536 or curStep == 1792 then
        if curStep == 1536 then
            setStageColorSwap("hue",0.525)
            end
                flashCamera("hud","",crochet*0.002)
                hudTween(1, crochet, 2, "quadOut")
        tweenCamOffset(0,0,crochet,2,"quadOut")
    elseif curStep == 556 or curStep == 620 then
         tweenShader("bars", "effect",0.55, crochet * 0.001, "cubeIn")
    elseif curStep == 574 or curStep == 638 then
         tweenShader("bars", "effect",0, crochet * 0.0005, "cubeIn")
    elseif curStep == 1088 then
                st(true,true,'bloom2','brightness','brightness',
        1,-0.1,2,crochet,"cubeout")
        hudTween(0, crochet, 2, "quadOut")
         tweenShader("bloom", "brightness",-0.7, crochet * 0.004,"cubeOut")
         tweenShader("greyscale", "strength",1, crochet * 0.004,"cubeOut")
        tweenShader("blur", "focusPower",5, crochet * 0.004,"cubeOut")
          mirror(false,true,"","zoom",0,2.5,2,crochet,"cubeOut")
        tweenShader("bars", "effect",0.3, crochet * 0.002, "cubeOut")
    elseif curStep == 1096 then
        st(true,true,'bloom2','brightness','brightness',
        0.7,-0.1,2,crochet,"cubeout")
    elseif curStep == 1104 then
        st(true,true,'bloom2','brightness','brightness',
        0.25,-0.1,2,crochet,"cubeout")
         tweenShader("bloom", "brightness",-0.9, crochet * 0.004)
    elseif curStep == 1112 then
        st(true,true,'bloom2','brightness','brightness',
        0.1,-0.1,2,crochet,"cubeout")
    elseif curStep == 1120 then
          tweenShader("blur", "focusPower",0, crochet * 0.008,"cubeIn")
         tweenShader("bloom", "brightness",-0.4, crochet * 0.008,"cubeIn")
         tweenShader("greyscale", "strength",0, crochet * 0.008,"cubeIn")
          mirror(false,true,"","zoom",0,1,8,crochet,"cubeIn")
        tweenShader("bars", "effect",0, crochet * 0.008, "cubeIn")
    elseif curStep == 1264 then
          mirror(false,true,"","zoom",0,2.5,1,crochet,"cubeout")
        tweenShader("bars", "effect",0.55, crochet * 0.002, "cubeout")
    elseif curStep == 1276 then
           mirror(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
        tweenShader("bars", "effect",0, crochet * 0.001, "cubeIn")
    elseif curStep == 1280 then
         --tweenCamZoom(0.55,crochet,4,"cubeout")
         mirror(false,true,"","zoom",0,1.15,4,crochet,"cubeout")
        tweenShader("bloom", "contrast",3, crochet * 0.002, "cubeout")
    elseif curStep == 1344 then
         tweenShader("bars", "effect",0.2, crochet * 0.004, "cubeout")
         mirror(false,true,"","zoom",0,1.5,4,crochet,"cubeout")
    elseif curStep == 1392 then
        tweenShader("bars", "effect",0, crochet * 0.004)
    elseif curStep == 1520 then
         tweenShader("bars", "effect",0.2, crochet * 0.002, "cubeout")
    elseif curStep == 1528 then
         tweenShader("bloom", "contrast",1.4, crochet * 0.002, "cubeIn")
          mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
    elseif curStep == 1532 then
         tweenShader("bars", "effect",0, crochet * 0.001,"cubeIn")
    end
    if curStep == 1544 or curStep == 1564 then
    mirror(false,true,"","zoom",0,2.5,0.5,crochet,"cubeOut")
        
        local barsValue = (curStep == 1544) and 0.15 or 0.3
        tweenShader("bars", "effect", barsValue, crochet * 0.0005, "cubeOut")

    elseif curStep == 1546 or curStep == 1566 then
        tweenShader("bars", "effect",0, crochet * 0.0005, "cubeIn")
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
    elseif curStep == 1596 or curStep == 1640 then
        tweenShader("bars", "effect",0.55, crochet * 0.0005, "cubeOut")
    elseif curStep == 1598 or curStep == 1642 then
         tweenShader("bars", "effect",0, crochet * 0.0005, "cubeIn")
    elseif curStep == 2016 then
         tweenShader("bloom", "brightness",-0.6, crochet * 0.004,"cubeOut")
         tweenShader("greyscale", "strength",0.5, crochet * 0.004,"cubeOut")
          mirror(false,true,"","zoom",0,2.5,2,crochet,"cubeOut")
    elseif curStep == 2040 then
         tweenShader("bloom", "brightness",-0.4, crochet * 0.002,"cubeIn")
         tweenShader("greyscale", "strength",0, crochet * 0.002,"cubeIn")
          mirror(false,true,"","zoom",0,0.7,2,crochet,"cubeIn")
    elseif curStep == 2048 then
         mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
          tweenShader("bloom", "brightness",-1, crochet * 0.004,"cubeIn")
         tweenShader("bars", "effect",0.55, crochet * 0.004,"cubeIn")
        tweenShader("blur", "focusPower",5, crochet * 0.004,"cubeIn")
    elseif curStep == 2056 then
         mirror(false,true,"","zoom",0,3,2,crochet,"cubeIn")
    end
    if curStep >= 128 and curStep < 1088 or curStep >= 1536 and curStep < 2016  then
        if curStep % 32 == 0 or curStep % 32 == 12 or curStep % 32 == 26 then
            bump(2,2)
             st(true,true,'blur','focusPower','focusPower',
        5,0,2,crochet,"quadOut")
        end
    end
    if curStep >= 1152 and curStep < 1264 then
        if curStep % 16 == 0 or curStep % 16 == 9  then
            bump(2,2)
             st(true,true,'blur','focusPower','focusPower',
        5,0,2,crochet,"quadOut")
        end
    end
    zoom(128)
    zoom(256)
     zoom(640)
    zoom(768)
     zoom(1536)
    zoom(1664)
     zoom(1792)
    zoom(1920)
    if curStep == 440 or curStep == 568 then
         tweenCamOffset(500,0,crochet,2,"cubeIn")
    elseif curStep == 448 or curStep == 576 then
         tweenCamOffset(0,0,crochet,2,"cubeOut")
    elseif curStep == 504 or curStep == 632 then
         tweenCamOffset(-300,0,crochet,2,"cubeOut")
    elseif curStep == 948 then
        tweenCameraZoom(0.7, crochet * 0.0005, "cubeOut")
    elseif curStep == 952 then
        tweenCameraZoom(0.9, crochet * 0.0005, "cubeOut")
    elseif curStep == 960 then
        tweenCameraZoom(0.55, crochet * 0.001, "cubeOut")
    elseif curStep == 1088 then
         tweenCameraZoom(1, crochet * 0.016, "cubeOut")
    elseif curStep == 1152 then
         tweenCameraZoom(0.7, crochet * 0.002, "backOut")
          setCamOffset(-300,100)
    elseif curStep == 1216 then
          setCamOffset(450,100)
           tweenCameraZoom(0.9, crochet * 0.002, "backOut")
    elseif curStep == 1276 then
         tweenCamOffset(0,0,crochet,2,"cubeOut")
        tweenCameraZoom(0.55, crochet * 0.032, "cubeOut")
    elseif curStep == 1520 then
                tweenCameraZoom(1, crochet * 0.0005, "backOut")
          setCamOffset(-300,100)
    end
end
function zoom(s)
    if curStep == s then
        tweenCameraZoom(0.55, crochet * 0.004, "backOut")
        tweenCamOffset(0, 0, crochet, 3, "backOut")

    elseif curStep == s + 28 or curStep == s + 60 or curStep == s + 92 then
        tweenCameraZoom(0.8, crochet * 0.001, "backIn")

    elseif curStep == s + 32 or curStep == s + 64 then
        tweenCameraZoom(0.7, crochet * 0.001, "backOut")

    elseif curStep == s + 44 or curStep == s + 76 or curStep == s + 120 then
        tweenCameraZoom(0.55, crochet * 0.001, "backOut")
    end
end