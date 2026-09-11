
function createPost()
               setStageColorSwap('hue', 0)
end
time = 0
local perlinCa = 0
local perlinCaSpeed = 12.0
local perlinCaRange = 0.0
function update(elapsed)
    
    time = time + elapsed
      for _, shader in ipairs({"Sunrays","particles"}) do
        setCustomShaderFloat(shader, "iTime", time)
    end
     if perlinCaRange == 0 then
        setShaderProperty('ca2', 'strength', 0.002)
    else
        perlinCa = perlinCa + (elapsed * math.random() * perlinCaSpeed)
        local strength = (-0.5 + perlin(0, perlinCa, 0)) * perlinCaRange
        setShaderProperty('ca2', 'strength', strength)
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
        hudTween(0, crochet, 1, "cubeOut")
    local shaders = { 
        {"particles", "ManiaParticules", {strength = 0.5,starDensity = 2,brightnessStars = 1.5,saturation = 0.8,brightnessBitmap = 1.2,form = 1,mode = 2,starSpeed = 3,starSize = 1}},
    {"Sunrays", "Sunrays", {strength = 2}},
    {"ca2", "ChromAbEffect", {strength = 0}},
    {"blur", "AnotherBlur", {amt = 1}},
    {"greyscale", "GreyScaleEffect", {strength = 1}},
    {"mirror", "BarrelBlurEffect", {zoom = 2, angle = 110, x = 0, y = 0, dist = 0}},
    {"ca", "goodchrom", {amount = 0.7}},
    {"zoomblur", "zoomblur", {focusPower = 0, posY = -5}},
    {"bloom", "BloomEffect", {contrast = 0, brightness = 0}},
    {"scanline", "ScanlineEffect", {strength = 0.06, pixelsBetweenEachLine = 5}},
    {"vignette", "vignette", {strength = 15, size = 0.15}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end

          fadeCamera("game","#000000",crochet*0.004,true,true)
    setCamZoom(1)
  --  tweenCameraZoom(1,crochet*0.000011)
    set("undefinedSprite0.y", get("undefinedSprite0.y") - 1650)
    tween("undefinedSprite0", {y = get("undefinedSprite0.y") + 1650}, crochet*0.032)
 
    tweenCamZoom(0.33, 32, crochet, "cubeInOut")
    setCamOffset(0,-800)
     tweenCamOffset(0,0,crochet,32,"cubeIn")
    tweenShader('ca','amount',0,crochet*0.032) 
    tweenShader('blur','amt',0,crochet*0.032) 
    tweenShader('bloom','contrast',1,crochet*0.032) 
    mirror(false,true,"","zoom",0,1,26,crochet,"cubeOut")
    mirror(false,true,"","angle",0,0,26,crochet,"cubeOut")
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function stepHit()
    if curStep == 1024 or curStep == 2176 then
        setCamOffset(-190,40)
    elseif curStep == 1056 or curStep == 2208 then
        setCamOffset(190,140)
    elseif curStep == 1084 or curStep == 2236 then
        tweenCamOffset(0,40,crochet,2,"cubeInOut")
    elseif curStep == 1132 or curStep == 2288 then
        tweenCamOffset(190,40,crochet,2,"cubeInOut")
    end
    if curStep == 128 then
           hudTween(1, crochet, 3, "cubeOut")
          bloom(4,1,crochet,2,"cubeOut")
          setShaderProperty("greyscale","strength",0)
          setShaderProperty("ca2","strength",0.002)
          setShaderProperty("ca","amount",1)
          tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
    elseif curStep == 256 or curStep == 448 or curStep == 512 
    or curStep == 576 or curStep == 704 or curStep == 832 or curStep == 896
    or curStep == 960 or curStep == 1216 or curStep == 1344 or curStep == 1600
    or curStep == 1792 or curStep == 2240 or curStep == 2368 
      or curStep == 2752 or curStep == 2624 or curStep == 2944 then
         bloom(2,1,crochet,2,"")
    elseif curStep == 368 then
         tweenShader('ca','amount',1,crochet*0.004,"cubeIn") 
    elseif curStep == 384 then
          bloom(4,1,crochet,2,"cubeOut")  tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
    elseif curStep == 632 or curStep == 1400 then
        tweenShader('ca','amount',1,crochet*0.002,"cubeIn") 
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
    elseif curStep == 638 or curStep == 766 or curStep == 1150 or curStep == 1278
    or curStep == 1406 or curStep == 1534 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
    elseif curStep == 640 or curStep == 1664 then
         tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
        setShaderProperty("greyscale","strength",1)
        set("defaultCamZoom", 0.55) 
         hudTween(0.5, crochet, 2, "cubeOut")
    elseif curStep == 736 or curStep == 1888 then
         tweenShader('ca','amount',1,crochet*0.008,"cubeIn") 
    elseif curStep == 760 then
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,15,1,crochet,"cubeOut")
    elseif curStep == 768 then
         hudTween(0, crochet, 2, "cubeOut")
        set("defaultCamZoom", 0.44) 
        mirror(true,true,"angle","angle",-15,0,2,crochet,"cubeOut")
         tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
        setShaderProperty("greyscale","strength",0)
    elseif curStep == 1024 then
         hudTween(0.5, crochet, 2, "cubeOut")
        set("defaultCamZoom", 0.55) 
         setShaderProperty("greyscale","strength",1)
         tweenShader('greyscale','strength',0,crochet*0.028) 
         bloom(2,1,crochet,2,"cubeOut")  setShaderProperty("ca","amount",1)
          tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
    elseif curStep == 1136 then
         tweenShader('ca','amount',1,crochet*0.004,"cubeIn") 
         tweenShader('greyscale','strength',1,crochet*0.001,"cubeOut") 
    elseif curStep == 1144 then
          mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
    elseif curStep == 1148 then
          mirror(false,true,"","angle",0,-180,1,crochet,"cubeIn")
    elseif curStep == 1152 then
         hudTween(0, crochet, 2, "cubeOut")
        mirror(true,true,"angle","angle",180,0,1,crochet,"cubeOut")
        tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
        setShaderProperty("greyscale","strength",0)
    elseif curStep == 1264 or curStep == 1520 or curStep == 2416 then
        perlinCaRange = 0.025
        set("defaultCamZoom", 0.55) 
        triggerEvent('screen shake', (stepCrochet * 0.012) .. ',0.007')
    elseif curStep == 1276 or curStep == 1532 then
        perlinCaRange = 0
         mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
          mirror(false,true,"","angle",0,15,1,crochet,"cubeOut")
    elseif curStep == 1280 or curStep == 1536 then
        set("defaultCamZoom", 0.44) 
        bloom(4,1,crochet,2,"cubeOut")
                       setStageColorSwap('hue', 0.8)
         mirror(true,true,"angle","angle",-15,0,1,crochet,"cubeOut")
    elseif curStep == 1408 then
         tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
    elseif curStep == 1656 then
        tweenShader('ca','amount',1,crochet*0.002,"cubeIn") 

    elseif curStep == 1904 then
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
         tweenShader('blur','amt',5,crochet*0.002,"cubeOut") 
    elseif curStep == 1912 then
          tweenShader('blur','amt',0,crochet*0.002,"cubeIn") 
          mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
            mirror(false,true,"","angle",0,180,2,crochet,"cubeIn")
    elseif curStep == 1920 then
         perlinCaRange = 0.025  hudTween(1, crochet, 2, "cubeOut")
        triggerEvent('screen shake', (crochet * 0.064) .. ',0.007')
        set("defaultCamZoom", 0.44) 
         setStageColorSwap('hue', 0.05)
         tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
         mirror(true,true,"angle","angle",-180,0,1,crochet,"cubeOut")
    elseif curStep == 2176 then
               perlinCaRange = 0  hudTween(0.5, crochet, 2, "cubeOut")
        bloom(4,1,crochet,2,"cubeOut")
        setShaderProperty("greyscale","strength",1)
        tweenShader('greyscale','strength',0,crochet*0.028) 
        set("defaultCamZoom", 0.44) 
    elseif curStep == 2288 then
          tweenShader('greyscale','strength',1,crochet*0.0001) 
    elseif curStep == 2298 then
          mirror(false,true,"","zoom",0,2,3,stepCrochet,"cubeOut")
            mirror(false,true,"","angle",0,-180,1.5,crochet,"cubeIn")
              tweenShader('ca','amount',1,crochet*0.0015,"cubeIn") 
    elseif curStep == 2301 then
          mirror(false,true,"","zoom",0,1,3,stepCrochet,"cubeIn")
    elseif curStep == 2304 then
         hudTween(0, crochet, 2, "cubeOut")
         triggerEvent('screen shake', (stepCrochet * 0.256) .. ',0.007')
         mirror(true,true,"angle","angle",180,0,2,crochet,"cubeOut")
               perlinCaRange = 0.025
               bloom(4,1,crochet,2,"cubeOut")
        setShaderProperty("greyscale","strength",0)
        tweenShader('ca','amount',0,crochet*0.001,"cubeOut") 
    elseif curStep == 2416 then
        set("defaultCamZoom", 0.5) 
    elseif curStep == 2428 or curStep == 2684 then
        perlinCaRange = 0
         mirror(false,true,"","zoom",0,1.5,4,stepCrochet,"cubeOut")
          mirror(false,true,"","angle",0,15,1,crochet,"cubeOut")
           tweenShader('ca','amount',1,crochet*0.001,"cubeIn") 
    elseif curStep == 2432 or curStep == 2688 then
         set("defaultCamZoom", 0.44) 
            local shakeTime = 0.256
            if curStep == 2688 then
                shakeTime = 0.128
            end

            triggerEvent('screen shake', (stepCrochet * shakeTime) .. ',0.007')
          tweenShader('ca','amount',0,crochet*0.002,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
        if curStep == 2432 then
        setStageColorSwap('hue', 0.18)
        end
        erlinCaRange = 0.025
       mirror(true,true,"zoom","zoom",0.83,1,0.5,crochet,"")
         mirror(true,true,"angle","angle",-15,0,1,crochet,"cubeOut")
    elseif curStep == 2496 then
        bloom(2,1,crochet,2,"")
        tweenStageColorSwap('hue', 0.05,crochet*0.016,"cubeIn")
     elseif curStep == 2552 or curStep == 2808 then
         mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
           tweenShader('zoomblur','focusPower',1,crochet*0.001,"cubeOut") 
           tweenShader('ca','amount',1,crochet*0.002,"cubeIn") 
     elseif curStep == 2558 or curStep == 2814 then
         tweenShader('zoomblur','focusPower',0,crochet*0.0005,"cubeIn") 
          mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
     elseif curStep == 2560 then
         triggerEvent('screen shake', (stepCrochet * 0.256) .. ',0.007')
         tweenShader('ca','amount',0,crochet*0.002,"cubeOut") 
        bloom(4,1,crochet,2,"cubeOut")
        perlinCaRange = 0.025
     elseif curStep == 2816 then
         setShaderProperty("greyscale","strength",1)
         tweenShader('ca','amount',0,crochet*0.002,"cubeOut") 
        bloom(3,1,crochet,2,"cubeOut")
        perlinCaRange = 0
    end
    if curStep == 512 or curStep == 1280 or curStep == 1536 then
        
         setShaderProperty("ca","amount",1)
          tweenShader('ca','amount',0,crochet*0.004,"cubeOut") 
    elseif curStep == 1344 or curStep == 1600 then
        tweenStageColorSwap('hue', 1,crochet*0.016,"cubeIn")
    elseif curStep == 1792 then
        tweenShader('greyscale','strength',0,crochet*0.032,"cubeIn") 
    elseif curStep == 3072 then
        bloom(4,1,crochet,2,"")
    elseif curStep == 3080 then
        bloom(1,0,crochet,4,"")
         tweenShader('blur','amt',5,crochet*0.004,"") 
    end
    if curStep >= 1162 and curStep < 1276
    or curStep >= 1408 and curStep < 1532
    or curStep >= 2304 and curStep < 2428
     or curStep >= 2560 and curStep < 2684 then
        local m = curStep % 64
        local isEven = (curStep % 2 == 0)
        local addBlur = (curStep >= 2304)
        if isEven and (
            m == 0 or m == 10 or m == 16 or m == 22 or m == 26
            or m == 34 or m == 44 or m == 48 or m == 54 or m == 60
            or m == 30 or m == 32
        ) then
            if addBlur then
                setShaderProperty("zoomblur","focusPower",2.5)
                tweenShader("zoomblur","focusPower",0,crochet*0.001,"cubeOut")
            end
            mirror(false,true,"","zoom",0,0.83,1,stepCrochet,"cubeIn")
        elseif m == 1 or m == 11 or m == 17 or m == 23 or m == 27
        or m == 35 or m == 45 or m == 49 or m == 55 or m == 61 then
            mirror(false,true,"","zoom",0,1,0.5,crochet,"")
        elseif m == 31 or m == 33 then
            mirror(false,true,"","zoom",0,1,1,stepCrochet,"")
        end
    end
    if curStep >= 1280 and curStep < 1376
    or curStep >= 1536 and curStep < 1632
    or curStep >= 2432 and curStep < 2528 
    or curStep >= 2688 and curStep < 2784 then

        local m = curStep % 32
        local addBlur = (curStep >= 2432)

        if m == 10 or m == 16 or m == 26 or m == 30 then

            if addBlur then
                setShaderProperty("zoomblur","focusPower",2)
                tweenShader("zoomblur","focusPower",0,crochet*0.002,"cubeOut")
            end

            mirror(false,true,"","zoom",0,0.83,1,stepCrochet,"cubeIn")

        elseif m == 11 or m == 17 or m == 27 or m == 31 then
            mirror(false,true,"","zoom",0,1,0.5,crochet,"")
        end
    end

    if curStep == 1216 then
        mirror(false,true,"","zoom",0,0.83,0.5,crochet,"cubeIn")
    elseif curStep == 1218 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"")
    end

    if curStep >= 1376 and curStep < 1392
    or curStep >= 1632 and curStep < 1648
    or curStep >= 2528 and curStep < 2544
    or curStep >= 2784 and curStep < 2800 then

        if curStep % 8 == 0 then

            if curStep >= 2432 then
                setShaderProperty("zoomblur","focusPower",2)
                tweenShader("zoomblur","focusPower",0,crochet*0.002,"cubeOut")
            end

            mirror(true,true,"zoom","zoom",0.87,1,0.5,crochet,"")
        end

    elseif curStep >= 1392 and curStep < 1400
    or curStep >= 1648 and curStep < 1664
    or curStep >= 2544 and curStep < 2552
    or curStep >= 2800 and curStep < 2808 then

        if curStep % 4 == 0 then

            if curStep >= 2432 then
                setShaderProperty("zoomblur","focusPower",2)
                tweenShader("zoomblur","focusPower",0,crochet*0.002,"cubeOut")
            end

            mirror(true,true,"zoom","zoom",0.87,1,0.5,crochet,"")
        end
    end

   if curStep >= 128 and curStep < 1136
    or curStep >= 1664 and curStep < 1904
    or curStep >= 1912 and curStep < 2288 
    or curStep >= 2816 and curStep < 3072  then

        local modStep = nil

        if curStep >= 1024 and curStep < 1136 then
            if curStep < 1088 then
                modStep = 8
            elseif curStep < 1120 then
                modStep = 4
            else
                modStep = 2
            end

        elseif curStep >= 2176 and curStep < 2240 then
            modStep = 8

        elseif curStep >= 2240 and curStep < 2272 then
            modStep = 4

        elseif curStep >= 2272 and curStep < 2288 then
            modStep = 2

        else
            if curStep % 32 == 0 or curStep % 32 == 20 then
                modStep = 0
            end
        end

        if modStep then
            local doBump

            if modStep == 0 then
                doBump = true
            else
                doBump = (curStep % modStep == 0)
            end

            if doBump then
                if curStep >= 1912 then
                     if curStep < 2816 then
                    setShaderProperty("ca","amount",1)
                    tweenShader("ca","amount",0,crochet*0.002,"cubeOut")
                     end
                    setShaderProperty("zoomblur","focusPower",2)
                    tweenShader("zoomblur","focusPower",0,crochet*0.002,"cubeOut")
                end

                mirror(true,true,"zoom","zoom",0.87,1,0.5,crochet,"")
            end
        end
    end
    camaras(1152)

    camaras(1408)

     camaras(2304)

       camaras(2560)
end
function camaras(s)
    if curStep == s or curStep == s+208 then
        setCamOffset(-190, 40)
   -- elseif curStep == s + 32 then
 --       setCamOffset(250, 100)
    elseif curStep == s + 60 or curStep == s+ 188 then
        tweenCamOffset(190, 40, crochet, 2, "cubeInOut")
   -- elseif curStep == s + 108 or curStep == s + 188 or curStep == s + 316 then
  --      tweenCamOffset(250, 100, crochet, 2, "cubeInOut")
  --  elseif curStep == s + 232 then
  --      tweenCamOffset(0, 100, crochet, 2, "cubeIn")
    elseif curStep == s + 120 or curStep == s+240 then
        tweenCamOffset(0, 0, crochet, 4, "cubeIn")
    end
end
