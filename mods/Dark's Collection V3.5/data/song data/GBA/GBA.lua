local characters = {"dad","boyfriend"}
local yPositions = {30, 100}  --1050,1000,1040 -- 150 , 400, 440
local xPositions = {17, 22.5} --5,13,10  -- 16,0 -- 2, 0,16
local originalPositions = {}
function posiciones(context, spacing, targetCharacter)
    spacing = spacing or 50

    for i, character in ipairs(characters) do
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
function hud(s,step,c,ease)
    tween("healthBar",{alpha = s},step*0.001*c,ease)
    tween("healthBarBG",{alpha = s},step*0.001*c,ease)
    tween("iconP1",{alpha = s},step*0.001*c,ease)
    tween("iconP2",{alpha = s},step*0.001*c,ease)
    tween("scoreTxt",{alpha = s},step*0.001*c,ease)
    tween("timeBar",{alpha = s},step*0.001*c,ease)
    tween("ratingText",{alpha = s},step*0.001*c,ease)
end
local textos = {
    {'zzz','BIEN RAPIDIN LA RECREATION VIZUALIZER :V', 50, 450, 40,"hud"},
    {'lol','BUEN ESPECIAL Y BUEN SPEEDRUN?', 610, 450, 40,"hud"},
    {'perro','TROLOX ES LEAKER GENTE PRONTO MAS LEAKS', 700, 450, 40,"hud"},
    {'2026','2026 - ???',-250,250,400,"game"}
}
function createPost()
    setCamOtherBehindHUD()
    hud(0, crochet, 1, 'cubeOut')
          for i, character in ipairs(characters) do
        originalPositions[character] = {x = get(character .. ".x"), y = get(character .. ".y")}
    end
    local shaders = {
        {"greyscale", "GreyscaleEffect", {strength = 1},"game"},   
        {"mirror3", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0},"both"},
        {"mirror", "BarrelBlurEffect", {zoom=1, angle=90, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false},"game"},
        {"bars", "bars", {effect = 0},"game"},
         {"sobel", "SobelEffect", {strength = 0,intensity = 0},"game"},
        {"Glitchy", "glitchyPeak", {strength = 0.2,angle = 5},"game"},
        {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0},"both"},
        {"blur", "AnotherBlur", {amt = 5},"game"},
        {"bump", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0},"game"},
        {"pixel", "MosaicEffect", {strength = 0},"game"},
        {"scanline", "ScanlineEffect", {strength = 0.1, pixelsBetweenEachLine = 5},"game"},
        {"bars2", "bars", {effect = 0.55,color = 0},"game"},
        {"jitter", "JitterGlitchDS", {gAmnt=0.1, scale=5, chaos=5, speed=2,opacity = 1},"game"},
        {"pez", "EyeFishEffect", {power = -0.5 },"both"},
        {"ca", "ChromAbEffect", {strength=0.1,strengthY = 0.1},"both"},
        {"vignette", "vignette", {size = 0.5,strength = 8},"other"},
        {"bloom", "BloomEffect", {contrast = 1 , brightness = 0,effect=3 ,strength = 0.25},"both"}
        
    }

   for _, s in ipairs(shaders) do
        local name, effect, props, cam = s[1], s[2], s[3], s[4]

        initShader(name, effect)

        if cam == "game" or cam == "both" then
            setCameraShader("game", name)
        end
        if cam == "other" or cam == "both" then
            setCameraShader("other", name)
        end

        for k, v in pairs(props) do
            setShaderProperty(name, k, v)
        end
    end


     for _, text in ipairs(textos) do
        makeText(text[1], text[2], text[3], text[4], text[5])
        setCamera(text[1], text[6])
        setActorScroll(0, 0,text[1])
        setActorFont(text[1], "Contb___.ttf")
        if text[1] == "2026" then
        setActorTextColor(text[1], "black")
        end
        set(text[1]..".alpha",0)
    end

    destroySprite("undefinedSprite4")
     setCameraShader("hud", "pixel")
     
    makeSprite("logo", "Songs IMGS/GBA/logo", 0, 600, 0.5)
    setObjectCamera("logo", "other")
    set("noteTimer.visible", false)
    createCheckerBG(40,4,0)
    setChecker("speed",conductor.crochet * 4)

      makeSprite('blackBG', '', 0, 0, 1)
        makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), "#000000")
        actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
        setActorAlpha(0, 'blackBG')
        setActorLayer('blackBG', getActorLayer('dad'))

         set("camHUD.alpha", 0)

