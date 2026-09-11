local m, ts, c
function createPost()
    m  = mirror
    ts = tweenShader
    c  = coloresActor

      fadeCamera("game","black",stepCrochet*0.000001)
    hudTween(0, crochet, 1, "cubeOut")

    local shaders = {
                {"speedlines", "speedlines", {transparency = 1}},
         {"ImageFloat", "ImageFloat", {strength=0}},
         {"HeatEffect", "HeatEffect", {strength=1.5 , speed = 2}},
        {"greyscale", "GreyscaleEffect", {strength=1}},
        {"tvdist", "tvdist", {opacity = 0,vertMovementOpt=0, bottomStaticOpt=0.25, scalinesOpt=0.5, horzFuzzOpt=1, rgbOffsetOpt=0.3}},
        {"bump", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0,barrel=0, doChroma=true}},
        {"mirror", "BarrelBlurEffect", {zoom=2, angle=-90, x=0, y=0, dist=0, Xdirection=0, Ydirection=0}},
        {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false}},
        {"bloom", "BloomEffect", {contrast=1, brightness=-0.25, effect=1, strength=1.85}},
        {"blur2", "AnotherBlur", {amt=0.5}},
          {"blur", "zoomblur", {focusPower = 0, posX = -2}},
        {"bars", "bars", {effect=0, effect2=0, angle1=0, angle2=0}},
        {"mirror3", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0}},
         {"pez", "EyeFishEffect", {power=0}},
                 {"vignette", "vignette", {strength = 15, size = 0.2}},
        {"ca", "ChromAbEffect", {strength=0.003,strengthY = 0}},
        --{"vidrio", "BreakGlassMania", {u_pointCount=35, zoom=1, strength=0}, "actor:a"}
    }
  
     for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end

      
     setStageColorSwap("brightness",0.1)
          setStageColorSwap("saturation",1)
  
    
end




function startSong()
    setCamZoom(0.55) 
       fadeCamera("game","black",crochet*0.001*16,true)
    m(false, true, "", "angle", 0, 0, 16, crochet, "")
    m(false, true, "", "zoom", 0, 1, 16, crochet, "")
end

function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        ts(shader,value2,valor2, speed*0.001*s,ease)
    end
end

time,bumps = 0,true
local perlinCa = 0
local perlinCaSpeed = 12.0
local perlinCaRange = 0.0

tvdistTime = 0
tvdistActive = false
function update(elapsed)
    time = time + elapsed

   for _, s in pairs({"ImageFloat","HeatEffect","speedlines"}) do
        setCustomShaderFloat(s, "iTime", time)
    end

 
    if tvdistActive then
        tvdistTime = tvdistTime + elapsed
    end

    setCustomShaderFloat("tvdist", "iTime", tvdistTime)
    if perlinCaRange == 0 then
        setShaderProperty('ca', 'strength', 0.002)
        setShaderProperty('ca', 'strengthY', 0.0025)
    else
        perlinCa = perlinCa + (elapsed * math.random() * perlinCaSpeed)
        local strength = (-0.5 + perlin(0, perlinCa, 0)) * perlinCaRange
        setShaderProperty('ca', 'strength', strength)
        setShaderProperty('ca', 'strengthY', strength)
    end
   
end
local hueValues = {0.7, 0.2, 0.45,0}
local hueIndex = 1