end

local time = 0
local ovalSpeed = 3
local radiusX = 0.045
local radiusY = 0.045
local caRadiusX = 0
local caRadiusY = 0
centrado = true

local speed = 800 

function update(elapsed)
    time = time + elapsed

    setShaderProperty("Glitchy","iTime",time)
    setShaderProperty("jitter","iTime",time)

   --  setShaderProperty("ajedrez","iTime",time)
    x = lerp(x, 0, elapsed * 8)
    y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle, 0, elapsed * 8)
    logoangle = lerp(logoangle, 0, elapsed * 8)
    set("logo.angle",logoangle)
    local t = time * ovalSpeed

    local ovalX = math.cos(t) * radiusX
    local ovalY = math.sin(t) * radiusY


    setShaderProperty("ca", "strength", math.cos(t) * caRadiusX)
    setShaderProperty("ca", "strengthY", math.sin(t) * caRadiusY)
    if caRadiusX == 0 and caRadiusY == 0 then
        setShaderProperty("ca", "strength", 0.005)
        setShaderProperty("ca", "strengthY", 0.003)
    end

     for _, text in ipairs(textos) do
        local id = text[1]
        if id ~= "2026" then
            set(id .. ".x", get(id .. ".x") - speed * elapsed)

            if get(id .. ".x") + get(id .. ".width") < 0 then
                local maxRight = -99999

                for _, t in ipairs(textos) do
                    local otherId = t[1]
                    if otherId ~= "2026" then
                        local right = get(otherId .. ".x") + get(otherId .. ".width")
                        if right > maxRight then
                            maxRight = right
                        end
                    end
                end
                set(id .. ".x", maxRight + 40)
            end
        end
    end


    if curStep >= 1568 and curStep < 1824 then
    local minI = 5
    local maxI = 22
    local sobelIntensity = minI + (math.sin(t * 6) + 1) * 0.5 * (maxI - minI)

    setShaderProperty("sobel", "intensity", sobelIntensity)
    end

    setShaderProperty('mirror', 'x', x + ovalX)
    setShaderProperty('mirror', 'y', y + ovalY)
    setShaderProperty('bump', 'angle', angle)
     if centrado then
        set("camFollow.x", 600)
        set("camFollow.y", 300)
    end


    if (getActorAngle('iconP1') >= 0) then
		if (getActorAngle('iconP1') ~= 0) then
			set('iconP1.angle', getActorAngle('iconP1') - 1);
		end
	else
		if (getActorAngle('iconP1') ~= 0) then
			set('iconP1.angle', getActorAngle('iconP1') + 1);
		end
	end
	if (getActorAngle('iconP2') >= 0) then
		if (getActorAngle('iconP2') ~= 0) then
			set('iconP2.angle', getActorAngle('iconP2') - 1);
		end
	else
		if (getActorAngle('iconP2') ~= 0) then
			set('iconP2.angle', getActorAngle('iconP2') + 1);
		end
	end

     if curStep >= 32 and curStep < 2080  then
         if curStep % 16 == 0 then
        local zoom = 0.45 + math.random() * (0.7 - 0.45)
        set("defaultCamZoom", zoom)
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
function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShaderProperty("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function stepHit()
 

     tween("camHUD", {alpha = 1}, crochet * 0.0016, 'cubeOut')
    if curStep == 16 then
 
        mirror(false,true,"","angle",0,-15,4,crochet,"cubeIn")
        tweenShader("bars2","effect",0,crochet*0.004)
        tweenShader("blur","amt",1,crochet*0.004,"cubeIn")
        tweenShader("jitter","opacity",0.4,crochet*0.004,"cubeIn")
        tweenShader("greyscale","strength",0,crochet*0.004,"cubeIn")
        tweenShader("Glitchy","strength",0,crochet*0.004,"cubeIn")
    elseif curStep == 24 then
        mirror(false,true,"","zoom",0,0,2,crochet,"cubeIn")
    elseif curStep == 32 then
        hud(1, crochet, 4, 'cubeOut')
         bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
        tweenShader("bars","effect",0.1,crochet*0.002,"cubeOut")

    end
    if curStep >= 32 and curStep < 800 or curStep >= 1056 and curStep < 1568 then
        local s = curStep % 64
        if s==0 or s==20 or s==26 or s==32 or s==38 or s==52 or s==58 then
            st(true,true,'blur','amt','amt',2,0.5,2,crochet,"cubeOut")
            st(true,true,'mirror3','zoom','zoom',0.6,1,2,crochet,"cubeOut")
        end
    end
    if curStep == 316 then
        tweenShader("mirror2","x",2,crochet*0.003,"cubeInOut")
    elseif curStep == 400 then
        tweenShader("mirror2","y",7,crochet*0.004,"cubeIn")
    elseif curStep == 408 or curStep == 1176 then
         tweenShader("bars","effect",0,crochet*0.002,"cubeIn")
        tweenShader("mirror2","zoom",0,crochet*0.002,"cubeIn")
    elseif curStep == 416 then
        tweenShader("mirror2","zoom",1,crochet*0.002,"cubeOut")
         tweenShader("bars","effect",0.1,crochet*0.002,"cubeOut")
        tweenShader("mirror2","y",8,crochet*0.002,"cubeOut")
        bloom(8,1,crochet,4,"cubeOut")
    elseif curStep == 492 then
        tweenShader("mirror2","x",1.8,crochet*0.001,"cubeIn")
    elseif curStep == 496 or curStep == 504 then
        tweenShader("mirror2","x",2,crochet*0.001,"cubeOut")
    elseif curStep == 500 then
        tweenShader("mirror2","x",2.2,crochet*0.001,"cubeIn")
    elseif curStep == 544 or curStep == 608 or curStep == 640 then
        
      for _, text in ipairs(textos) do
            local id = text[1]
            if id ~= "2026" then
                tween(id, {alpha = 1}, crochet * 0.002, "linear")
            end
        end
            tweenShaderProperty("pez","power",0.15,crochet*0.002,"cubeOut")
        elseif curStep == 600 or curStep == 632 or curStep == 664 then
           for _, text in ipairs(textos) do
                local id = text[1]
                if id ~= "2026" then
                    tween(id, {alpha = 0}, crochet * 0.002, "linear")
                end
            end

    end
    if curStep == 608 then
        setActorText("zzz","PERROXD GATOLOL PERROXD GATOLOL")
        setActorText("lol","EL HORRIBLE CASO DE DARKROFT")
        setActorText("perro","Y LOS SPRITES Y EL D3FECT Y EL")
    end

    if curStep >= 800 and curStep < 1056 then
        local s = curStep % 32
        if s==0 or s==8 or s==16 or s==22 or s==28 then
            st(true,true,'blur','amt','amt',2,0.5,2,crochet,"backOut")
            st(true,true,'mirror3','zoom','zoom',0.7,1,2,crochet,"backOut")
        end
    end
    if curStep == 656 then
         tweenShader("greyscale","strength",0.8,crochet*0.001,"cubeOut")
         mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
        tweenShader("bars2","effect",0.2,crochet*0.002,"cubeOut")
        mirror(true,true,"angle","angle",0,180,4,crochet,"cubeIn")
    elseif curStep == 664 then
        tweenShader("bars2","effect",0,crochet*0.002,"cubeIn")
        tweenShader("bars","effect",0.1,crochet*0.002,"cubeIn")
    elseif curStep == 668 then
         tweenShader("greyscale","strength",0,crochet*0.001,"cubeIn")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 672 then
         bloom(4,1,crochet,2,"cubeOut")
        mirror(true,true,"angle","angle",-180,0,3,crochet,"cubeOut")
    elseif curStep == 764 or curStep == 2044 then
        tweenShader("bars","effect",0,crochet*0.001,"cubeIn")
        tweenShader("bars2","effect",0,crochet*0.001,"cubeOut")
         mirror(false,true,"","angle",0,-5,1,crochet,"cubeIn")
    elseif curStep == 768 or curStep == 2048 then
        tweenShader("bars2","effect",0.1,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.2,1,crochet,"cubeOut")
         mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
     elseif curStep == 772 or curStep == 2052 then
         mirror(false,true,"","angle",0,5,1,crochet,"cubeIn")
    elseif curStep == 776 or curStep == 2056 then
        tweenShader("bars2","effect",0.2,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
         mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
     elseif curStep == 780 or curStep == 2060 then
         mirror(false,true,"","angle",0,-15,1,crochet,"cubeIn")
     elseif curStep == 784 or curStep == 2064 then
          tweenShader("bars2","effect",0.25,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
         mirror(false,true,"","angle",0,-25,1,crochet,"cubeOut")
     elseif curStep == 788 or curStep == 2068 then
         mirror(false,true,"","angle",0,15,1,crochet,"cubeIn")
     elseif curStep == 792 or curStep == 2072 then
          tweenShader("bars2","effect",0.35,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,3,1,crochet,"cubeOut")
         mirror(false,true,"","angle",0,25,1,crochet,"cubeOut")
     elseif curStep == 796 or curStep == 2076 then
         mirror(false,true,"","angle",0,-15,1,crochet,"cubeIn")
        tweenShader("bars2","effect",0,crochet*0.001,"cubeIn")
         tweenShader("bars","effect",0.1,crochet*0.001,"cubeIn")
          tweenShaderProperty("bloom","brightness",1,crochet*0.001,"cubeIn")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
     elseif curStep == 800 then
          triggerEvent('screen shake', (stepCrochet * 0.256) .. ',0.01')
         tweenShaderProperty("pez","power",0.35,crochet*0.001,"cubeOut")
        bloom(4,1,crochet,2,"cubeOut")
         tweenShaderProperty("bloom","brightness",0,crochet*0.002,"cubeOut")
         mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
     elseif curStep == 928 then
         bloom(4,1,crochet,2,"cubeOut")
     elseif curStep == 992 then
        tweenShader("mirror2","zoom",1.2,crochet*0.001,"cubeOut")
    elseif curStep == 1000 then
        tweenShader("mirror2","zoom",1.5,crochet*0.001,"cubeOut")
    elseif curStep == 1008 then
        tweenShader("mirror2","zoom",2,crochet*0.001,"cubeOut")
    elseif curStep == 1012 then
         st(true,true,'mirror2','angle','angle',0,-5,1,crochet,"cubeIn")
        tweenShader("mirror2","zoom",1.5,crochet*0.001,"cubeIn")
        tweenShader("mirror2","angle",-5,crochet*0.001,"cubeIn")
    elseif curStep == 1016 then
        tweenShader("mirror2","zoom",1,crochet*0.001,"cubeOut")
        tweenShader("mirror2","angle",-15,crochet*0.001,"cubeOut")
    elseif curStep == 1020 then
        tweenShader("mirror2","angle",0,crochet*0.001,"cubeIn")
    elseif curStep == 1024 then
         tweenShader("mirror2","zoom",2,crochet*0.004,"cubeOut")
         tweenShader("jitter","opacity",1,crochet*0.004,"cubeOut")
          tweenShader("jitter","gAmnt",0.2,crochet*0.004,"cubeIn")
        tweenShader("Glitchy","strength",0.04,crochet*0.004,"cubeOut")
         tweenShader("greyscale","strength",1,crochet*0.004,"cubeOut")
    elseif curStep == 1040 then
       tweenShader("jitter","gAmnt",0.3,crochet*0.001,"cubeOut")
    elseif curStep == 1052 then
           tweenShader("mirror2","zoom",3.5,crochet*0.001,"cubeIn")
    elseif curStep == 1056 then
        removeCheckerBG()
  
    setShaderProperty("jitter","gAmnt",0.1)
     setShaderProperty("jitter","opacity",0.4)
      setShaderProperty("Glitchy","strength",0)
      setShaderProperty("greyscale","strength",0)
       setShaderProperty("pez","power",-0.5)
         st(true,true,'mirror2','zoom','zoom',0,1,4,crochet,"cubeOut")
    end
    if curStep == 1296 then
         tweenShader("greyscale","strength",1,crochet*0.004,"cubeIn")
    elseif curStep == 1312 then
          tweenShader("greyscale","strength",0,crochet*0.002,"cubeOut")
    end
    if curStep == 1552 then
        tweenShader("pixel", "strength", 50,crochet*0.004,"cubeIn")
    elseif curStep == 1568 then 
        
       -- tweenShaderProperty("vignette","size",0.7,crochet*0.001,"cubeOut")
        tweenShader("bars2","effect",0.1,crochet*0.001,"cubeOut")
        tweenShader("bars","effect",0,crochet*0.001,"cubeOut")
        setShaderProperty("sobel","strength",0.9)
        hud(0, crochet, 2, 'cubeOut')
        bloom(4,1,crochet,4,"cubeOut")
         tweenShaderProperty("bloom","brightness",0,crochet*0.002,"cubeOut")
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
         tweenShader("pixel", "strength", 0,crochet*0.002,"cubeOut")
         tweenShader("greyscale","strength",1,crochet*0.0005,"cubeOut")
         setActorAlpha(0.65, 'blackBG')
             setActorColor("dad", 0,0,0)
             setActorColor("boyfriend", 0,0,0)
           setShaderProperty("jitter","gAmnt",0.2)
         setShaderProperty("jitter","opacity",0.2)
    elseif curStep == 1184 or curStep == 1696 then
          bloom(8,1,crochet,2,"cubeOut")
           tweenShader("mirror2","zoom",1,crochet*0.002,"cubeOut")
         tweenShader("bars","effect",0.1,crochet*0.002,"cubeOut")
    elseif curStep == 1313 then
         tweenShader("bars2","effect",0,crochet*0.001,"cubeOut")
       -- tweenShader("mirror2","x",0,crochet*0.003,"cubeInOut")
    elseif curStep == 1808 then
        tweenShaderProperty("bloom","brightness",1,crochet*0.004,"cubeIn")
        mirror(false,true,"","zoom",0,0,4,crochet,"cubeIn")
      --  tweenShaderProperty("vignette","size",0.5,crochet*0.004,"cubeIn")
    elseif curStep == 1824 then
         triggerEvent('screen shake', (stepCrochet * 0.256) .. ',0.007')
        tweenShader("greyscale","strength",0,crochet*0.0005,"cubeOut")
         setActorAlpha(0, 'blackBG')
              setActorColor("dad", 255,255,255)
             setActorColor("boyfriend", 255,255,255)
        
          setShaderProperty("jitter","gAmnt",0.1)
           setShaderProperty("sobel","strength",0)
     
         bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
         tweenShaderProperty("bloom","brightness",-0.2,crochet*0.002,"cubeOut")
          tweenShaderProperty("jitter","opacity",0.7,crochet*0.002,"cubeOut")
    elseif curStep == 2032 then
         tweenShaderProperty("bloom","brightness",0,crochet*0.004,"cubeIn")
    elseif curStep == 2080 then
         set("defaultCamZoom", 0.45)
             bloom(4,1,crochet,2,"cubeOut")
         tweenShaderProperty("bloom","brightness",0,crochet*0.002,"cubeOut")
         mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
    elseif curStep == 2096 then
        tween("2026",{alpha = 1},crochet*0.008)
        tweenShader("greyscale","strength",1,crochet*0.008,"cubeIn")
    elseif curStep == 2112 then
          screenShakeIn(0.04,32,"game","cubeIn")
    elseif curStep == 2120 then
        tweenShader("bars","effect",0.55,crochet*0.006,"cubeIn")
        mirror(false,true,"","zoom",0,0,8,crochet,"cubeIn")
    end

     if curStep >= 1568 and curStep < 1808 or curStep >= 1824 and curStep < 2048 then
        local s = curStep % 4
        if s==0 then
            st(true,true,'blur','amt','amt',2,0.5,2,crochet,"cubeOut")
            st(true,true,'mirror3','zoom','zoom',0.6,1,2,crochet,"cubeOut")
        end
    end
        if curStep >= 1568 and curStep < 1808 then
        local s = curStep % 32
        if s == 4 then
            setShaderProperty("bars2","color",0)
        elseif s == 24 then
            tweenShaderProperty("bars2","color",1,crochet*0.001,"backOut")
        end
        if s==8 then
            tweenShaderProperty("bloom","contrast",-0.5,crochet*0.002,"cubeIn")
        elseif s == 16 then
             tweenShaderProperty("bloom","contrast",1,crochet*0.004,"cubeOut")
        end
    end

    if curStep % 2 == 0 and (
        (curStep >= 656 and curStep <= 672) 
    ) then
        local x = (curStep % 4 == 0) and 0.15 or -0.15
        st(true,true,'bump','x','x',x,0,1,crochet,"cubeOut")
    end
    if curStep >= 1040 and curStep <= 1048 or curStep >= 1296 and curStep <= 1304 then
        local s = (curStep % 2 == 0) and -0.5 or 1
        setShaderProperty("bloom", "contrast", s)
    elseif (curStep > 1048 and curStep <= 1056 or curStep >= 1304 and curStep <= 1312) and curStep % 2 == 0 then
        local s = (curStep % 4 == 0) and 1 or -0.5
        setShaderProperty("bloom", "contrast", s)
    end


    parte1(80) parte1(1360)
    parte2(288)
    parte2(1056)
end
function parte1(s)
    local diff = curStep - s

    -- bump x
    if diff % 2 == 0 and (
        (diff >= 8 and diff <= 14) or
        (diff >= 72 and diff < 80)
    ) then
        local x = (diff % 4 == 0) and 0.15 or -0.15
        st(true,true,'bump','x','x',x,0,1,crochet,"cubeOut")
    end
    if diff == 48 then
        tweenShader("mirror2","zoom",2,crochet*0.0005,"cubeOut")
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeOut")
        tweenShader("greyscale","strength",1,crochet*0.0005,"cubeOut")

    elseif diff == 52 then
        tweenShader("mirror2","zoom",1,crochet*0.0005,"cubeIn")
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeIn")
        tweenShader("greyscale","strength",0,crochet*0.0005,"cubeIn")

    elseif diff == 54 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")

    elseif diff == 72 then
        tweenShader("greyscale","strength",1,crochet*0.001,"cubeOut")
        tweenShader("mirror2","zoom",2,crochet*0.001,"cubeOut")
        tweenShader("mirror2","angle",180,crochet*0.002,"cubeIn")

    elseif diff == 76 then
        tweenShader("greyscale","strength",0,crochet*0.001,"cubeIn")
        tweenShader("mirror2","zoom",0.8,crochet*0.001,"cubeIn")
        mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")

    elseif diff == 80 then
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        bloom(4,1,crochet,2,"cubeOut")
        tweenShader("mirror2","zoom",1.15,crochet*0.002,"cubeOut")
        tweenShader("mirror2","angle",360,crochet*0.002,"cubeOut")

    elseif diff == 92 then
        tweenShader("mirror2","zoom",1.25,crochet*0.001,"cubeIn")

    elseif diff == 96 then
        setShaderProperty("mirror2","y",0)
        tweenShader("greyscale","strength",1,crochet*0.001,"cubeOut")
        tweenShader("mirror2","zoom",1.3,crochet*0.001,"cubeOut")
        tweenShader("bars2","effect",0.02,crochet*0.001,"cubeOut")
        tweenShader("bars","effect",0,crochet*0.001,"cubeOut")

    elseif diff == 100 then
        tweenShader("mirror2","zoom",1.4,crochet*0.001,"cubeOut")
        tweenShader("bars2","effect",0.04,crochet*0.001,"cubeOut")

    elseif diff == 104 then
        tweenShader("mirror2","zoom",3.5,crochet*0.001,"cubeOut")
        tweenShader("bars2","effect",0.3,crochet*0.002,"cubeIn")

    elseif diff == 108 then
        tweenShader("greyscale","strength",0,crochet*0.001,"cubeIn")
        tweenShader("mirror2","zoom",3.5,crochet*0.0005,"cubeOut")

    elseif diff == 110 then
        tweenShader("mirror2","zoom",0.8,crochet*0.0005,"cubeIn")

    elseif diff == 112 then
        tweenShader("mirror2","zoom",1,crochet*0.002,"cubeOut")
        tweenShader("bars","effect",0.1,crochet*0.002,"cubeOut")
        tweenShader("bars2","effect",0,crochet*0.002,"cubeOut")

    elseif diff == 122 then
        tweenShader("Glitchy","strength",0.1,crochet*0.0005,"cubeIn")
        mirror(false,true,"","zoom",0,2.5,0.5,crochet,"cubeIn")
        mirror(false,true,"","angle",0,-15,0.5,crochet,"cubeIn")

    elseif diff == 124 then
        tweenShader("bars","effect",0,crochet*0.0005,"cubeOut")
        tweenShader("bars2","effect",0.1,crochet*0.0005,"cubeOut")

    elseif diff == 126 then
        tweenShader("bars","effect",0.1,crochet*0.0005,"cubeIn")
        tweenShader("bars2","effect",0,crochet*0.0005,"cubeIn")
        tweenShader("Glitchy","strength",0,stepCrochet*0.002,"cubeIn")
        mirror(false,true,"","zoom",0,0,2,stepCrochet,"cubeIn")

    elseif diff == 128 or diff == 136 then
        angle = -25
        st(true,true,'blur','amt','amt',2,1,2,crochet,"cubeOut")
        st(true,true,'bump','zoom','zoom',0.8,1,2,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1,8,stepCrochet,"cubeOut")
        mirror(false,true,"","angle",0,0,8,stepCrochet,"cubeOut")
    elseif diff == 132 or diff == 140 then
        angle = 25
        st(true,true,'blur','amt','amt',2,1,2,crochet,"cubeOut")
        st(true,true,'bump','zoom','zoom',0.8,1,2,crochet,"cubeOut")
    elseif diff == 192-16 then
        screenShakeIn(0.035,32,"game","cubeIn")
    elseif diff == 192 then
        tweenShaderProperty("bloom","brightness",1,crochet*0.004,"cubeIn")
        mirror(false,true,"","zoom",0,0,4,crochet,"cubeIn")
    end
    local d2 = diff - 96
    if d2 >= 0 and d2 <= 12 and d2 % 4 == 0 then
        local yVal = -0.5 - (d2 / 4) * 0.5
        st(true,true,'mirror3','zoom','zoom',0.5,1,1,crochet,"cubeOut")
        tweenShader("mirror2","y",yVal,crochet*0.001,"cubeOut")
    end
end
function parte2(s)
    
    if curStep == s then
        triggerEvent('screen shake', (stepCrochet * 0.256) .. ',0.01')
        hud(0, crochet, 2, 'cubeOut')
            bloom(4,1,crochet,2,"cubeOut")
         posiciones("other",50,"dad")
          caRadiusX,caRadiusY,ovalSpeed = 0.045 , 0.045,6
        set("dad.flipX", true)
        set("logo.x", 0)
        set("boyfriend.flipX", true)
        set("boyfriend.x", get("boyfriend.x")-750)
        tween("dad",{x = get("dad.x") - 300},crochet*0.004,"cubeOut")
        tween("logo",{y =0},crochet*0.002,"cubeOut")
         tweenShaderProperty("bloom","brightness",0,crochet*0.002,"cubeOut")
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    elseif curStep == s+240 then
         tween("dad",{x = get("dad.x") + 500},crochet*0.0035,"cubeIn")
        tween("logo",{x =450},crochet*0.004,"cubeIn")
         tweenShaderProperty("bloom","brightness",1,crochet*0.004,"cubeIn")
        tweenShaderProperty("mirror2","zoom",0,crochet*0.004,"cubeIn")
    elseif curStep == s+256 then
         posiciones("game")
        -- set("boyfriend.x", get("boyfriend.x")+750)
         set("dad.flipX", false)
        set("boyfriend.flipX", false)
        set("logo.y",600)
        tweenShader("bars","effect",0.1,crochet*0.002,"cubeOut")
        tweenShader("bars2","effect",0.1,crochet*0.002,"cubeOut")
        tweenShaderProperty("mirror2","zoom",1,crochet*0.002,"cubeOut")
      
        tweenShaderProperty("bloom","brightness",0,crochet*0.002,"cubeOut")
        caRadiusX,caRadiusY,ovalSpeed = 0 , 0,3
        setChecker("alpha",0.2)
        hud(1, crochet, 4, 'cubeOut')
         
    end

    if curStep >= s then
        if curStep % 8 == 0 then
            logoangle = 10
        elseif curStep % 8 == 4 then
            logoangle = -10
        end
    end
end


function beatHit (curBeat)
	local gfSpeed = getProperty("", "gfSpeed") -- Beats of GF
	if curBeat % gfSpeed == 0 then
		if curBeat % (gfSpeed * 2) == 0 then
			setActorAngle(-20, "iconP1")
			tween("iconP1", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
			setActorAngle(20, "iconP2")                               -- P2 Icon inverted angle
			tween("iconP2", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
			tweenScaleY("iconP2", 0.9, stepCrochet * 0.001 * 3, "cubeOut",default)
			tweenScaleX("iconP2", 0.9, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleY("iconP1", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleX("iconP1", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
			else
            setActorAngle(20, "iconP1")
			tween("iconP1", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
            setActorAngle(-20, "iconP2")
			tween("iconP2", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
			tweenScaleY("iconP1", 0.9, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleX("iconP1", 0.9, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleY("iconP2", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleX("iconP2", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
		end
	end
end