function stepHit()
    if curStep >= 2048 and curStep < 2304 then
        local s = curStep % 16 
        if s == 0 or s == 4 or s == 8 or s == 11 or s == 13 then
         bump()
        end
    end
    if (curStep < 257)
        or (curStep >= 768 and curStep < 1009)
        or (curStep >= 1536 and curStep < 1793)
        or (curStep >= 2304 and curStep < 2561) then

            if curStep % 16 == 0 then
                ts('bump', 'zoom', 1, crochet * 0.001, "cubeOut")
            elseif curStep % 16 == 12 then
                ts('bump', 'zoom', 0.8, crochet * 0.001, "cubeIn")
            end

            if curStep >= 2304 and curStep < 2561 then
                if curStep % 32 == 0 then
                    bloomBurst(10, 12, "cubeOut", true)
                end
            end
        end

    if curStep < 128 or curStep >= 1536 and curStep < 1792 then
        if curStep % 32 == 0 then
            setStageColorSwap("hue", hueValues[hueIndex])

            setShaderProperty('greyscale', 'strength', 0)
            ts('greyscale', 'strength', 1, crochet * 0.002, "cubeOut")

            hueIndex = hueIndex + 1
            if hueIndex > #hueValues then
                hueIndex = 1 
            end
        end
    end
    if curStep == 112 then
                    ts('pez', 'power', 0.2, crochet * 0.004, "cubeIn")
            ts('bars', 'effect', 0.55, crochet * 0.004, "cubeIn")
          m(false, true, "", "angle", 0, 180, 4, crochet, "cubeIn")
    elseif curStep == 120 then
    m(false, true, "", "zoom", 0, 3, 2, crochet, "cubeIn")
    elseif curStep == 128 then
                 ts('pez', 'power', 0, crochet * 0.004, "cubeOut")
        ts('bars', 'effect', 0, crochet * 0.002, "cubeOut")
         setStageColorSwap("hue", 0)
              m(true, true, "angle", "angle", -45, 0, 4, crochet, "cubeOut")
          m(true, true, "zoom", "zoom", 0.5, 1, 4, crochet, "cubeOut")
            setShaderProperty('greyscale', 'strength', 0)
            ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
    elseif curStep == 240 then
            ts('pez', 'power', 0.1, crochet * 0.002, "cubeOut")
            ts('bars', 'effect', 0.2, crochet * 0.002, "cubeOut")
          m(false, true, "", "zoom", 0, 1.5, 2, crochet, "cubeOut")
                ts('mirror3', 'dist', -0.05, crochet * 0.002, "cubeOut")
    elseif curStep == 248 or curStep == 536 then
                   setShaderProperty("mirror3","angle",0)
           ts('mirror3', 'dist', -0.2, crochet * 0.002, "expoIn")
         ts('mirror3', 'angle', 15, crochet * 0.002, "expoIn")
         ts('bars', 'effect', 0.55, crochet * 0.002, "expoIn")
          m(false, true, "", "zoom", 0, 0.5, 2, crochet, "expoIn")
          if curStep == 248 then
          m(false, true, "", "y", 0, 0.5, 2, crochet, "expoIn")
          end
    elseif curStep == 256 or curStep == 544 then
        bloomBurst(10, 12, "cubeOut", true)
        ts('pez', 'power', 0, crochet * 0.002, "cubeOut")
         ts('greyscale', 'strength', 0, crochet * 0.002, "cubeOut")
              ts('mirror3', 'dist', -0.05, crochet * 0.004, "cubeOut")
         ts('mirror3', 'angle', 0, crochet * 0.002, "cubeOut")
         ts('bars', 'effect', 0, crochet * 0.002, "cubeOut")
          m(false, true, "", "zoom", 0, 1, 4, crochet, "cubeOut")
         hudTween(1, crochet, 4, "cubeOut")
          if curStep == 256 then
          
          m(true, true, "y", "y", -0.5, 0, 2, crochet, "cubeOut")
          end
    end
    if curStep == 384 or curStep == 736 then
           ts('blur', 'focusPower', 5, crochet * 0.004, "expoIn")
           setShaderProperty("mirror3","angle",0)
            setShaderProperty("mirror3","x",0)
            ts('mirror3', 'angle', 180, crochet * 0.004, "expoIn")
             ts('mirror3', 'x', 2, crochet * 0.006, "expoInOut")
             if curStep == 384 then
         ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
             end
          ts('mirror3', 'dist', -0.1, crochet * 0.003, "cubeOut")
         ts('pez', 'power', 0.15, crochet * 0.004, "expoOut")
            ts('bars', 'effect', 0.2, crochet * 0.004, "expoOut")
          m(false, true, "", "zoom", 0, 1.5, 2, crochet, "expoOut")
         setStageColorSwap("hue",0)
          tweenStageColorSwap("hue",1,crochet*0.006,"cubeInOut")
    elseif curStep == 400 or curStep == 752 then
         ts('blur', 'focusPower', 0, crochet * 0.002, "cubeOut")
        ts('mirror3', 'angle', 360, crochet * 0.004, "expoOut")
    elseif curStep == 412 or curStep == 764 then
        local xd = (curStep == 412) and -0.05 or 0
          ts('mirror3', 'dist', xd, crochet * 0.001, "cubeIn")
         ts('pez', 'power', 0, crochet * 0.001, "cubeIn")
            ts('bars', 'effect', 0, crochet * 0.001, "cubeIn")
          m(false, true, "", "zoom", 0, 1, 1, crochet, "cubeIn")
    elseif curStep == 416 or curStep == 768 then
         hudTween(0, crochet, 4, "cubeOut")
        local xd = (curStep == 416) and 0 or 0.8
                 ts('greyscale', 'strength', xd, crochet * 0.002, "cubeOut")
          bloomBurst(10, 12, "cubeOut", true)
    elseif curStep == 448 then
        perlinCaRange = 0.055
          triggerEvent('screen shake', (stepCrochet * 0.031) .. ',0.01')
          m(false, true, "", "zoom", 0, 1.25, 1, crochet, "cubeOut")
    elseif curStep == 460 then
         m(false, true, "", "zoom", 0, 0.8, 1, crochet, "cubeIn")
    elseif curStep == 464 then
         m(false, true, "", "zoom", 0, 3.25, 2, crochet, "cubeOut")
    elseif curStep == 472 then
         m(false, true, "", "zoom", 0, 0.8, 2, crochet, "cubeIn")
     elseif curStep == 480 then
        screenShakeIn(0.035,8,"game","cubeIn")
         m(false, true, "", "zoom", 0,1, 2, crochet, "cubeOut")
     elseif curStep == 496 then
          ts('mirror3', 'dist', -0.2, crochet * 0.004, "cubeIn")
         ts('pez', 'power', 0.1, crochet * 0.002, "cubeOut")
            ts('bars', 'effect', 0.2, crochet * 0.002, "cubeOut")
          m(false, true, "", "zoom", 0, 2, 2, crochet, "cubeOut")
     elseif curStep == 512 then
         perlinCaRange = 0 hudTween(0, crochet, 2, "cubeOut")
           ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
          ts('mirror3', 'dist', -0.05, crochet * 0.002, "cubeOut")
         ts('pez', 'power', 0, crochet * 0.002, "cubeOut")
            ts('bars', 'effect', 0, crochet * 0.002, "cubeOut")
          m(false, true, "", "zoom", 0, 1, 2, crochet, "cubeOut")
     elseif curStep == 528 then
        m(false, true, "", "zoom", 0, 1.25, 2, crochet, "cubeOut")
     elseif curStep == 560 then
        m(true, true, "x", "x", -2, 0, 5, crochet, "cubeInOut")
         ts('blur', 'focusPower', 2, crochet * 0.004, "cubeIn")
     elseif curStep == 576 then
         ts('blur', 'focusPower', 0, crochet * 0.001, "cubeOut")
     elseif curStep == 640 or curStep == 1344 or curStep == 1952 or curStep == 2176 then
         perlinCaRange = 0
           bloomBurst(10, 12, "cubeOut", true)
     elseif curStep == 1008 then
         m(false, true, "", "zoom", 0, 1.25, 2, crochet, "cubeOut")
     elseif curStep == 1016 then
        m(false, true, "", "zoom", 0,0.5, 2, crochet, "cubeIn")
        ts('mirror3', 'y', 1, crochet * 0.002, "cubeIn")
          ts('mirror3', 'dist', -0.2, crochet * 0.002, "cubeIn")
     elseif curStep == 1024 or curStep == 1184 then
         hudTween(1, crochet, 4, "cubeOut")
          ts('mirror3', 'dist', -0.05, crochet * 0.004, "cubeOut")
          ts('greyscale', 'strength', 0, crochet * 0.002, "cubeOut")
         bloomBurst(10, 12, "cubeOut", true)
           m(false, true, "", "zoom", 0,1, 2, crochet, "cubeOut")
        ts('mirror3', 'y', 2, crochet * 0.002, "cubeOut")
     elseif curStep == 1152 then
         ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
        m(false, true, "", "zoom", 0, 1.25, 2, crochet, "cubeOut")
     elseif curStep == 1176 then
        m(false, true, "", "zoom", 0, 1, 2, crochet, "cubeIn")
     elseif curStep == 1280 then
         ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
     elseif curStep == 1304 then
         ts('pez', 'power', 0.2, crochet * 0.002, "cubeIn")
            ts('bars', 'effect', 0.55, crochet * 0.002, "cubeIn")
          m(false, true, "", "angle", 0, 180, 2, crochet, "cubeIn")
    m(false, true, "", "zoom", 0, 3, 2, crochet, "cubeIn")
    elseif curStep == 1312 then
        perlinCaRange = 0.055
          st(true, true, 'mirror3', 'dist', 'dist', -0.2, -0.05, 2, crochet, "cubeOut")
          triggerEvent('screen shake', (stepCrochet * 0.031) .. ',0.01')
          bloomBurst(10, 12, "cubeOut", true)
                 ts('pez', 'power', 0, crochet * 0.002, "cubeOut")
        ts('bars', 'effect', 0, crochet * 0.002, "cubeOut")
              m(true, true, "angle", "angle", -45, 0, 2, crochet, "cubeOut")
          m(true, true, "zoom", "zoom", 0.5, 1, 2, crochet, "cubeOut")
            ts('greyscale', 'strength', 0, crochet * 0.002, "cubeOut")
    elseif curStep == 1328 then
         m(false, true, "", "zoom", 0, 3, 1, crochet, "cubeOut")
       elseif curStep == 1336 then
         m(false, true, "", "zoom", 0, 1.5, 1, crochet, "cubeOut")
       elseif curStep == 1342 then
         m(false, true, "", "zoom", 0, 0.8, 0.5, crochet, "cubeIn")
       elseif curStep == 1408 then
          ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
          bloomBurst(10, 12, "cubeOut", true)
       elseif curStep == 1440 then
          ts('greyscale', 'strength', 0, crochet * 0.002, "cubeOut")
               elseif curStep == 1504 then
          ts('greyscale', 'strength', 0.8, crochet * 0.002, "cubeOut")
               elseif curStep == 1528 then
                     ts('mirror3', 'dist', -0.2, crochet * 0.002, "cubeIn")
                  m(false, true, "", "angle", 0, 180, 2, crochet, "cubeIn")
            m(false, true, "", "zoom", 0, 3, 2, crochet, "cubeIn")
               elseif curStep == 1536 then
               
                 hudTween(0, crochet, 4, "cubeOut")
                ts('mirror3', 'dist', 0, crochet * 0.004, "cubeOut")
                  bloomBurst(10, 12, "cubeOut", true)
              m(true, true, "angle", "angle", -45, 0, 2, crochet, "cubeOut")
          m(true, true, "zoom", "zoom", 0.5, 1, 2, crochet, "cubeOut")
            ts('greyscale', 'strength', 1, crochet * 0.002, "cubeOut")
               end
            if curStep == 1584-64-64 then
                 tvdistActive = true
                  setShaderProperty("tvdist","vertMovementOpt",1)
               elseif curStep == 1760 then
              
                  ts('tvdist', 'opacity', 0.5, crochet * 0.001, "cubeOut")
                 m(false, true, "", "zoom", 0, 1.25, 4, crochet, "")
               elseif curStep == 1776 then
                
                 ts('bloom', 'strength', 10, crochet * 0.004, "cubeIn")
                  ts('bloom', 'brightness', 1, crochet * 0.004, "cubeIn")
        m(false, true, "", "zoom", 0, 1.5, 4, crochet, "cubeIn") 
               elseif curStep == 1792 then
              ts('tvdist', 'opacity', 1, crochet * 0.001, "cubeOut")
                   ts('greyscale', 'strength', 0, crochet * 0.002, "cubeOut")
                setStageColorSwap("hue",0.3)
                ts('mirror3', 'dist', -0.05, crochet * 0.004, "cubeOut")
                ts('bloom', 'brightness', 0, crochet * 0.002, "cubeOut")
        m(false, true, "", "zoom", 0, 0.8, 2, crochet, "cubeOut") 
            bloomBurst(10, 12, "cubeOut", true)
               elseif curStep == 2048 then
                bloomBurst(10, 12, "cubeOut", true)
             setStageColorSwap("hue",1.1)
               elseif curStep == 2072 or curStep == 2296 then
                 m(false, true, "", "zoom", 0, 2, 0.5, crochet, "cubeOut") 
                               elseif curStep == 2076 or curStep == 2300 then
                 m(false, true, "", "zoom", 0, 1,1, crochet, "cubeIn") 
                               elseif curStep == 2080 then
                                setShaderProperty("speedlines","transparency",0)
                                 bloomBurst(10, 12, "cubeOut", true)
                               elseif curStep == 2304 then
                                setStageColorSwap("hue",0.3)
                                bloomBurst(10, 12, "cubeOut", true)
                                 ts('greyscale', 'strength', 0.9, crochet * 0.002, "cubeOut")
                                 setShaderProperty("speedlines","transparency",1)
    end
    local sCycle = {20, 22}
    local sIndex = 1
    local muteCount = 0
    local block30Cycle = -1
    if bumps and curStep >= 256 then
        local s = curStep % 32
        local cycle = math.floor((curStep - 256) / 32)

        if cycle >= 1 and s == sCycle[sIndex] then
            bump()
            sIndex = sIndex + 1

            if sIndex > #sCycle then
                sIndex = 1
                muteCount = 2
                block30Cycle = cycle
            end

        elseif muteCount > 0 and cycle >= 1 then
            muteCount = muteCount - 1

        elseif s == 0
            or s == 28
            or (s == 30 and cycle ~= block30Cycle)
            or (s == 12 and cycle >= 1) then

            bump()
        end
    end


    if curStep == 384 or curStep == 768 or curStep == 1152 or curStep == 1264 or curStep == 1504 or curStep == 2048 then
        bumps = false
    elseif curStep == 415 or curStep == 1023 or curStep == 1183 or curStep == 1311 or curStep == 1792 then
        bumps = true
    end
    if curStep == 192 or curStep == 220 or curStep == 224 or curStep == 236 or curStep == 252 or curStep ==  254 then
       bump()
    end 
  


    if curStep == 160 or curStep == 288 or curStep == 352 or curStep == 416 or curStep == 480 or curStep == 624 or curStep == 800 or curStep == 1056 or curStep == 1120
    or curStep == 1280 or curStep == 1328 or curStep == 1424 or curStep == 1488 then
         tweenCameraZoom(0.7,crochet*0.002,"cubeOut")
    elseif curStep == 192 or curStep == 320 or curStep == 384 or curStep == 448 or curStep == 512 or curStep == 672 or curStep == 736 or curStep == 896 or curStep == 1088 or curStep == 1440 or curStep == 1504 then
         tweenCameraZoom(0.55,crochet*0.002,"cubeOut")
    elseif curStep == 682 or curStep == 952 or curStep == 1176 then
         tweenCameraZoom(0.7,crochet*0.002,"cubeIn")
     elseif curStep == 700 or curStep == 924 or curStep == 1148 or curStep == 1212 or curStep == 1308 or curStep == 1340 then
         tweenCameraZoom(0.55,crochet*0.001,"cubeIn")
    end



end
function bump()
     st(true,true,'ImageFloat','strength','strength',1,0,1,crochet,"quadOut")
        st(true,true,'mirror2','zoom','zoom',1.1,1,1,crochet,"quadOut")
        st(true,true,'bump','x','x',0.015,0,1,crochet,"quadOut")
         st(true,true,'bump','y','y',-0.025,0,1,crochet,"quadOut")
end
function bloomBurst(s, t, ease, useSt)
    if useSt == nil or useSt == true then
        st(true, true, 'blur2', 'amt', 'amt', 2, 0.5, t, stepCrochet, ease)
    end
    setShaderProperty('bloom', 'strength', s)
    ts('bloom', 'strength', 1.85, stepCrochet * 0.001 * t, ease)
end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then setShaderProperty('mirror',value,valor) end
    if tween then ts('mirror',value2,valor2, speed*0.001*s,ease) end
end
