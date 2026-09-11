local characters = {"dad", "boyfriend"}
local charPos = {}
local actorsData = {}
local yPositions = {140, -50}  --1050,1000,1040 -- 150 , 400, 440
local xPositions = {-1.5,14} --5,13,10  -- 16,0 -- 2, 0,16
local originalPositions = {}
dadx, dady = 0, 0
bfx, bfy = 0, 0
bfRapidX, bfRapidY = 0, 0
local intendedPositions = {}

function posiciones(context, spacing, targetCharacter)
    spacing = spacing or 50

    for i, character in ipairs(characters) do
        if (not targetCharacter) or (character == targetCharacter) then

            if context == "other" then
                intendedPositions[character].x = xPositions[i] * spacing
                intendedPositions[character].y = yPositions[i] or 0
                set(character .. ".x", intendedPositions[character].x)
                set(character .. ".y", intendedPositions[character].y)

            elseif context == "game" then
                local originalPos = originalPositions[character]
                if originalPos then
                    intendedPositions[character].x = originalPos.x
                    intendedPositions[character].y = originalPos.y
                    set(character .. ".x", originalPos.x)
                    set(character .. ".y", originalPos.y)
                end
            end

            setCamera(character, context)
        end
    end
end
local textos = {
    {'u','YOU',70, -500, 200,"hud","white","tricky.ttf"},
    {'n','DONT',440, 1000, 200,"hud","white","tricky.ttf"},
    {'o','KILL',920, -500, 200,"hud","white","tricky.ttf"},

    {'s','SNARE',500, 0, 70,"hud","white","Martyric.ttf"},
    {'f','KICK',550, 600, 70,"hud","white","Martyric.ttf"},

    {'g','HANK!',130, 120, 300,"hud","black","Martyric.ttf"},
    {'uno','1',600, 250, 150,"hud","white","RoadRage.otf"},
    {'dos','2',600, 30, 150,"hud","white","RoadRage.otf"},
    {'tres','3',600, 500, 150,"hud","white","RoadRage.otf"},
    {'cuatro','4',600, 230, 200,"hud","white","RoadRage.otf"}
}
function createPost()
      for i, character in ipairs(characters) do
        originalPositions[character] = {x = get(character .. ".x"), y = get(character .. ".y")}
        intendedPositions[character] = {x = originalPositions[character].x, y = originalPositions[character].y}
    end
     for _, text in ipairs(textos) do
        local isCountdown = (text[1] == 'uno' or text[1] == 'dos' or text[1] == 'tres' or text[1] == 'cuatro')

        if isCountdown then
            local bgName = text[1] .. 'bg'
            makeSprite(bgName, '', -1000, text[4] + (text[5] / 4) + 50, 1)
            makeGraphic(bgName, 4000, text[5] / 2, "#000000")
            setCamera(bgName, text[6])
            setActorScroll(0, 0, bgName)
            set(bgName .. ".alpha", 0) 
        end

        makePerspectiveText(text[1], text[2], text[3], text[4], text[5])
        setCamera(text[1], text[6])
        setActorScroll(0, 0, text[1])
        setActorFont(text[1], text[8])
        setActorTextColor(text[1], text[7])

        if isCountdown then
            set(text[1] .. ".alpha", 0) 
        end
    end
    for _, v in ipairs({"f", "s", "g", "camHUD"}) do 
        set(v..".alpha", 0) 
    end

    setActorOutlineColor("g", "#ff0000")
    set("g.borderSize", 3)
    set("g.z", 1000)

    hudTween(0, crochet, 1, "cubeOut")

    makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), "#000000")
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.2, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dad'))

    initShader("glou", "GlowingBlack")
    setActorShader("blackBG", "glou")
    setShaderProperty('glou', "strength", 0.2)
    setShaderProperty('glou', "money", 0.8)
    setShaderProperty('glou', "saturation", 0.8)
  
    setCamOtherBehindHUD()
    for _, actor in ipairs({"dad", "boyfriend"}) do
        setActorRTXProperty(actor, "stroke", true)
        setActorRTXProperty(actor, "strokeStrength", 2.6)
        setActorRTXProperty(actor, "strokeR", 255)
    end
    setActorRTXProperty("dad", "strokeB", 255) 

    set("undefinedSprite8.y", get("undefinedSprite8.y") - 2500)
    set("undefinedSprite9.y", get("undefinedSprite9.y") - 2500)

    local shaders = {  
        {"bloom2", "BloomEffect", {contrast = 1.5, brightness = -0.1, effect = 0, strength = 0}, {"game"}},
        {"mirror4", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}, {"game"}},
        {"greyscale", "GreyscaleEffect", {strength = 0}, {"game", "other"}},
        {"ImageFloat", "ImageFloat", {strength = 0}, {"game", "other"}},
        {"bars2", "bars", {effect = 0, angle1 = 0, effect2 = 0, barsStyle = 0, red = 0, green = 0, blue = 0}, {"other"}},
        {"mirror", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, dist = 0}, {"game", "other"}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = -2, doChroma = false}, {"game", "other"}},
        {"mirror3", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, dist = 0}, {"game", "other"}},
        {"blur", "zoomblur", {focusPower = 0, posX = 2, posY = 0}, {"game", "other"}},
        {"bars", "bars", {effect = 0, angle1 = 0, effect2 = 0, barsStyle = 0, red = 0, green = 0, blue = 0}, {"other"}},
        {"speedlines", "speedlines", {transparency = 1}, {"game"}},
        {"jitter", "JitterGlitchDS", {gAmnt = 0, scale = 50, chaos = 1, speed = 1.5, opacity = 0.8, angle = 15}, {"game", "other"}},
        {"bloom", "BloomEffect", {contrast = 1, brightness = -1, effect = 0, strength = 0.75}, {"game", "other"}},
        {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, dist = 0}, {"game", "other"}},
        {"pez", "EyeFishEffect", {power = 0}, {"game", "other"}},
        {"ca", "ChromAbEffect", {strength = 0.002}, {"game", "other"}},
        {"vignette", "vignette", {size = 0.1, strength = 15}, {"game"}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties, cameras = shader[1], shader[2], shader[3], shader[4]
        initShader(name, effect)
        for _, cam in ipairs(cameras) do
            setCameraShader(cam, name)
        end
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
    set("camOther.zoom", 0.8)
  end
  
   time = 0
local perlinCa = 0
local perlinCaSpeed = 12.0
local perlinCaRange = 0.03
local rotCam = false
local rotCamSpd = 0
local rotCamRange = 0
local rotCamInd = 0

function update(elapsed)
    time = time + elapsed
    
      
    dadx = lerp(dadx, 0, elapsed * 12)
    dady = lerp(dady, 0, elapsed * 12)
    bfx = lerp(bfx, 0, elapsed * 12)
    bfy = lerp(bfy, 0, elapsed * 12)

    
    if lerpActivadoDad == nil then lerpDad = true end
    if lerpActivadoBf == nil then lerpBf = true end
    
    if intendedPositions["dad"] and lerpDad then
        local targetDadX = intendedPositions["dad"].x + dadx
        local targetDadY = intendedPositions["dad"].y + dady
        set("dad.x", lerp(get("dad.x"), targetDadX, elapsed * 12))
        set("dad.y", lerp(get("dad.y"), targetDadY, elapsed * 12))
    end
    
    if intendedPositions["boyfriend"] and lerpBf then
          
            
            local currentBfX = get("boyfriend.x")
            local currentBfY = get("boyfriend.y")
            
            local targetBfX = intendedPositions["boyfriend"].x + bfx
            local targetBfY = intendedPositions["boyfriend"].y + bfy
            
            local newSmoothX = lerp(currentBfX, targetBfX, elapsed * 12)
            local newSmoothY = lerp(currentBfY, targetBfY, elapsed * 12)
            
            set("boyfriend.x", newSmoothX )
            set("boyfriend.y", newSmoothY )

        end

setShaderProperty("glou","iTime",time)
   --  setShaderProperty("Sunrays","iTime",time)
setShaderProperty("speedlines","iTime",time)
         setShaderProperty("ImageFloat","iTime",time)
    setShaderProperty("jitter","iTime",time)
   
            if perlinCaRange == 0 then
        setShaderProperty('ca', 'strength', 0.002)
    else
        perlinCa = perlinCa + (elapsed * math.random() * perlinCaSpeed)
        local strength = (-0.5 + perlin(0, perlinCa, 0)) * perlinCaRange
        setShaderProperty('ca', 'strength', strength)
    end


    if rotCam then
        rotCamInd = rotCamInd + (elapsed / (1 / 120))
        setShaderProperty('mirror', 'angle', math.sin(rotCamInd / 100 * rotCamSpd) * rotCamRange)
    end
end
function startSong()

     tween("camHUD", {alpha = 1}, crochet * 0.004,"cubeIn")
          tween("undefinedSprite9", {y = get("undefinedSprite9.y")+2500}, crochet * 0.032,"cubeInout")
                     tween("undefinedSprite8", {y = get("undefinedSprite8.y")+2500}, crochet * 0.032,"cubeInout")
    tweenShader("bloom", "brightness",0, crochet * 0.034, "expoout")
    tweenShader("bump", "barrel",0, crochet * 0.034, "expoout")


end

function stepHit()
 
     if curStep >= 128 and curStep <= 368  then 
        if curStep % 32 == 0  then
            st(true,true,'bloom','contrast','contrast',4,1,2,crochet,"quadOut")
        end
     end
    if curStep == 112 then
         tweenShader("mirror4", "barrel", -2, crochet * 0.004, "cubeIn")
    elseif curStep == 128 then
         hudTween(1, crochet, 2, "cubeOut")
        bump() st(true,true,'bloom','contrast','contrast',4,1,2,crochet,"quadOut")
        tweenShader("mirror4", "barrel", 0, crochet * 0.002, "expoout")
    elseif curStep == 240 then
                  tweenShader("pez","power",0.2,crochet*0.001,"expoOut")
            tweenShader("bars","effect",0.25,crochet * 0.002,"cubeout") 
        tweenShader("mirror", "zoom", 2, crochet * 0.002, "expoout")
    elseif curStep == 248 then
         tweenShader("mirror", "angle", 90, crochet * 0.002, "cubeIn")
      tweenShader("bloom","brightness",-0.3,crochet*0.002,"cubeIn")
            tweenShader("mirror2","x",2,crochet * 0.002,"cubeIn") 
            tweenShader("mirror","zoom",1,crochet * 0.002,"cubeIn") 
            tweenShader("bars","effect",0,crochet * 0.002,"cubeIn")
            tweenShader("pez","power",0,crochet*0.002,"cubeIn")
            tweenShader("jitter","gAmnt",0.15,crochet * 0.002,"cubeIn")
            tweenShader("blur","focusPower",5,crochet * 0.002,"cubeIn")
    elseif curStep == 256 then
        flashCamera("hud","",crochet*0.002)
     tweenShader("blur","focusPower",0,crochet * 0.002,"cubeout")
            bump()
            tweenShader("mirror", "angle", 0, crochet * 0.001, "quadOut")
              tweenShader("bloom","brightness",0,crochet*0.001,"quadOut")
            st(true,true,'bloom','contrast','contrast',4,1,2,crochet,"quadOut")
            tweenShader("jitter","gAmnt",0,crochet * 0.002,"cubeout")
    elseif curStep == 268 or curStep == 332  then
         st(true,true,'mirror2','x','x',0,1,1,crochet,"cubeIn")
         tweenShader("blur","focusPower",5,crochet * 0.001,"cubeIn")
    elseif curStep == 272 or curStep == 336 then
         tweenShader("mirror2","x",2,crochet * 0.002,"cubeout") 
         tweenShader("blur","focusPower",0,crochet * 0.001,"cubeout")
    elseif curStep == 320 then 
        tweenShader("mirror4", "barrel", -2, crochet * 0.012, "cubeIn")
     elseif curStep == 368 then 
         tween("blackBG",{alpha = 0.7},crochet*0.002,"expoout")
            tweenShader("mirror","angle",7,crochet * 0.002,"expoout") 
            tweenShader("mirror","x",-0.2,crochet * 0.002,"expoout") 
            tweenShader("bars","effect",0.25,crochet * 0.002,"expoout") 
        tweenShader("mirror4", "barrel", 0, crochet * 0.002, "expoout")
     elseif curStep == 376 then 
         tween("blackBG",{alpha = 0},crochet*0.002,"cubeIn")
        tweenShader("mirror","x",0,crochet * 0.002,"cubeIn") 
         tweenShader("mirror","angle",0,crochet * 0.002,"cubeIn") 
            tweenShader("bars","effect",0,crochet * 0.002,"cubeIn") 
    end
    if curStep == 688 then 
          tweenShader("bars","effect",0,crochet * 0.020,"cubeIn") 
           tweenShader("pez","power",0.1,crochet*0.020,"cubeIn")
     -- tween("blackBG",{alpha = 0},crochet*0.002,"cubeIn")
     tweenShader("greyscale","strength",0,crochet * 0.020,"cubeIn")
     tweenShader("mirror","dist",-0.1,crochet * 0.020,"cubeIn")
         tweenShader("mirror","zoom",1,crochet * 0.020,"cubeIn")
    elseif curStep == 704 or curStep == 816 then 
          st(true,true,'bloom','contrast','contrast',4,1,2,crochet,"quadOut")
    elseif curStep == 760 then 
        tween("blackBG",{alpha = 0.8},crochet*0.002,"cubeIn")
         tweenShader("bloom","brightness",1,crochet*0.002,"cubeIn")
    end
        if curStep == 768 or curStep == 832 or curStep == 2048  or curStep == 2080 then
             tween("blackBG",{alpha = 0.8},crochet*0.002,"backout")
                 flashCamera("hud","",crochet*0.002)
                   if curStep == 2048 or curStep == 2080 then
                setActorColorTrans("dad", 0, 55, 0)
            else
                setActorColorTrans("dad", 55, 0, 155)
            end
        setActorColorTrans("boyfriend",50,0,0)
        setActorColorTrans("undefinedSprite11",150,0,0)
           setActorColorTrans("undefinedSprite10",150,0,0)
             tweenShader("bloom","brightness",-0.1,crochet*0.002,"backout") 
        tweenShader("bars","effect",0.1,crochet * 0.002,"backout") 
    
        st(true,true,'mirror','angle','angle',-25,0,2,crochet,"quadOut")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
        tweenShader("bars","red",0,crochet * 0.002,"cubeout") 
        tweenShader("bars","blue",0,crochet * 0.002,"cubeout") 
    
    elseif curStep == 772 or curStep == 780 or curStep == 788 or curStep == 836 or curStep == 844 or curStep == 852 or curStep == 2052 or curStep == 2060 or curStep == 2068
     or curStep == 2084  or curStep == 2092 or curStep == 2100 then
        if curStep == 780 or curStep == 844 or curStep == 2060 or curStep == 2092 then
            tweenShader("mirror","x",0.5,crochet * 0.001,"cubeIn")
        end
         tweenShader("greyscale","strength",1,crochet * 0.001,"cubeIn")
        tweenShader("mirror2","dist",-0.1,crochet * 0.001,"cubeIn")
        tweenShader("bars","effect",0.1,crochet * 0.001,"cubeIn") 
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
    elseif curStep == 776 or curStep == 840 or curStep == 2056  or curStep == 2088 then
        tweenShader("greyscale","strength",0,crochet * 0.001,"cubeout")
        tweenShader("mirror2","dist",0.1,crochet * 0.001,"cubeout")
        tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout") 
        st(true,true,'mirror','angle','angle',25,0,2,crochet,"quadOut")
        tweenShader("mirror","zoom",0.6,crochet * 0.001,"cubeout")
    end
    
    if curStep == 784 or curStep == 848 or curStep == 2064 or curStep == 2096  then
        tweenShader("greyscale","strength",0,crochet * 0.001,"cubeout")
        tweenShader("mirror","x",1,crochet * 0.001,"cubeout")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",25,crochet * 0.002,"cubeIn")
         tweenShader("mirror2","dist",0,crochet * 0.003,"cubeIn")
    elseif curStep == 792 or curStep == 856 or curStep == 2072 or curStep == 2104 then
        tweenShader("greyscale","strength",0,crochet * 0.001,"cubeout")
        tweenShader("mirror","x",1.5,crochet * 0.001,"cubeout")
        st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
    elseif curStep == 796 or curStep == 860 or curStep == 2076 or curStep == 2108 then
        tweenShader("mirror","x",2,crochet * 0.001,"cubeout")
        st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
    elseif curStep == 800 or curStep == 816 or curStep == 864 or curStep == 880 then
        local dir = (curStep == 816 or curStep == 880) and -1 or 1
        tweenShader("mirror","zoom",0.6,crochet * 0.001,"cubeout")
         tweenShader("greyscale","strength",0.8,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",25 * dir,crochet * 0.001,"cubeout")
    elseif curStep == 804 or curStep == 820 or curStep == 868 or curStep == 884 then
        local dir = (curStep == 820 or curStep == 884) and -1 or 1
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",-15 * dir,crochet * 0.001,"cubeIn")
                 tweenShader("greyscale","strength",0,crochet * 0.001,"cubeIn")
    elseif curStep == 808 or curStep == 872 then
        st(true,true,'mirror2','x','x',-0.1,0,1,crochet,"quadOut")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
    elseif curStep == 812 or curStep == 876 then
        st(true,true,'mirror2','x','x',0.1,0,1,crochet,"quadOut")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
    elseif curStep == 824 or curStep == 888 then
          tween("blackBG",{alpha = 0},crochet*0.002,"cubeIn")
        tweenShader("mirror","zoom",2,crochet * 0.0005,"quadOut")
        st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
        st(true,true,'mirror','x','x',-2,-1,1,crochet,"quadOut")
        tweenShader("bars","effect",0.25,crochet * 0.0005,"cubeout") 
        tweenShader("bars","red",255,crochet * 0.002,"cubeIn") 
        tweenShader("bloom","brightness",1,crochet*0.002,"cubeIn")
    
        if curStep == 824 then
            tweenShader("bars","blue",255,crochet * 0.002,"cubeIn") 
        elseif  curStep == 888 then
             tween("blackBG",{alpha = 0},crochet*0.002,"cubeIn")
             tweenShader("mirror","dist",0,crochet * 0.002,"cubeIn")
            tweenShader("bloom","brightness",1,crochet*0.002,"cubeIn")
    
        end
    elseif curStep == 826 or curStep == 830 or curStep == 890 or curStep == 894 then
        tweenShader("bars","effect2",0,crochet * 0.0005,"cubeIn") 
        tweenShader("bars","effect",0,crochet * 0.0005,"cubeIn") 
        tweenShader("mirror","zoom",1,crochet * 0.0005,"cubeIn")
    elseif curStep == 828 or curStep == 892 then
        tweenShader("bars","effect2",0.25,crochet * 0.0005,"cubeout") 
        tweenShader("mirror","zoom",2,crochet * 0.0005,"quadOut")
        st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
        st(true,true,'mirror','x','x',-1,0,1,crochet,"quadOut")
    end

         if curStep >= 768 and curStep <= 880 or curStep >= 2048 and curStep <= 2113  then 
         if curStep % 8 == 0  then
            bump()  st(true,true,'bloom2','contrast','contrast',3,1.5,1,crochet,"quadOut")
         end
       
     end
     if curStep >= 640 and curStep <= 768  then 
         if curStep % 16 == 0  then
            bump()
         end
         if curStep % 32 == 12  then
            st(true,true,'mirror4','y','y',0,8,6,crochet,"cubeinout")
        end
     end

 if curStep >= 1924 and curStep <= 2048  then 
         if curStep % 4 == 0  then
              set("f.y",650)
             set("f.alpha",1)
          set("f.z",-300)
        tween("f",{z = 200,y=530},crochet*0.0009,"cubeout")
         tween("f",{alpha = 0},crochet*0.0007,"cubeIn")
            bump()
            st(true,true,'bloom2','contrast','contrast',8,1.5,1,crochet,"quadOut")
            
         end
       if curStep % 8 == 0  then
        set("s.z",-300)
            set("s.y",-50)
            set("s.alpha",1)
            tween("s",{z = 200,y=50},crochet*0.0009,"cubeout")
            tween("s",{alpha = 0},crochet*0.0007,"cubeIn")
            bump()
         end
    
     end
     if  curStep == 1924 then 
          tween("blackBG",{alpha = 0.5},crochet*0.032,"cubeIn")
          tweenActorColor("boyfriend",255,255,255,0,0,0,crochet * 0.002,"cubein")
        tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.002,"cubein")
        st(true,true,'mirror4','y','y',1,0,1,crochet,"cubeout")
     
     elseif curStep == 1928 then 
         tweenShader("bars","effect",0,crochet * 0.001,"cubeout")
     elseif curStep == 1940 then 
         tweenShader("bars","effect",0.35,crochet * 0.001,"cubeout")
    elseif curStep == 1944 then 
         tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout")
     elseif curStep == 1952 then 
        tweenActorColor("boyfriend",255,255,255,0,0,0,crochet * 0.002,"cubein")
        tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.002,"cubein")
                tweenShader("greyscale","strength",1,crochet * 0.002,"cubeout")
         tweenShader("bars","effect",0.4,crochet * 0.001,"cubeout")

     elseif  curStep == 1960 then 
        tweenActorColor("boyfriend",255,255,255,20,20,20,crochet * 0.002,"cubein")
        tweenActorColor("dad",255,255,255,20,20,20,crochet * 0.002,"cubein")
        tweenShader("bars","effect",0,crochet * 0.001,"cubeout")
    elseif curStep == 1968 then 
                tweenShader("greyscale","strength",0,crochet * 0.002,"cubein")
         tweenShader("bars","effect",0.25,crochet * 0.002,"cubeinout")
    elseif curStep == 1976 then 
           tweenShader("greyscale","strength",0.85,crochet * 0.002,"cubein")
         tweenShader("bars","effect",0.2,crochet * 0.002,"cubeinout")
     elseif curStep == 1984 then 
         tweenActorColor("boyfriend",20,20,20,255,255,255,crochet * 0.012,"cubein")
        tweenActorColor("dad",20,20,20,255,255,255,crochet * 0.008,"cubein")
                  tweenShader("greyscale","strength",0,crochet * 0.004,"cubeinout")
         tweenShader("bars","effect",0,crochet * 0.002,"cubeinout")
     elseif curStep == 1996 then 
         tweenShader("bars","effect",0.35,crochet * 0.002,"cubeinout")
     elseif curStep == 2012 then 
         tweenShader("bars","effect",0,crochet * 0.004,"cubeinout")
       elseif curStep == 2024 then 
          tweenShader("blur","focusPower",50,crochet * 0.002,"cubein")
 tweenShader("mirror","zoom",10,crochet*0.002,"cubein") 
      elseif curStep == 2032 then 
        tween("g",{z = 0},crochet*0.0009,"cubeout")
         tween("g",{alpha = 1},crochet*0.0007,"quadOut")
            tweenShader("greyscale","strength",0.85,crochet * 0.004,"quadOut")
         st(true,true,'bloom','contrast','contrast',8,1,1,crochet,"quadOut")
         tweenShader("bars","effect",0.15,crochet * 0.001,"quadOut")
          tweenShader("blur","focusPower",2,crochet * 0.0005,"quadOut")
          elseif curStep == 2035 or curStep == 2037 or curStep == 2042 then 
            setShaderProperty('bloom', 'brightness', 1)
      elseif curStep == 2036 then 
               set("g.z",-300)  
        tween("g",{z = 0},crochet*0.0009,"cubeout")
          setShaderProperty('bloom', 'brightness', -0.1)
     elseif curStep == 2038 or curStep == 2043 then 
            setShaderProperty('bloom', 'brightness', -0.1)
    elseif curStep == 2040 then 
         set("g.z",-300)
         tween("g",{z = 0},crochet*0.0009,"cubeout")
         tweenShader("bloom","brightness",1,crochet*0.002,"cubeIn")
          tweenShader("bump","barrel",1,crochet*0.002,"cubeIn")
            tweenShader("blur","focusPower",0,crochet * 0.002,"cubein")
 tweenShader("mirror","zoom",1,crochet*0.002,"cubein") 
  elseif curStep == 2044 then 
        tween("g",{z = 1000,angleX=90},crochet*0.001,"cubein")
     elseif curStep == 2046 then 
         tween("g",{alpha = 0},crochet*0.0005,"cubein")
     elseif curStep == 2048 then 
         posiciones("game")
        rotCam = false
             tweenShader("vignette","size",0.1,crochet * 0.0005,"quadOut")
             tweenShader("speedlines","transparency",1,crochet*0.0005,"cubeout")
        --tweenShader("bloom","brightness",-0.2,crochet*0.0005,"quadOut")
        tweenShader("greyscale","strength",0.5,crochet * 0.0005,"quadOut")
     -- flashCamera("hud","",crochet*0.002) 
      elseif curStep == 2068 or curStep == 2108  or curStep == 2110 or curStep == 2140 or curStep == 2144    then 
      bump()
    end
if curStep == 2112 then 
        st(true,true,'bump','barrel','barrel',-0.2,0,1,crochet,"quadOut")
elseif curStep == 2144 then 
        tweenShader("bump","barrel",-0.2,crochet*0.008,"cubeIn")
elseif curStep == 2156 then 
        tweenShader("mirror","zoom",0.5,crochet*0.001,"backin")
        elseif curStep == 2160 or curStep == 2164 then 
            if curStep == 2164 then 
                 st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
                 st(true,true,'mirror','x','x',0,1,1,crochet,"cubeout")
            end
        tweenShader("mirror","zoom",1.5,crochet*0.0005,"cubeout")
               elseif curStep == 2162 or curStep == 2166 then 
        tweenShader("mirror","zoom",1,crochet*0.0005,"cubeIn")
         elseif curStep == 2168 then 
                tweenShader("mirror","zoom",3,crochet*0.001,"quadOut")
             st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
    end
 if curStep == 2172 then 
     tween("blackBG",{alpha = 1},crochet*0.001,"cubeIn")
      tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
    tweenShader("mirror","zoom",1,crochet*0.001,"cubeIn")
    st(true,true,'mirror4','x','x',0,60,9,crochet,"cubeinout")
                 st(true,true,'mirror','x','x',1,2,1,crochet,"cubeout")
 elseif curStep == 2176 then 
    tween("blackBG",{alpha = 0.2},crochet*0.004,"cubeout")
        tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
          tweenShader("bars","effect",0.25,crochet * 0.002,"quadOut")
    tweenShader("mirror","zoom",10,crochet*0.004,"cubeout")
        tweenShader("mirror","angle",-180,crochet*0.002,"quadOut")
         tweenShader("bloom","brightness",1,crochet*0.004,"cubeIn")
 elseif curStep == 2184 then 
   
     
     tweenShader("bars","effect",0.55,crochet * 0.002,"cubeIn")
        tweenShader("pez","power",1,crochet*0.002,"cubeIn")
        
        elseif curStep == 2192 then 
              flashCamera("hud","",crochet*0.002) 
             tweenShader("bloom","brightness",0,crochet*0.002,"quadOut")
            end

   parte2(384)
  parte3(512)
  parte4(896)
    parte5(1024)
   parte4(1152)
    parte6(1280)
   cosonuv(1664)
   parte7(1408,true)
     parte7(1536,false)
   --   cosonuv(12)
   counts(880)
   counts(1904)
end
function counts(s)
    if curStep == s then
        
        local textos = {"uno", "dos", "tres", "cuatro"}
        for i = 1, #textos do
            set(textos[i].."bg.scale.y", 35)
            set(textos[i].."bg.alpha", 0)
            set(textos[i]..".alpha", 0)
            set(textos[i]..".angleX", 0)
            set(textos[i]..".angleY", 0)
        end
        
    
        set("unobg.alpha", 1)
        set("uno.alpha", 1)
        tween("unobg", {["scale.y"] = 0}, crochet * 0.001, "quadout")

   -- elseif curStep == s+2 then
        tween("uno", {angleX = 90}, crochet * 0.001, "cubeIn")
        
    elseif curStep == s+4 then
        set("dosbg.alpha", 1)
        set("dos.alpha", 1)
        tween("dosbg", {["scale.y"] = 0}, crochet * 0.001, "cubeIn")  
        
    --elseif curStep == s+6 then
        tween("dos", {angleY = 90}, crochet * 0.001, "cubeIn")
        
    elseif curStep == s+8 then
        set("tresbg.alpha", 1)
        set("tres.alpha", 1)
        tween("tresbg", {["scale.y"] = 0}, crochet * 0.001, "cubeIn")
        
    --elseif curStep == s+10 then
        tween("tres", {angleY = -90}, crochet * 0.0005, "cubeIn")
        
    elseif curStep == s+12 then
        set("cuatrobg.alpha", 1)
        set("cuatro.alpha", 1)
        tween("cuatrobg", {["scale.y"] = 0}, crochet * 0.001, "cubeIn")
        
    --elseif curStep == s+14 then
        tween("cuatro", {angleX = -90}, crochet * 0.001, "cubeIn")
    end
end
function parte4(s)
    if curStep == s then
         yPositions[1] = 200
        posiciones("other",50)
        resetActorColorTrans("dad")
        resetActorColorTrans("boyfriend")
         tweenShader("bars","red",0,crochet*0.001,"expoOut")
         flashCamera("hud","",crochet*0.002) 
          setShaderProperty("mirror2","angle",0)
          tweenShader("mirror","zoom",2,crochet * 0.0005,"cubeout")
           tweenShader("pez","power",0.2,crochet*0.001,"cubeout")
             tweenShader("bloom","brightness",-0.2,crochet*0.001,"expoOut")
    elseif curStep == s+2 then 
         tweenShader("mirror","zoom",1,crochet * 0.0005,"cubeIn")
         --tweenShader("mirror4","x",1,crochet*0.001,"cubeout")
    elseif curStep == s+4 then 
                tween("blackBG",{alpha = 0.4},crochet*0.001,"cubeIn")
         st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
        st(true,true,'mirror4','x','x',0,1,1,crochet,"quadOut")

        tweenShader("bloom","brightness",-0.2,crochet*0.001,"cubeIn")
        tweenShader("mirror","zoom",1.5,crochet * 0.001,"quadOut")
       -- tweenShader("mirror","angle",-5,crochet * 0.001,"cubeIn")
     elseif curStep == s+8 then 
        tweenShader("mirror4","x",2,crochet * 0.001,"quadOut")
        tweenShader("bars","effect",0.2,crochet * 0.001,"quadOut")
        tweenShader("mirror","angle",15,crochet * 0.001,"quadOut")
        tweenShader("mirror","zoom",0.5,crochet * 0.001,"quadOut")
     elseif curStep == s+12 then 
        tweenShader("bars","effect",0.1,crochet * 0.001,"quadOut")
        tweenShader("mirror","angle",0,crochet * 0.001,"quadOut")
        tweenShader("mirror","zoom",1,crochet * 0.001,"quadOut")
        tweenShader("mirror4","x",3,crochet * 0.001,"cubeIn")
         tweenShader("pez","power",0.1,crochet*0.001,"cubeout")
     elseif curStep == s+16 then 
         tweenShader("mirror","zoom",3,crochet * 0.001,"cubeIn")
        tweenShader("mirror4","x",4,crochet * 0.001,"quadOut")
         elseif curStep == s+20 then 
            tweenShader("mirror4","x",5,crochet * 0.001,"cubeIn")
             st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
              tweenShader("bars","effect",0.25,crochet * 0.001,"quadOut")
         tweenShader("mirror","zoom",2,crochet * 0.001,"quadOut")
          elseif curStep == s+24 then 
            tweenShader("mirror4","x",6,crochet * 0.001,"quadOut")
             st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
              tweenShader("bars","effect",0.1,crochet * 0.001,"quadOut")
         tweenShader("mirror","zoom",1,crochet * 0.001,"quadOut")
         elseif curStep == s+28 then 
            tween("blackBG",{alpha = 0.75},crochet*0.001,"cubeIn")
              tweenShader("bars","effect",0.2,crochet * 0.001,"quadOut")
                tweenShader("mirror4","x",60,crochet*0.009,"cubeInout")
        tweenShader("mirror","angle",15,crochet * 0.001,"cubeout")
        tweenShader("mirror","zoom",0.7,crochet * 0.001,"cubeout")
          tweenShader("mirror2","dist",-0.25,crochet * 0.001,"cubeIn")
        elseif curStep == s+32 or curStep == s+56 then 
              tweenShader("bars","effect",0.25,crochet * 0.001,"quadOut")
            tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
            tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
         tweenShader("mirror","x",0.25,crochet*0.001,"cubeout")
         elseif curStep == s+36 or curStep == s+44 or curStep == s+60 then 
            if  curStep == s+60 then 
                
                 tweenShader("bloom","brightness",1,crochet*0.001,"cubeIn")
                 tweenShader("mirror2","dist",0,crochet * 0.001,"cubeIn")

            end
            -- tweenShader("bars","effect",0.1,crochet * 0.001,"cubeout")
            tweenShader("mirror","x",0,crochet*0.001,"cubeIn")
             tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
         elseif curStep == s+40  then 
             --tweenShader("bars","effect",0,crochet * 0.001,"cubeout")
           --   tweenShader("bars","effect",0.25,crochet * 0.001,"quadOut")
           -- tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
         tweenShader("mirror","x",-0.25,crochet*0.001,"cubeout")
         end
         if curStep == s+40 then 
              tweenShader("bars","red",255,crochet * 0.002,"expoin")
               tweenShader("bars","green",255,crochet * 0.002,"expoin")
                tweenShader("bars","blue",255,crochet * 0.002,"expoin")
             tweenShader("mirror2","angle",180,crochet * 0.002,"expoin")
         elseif curStep == s+48 then 
             tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout")
              tweenShader("bars","red",0,crochet * 0.002,"cubeout")
               tweenShader("bars","green",0,crochet * 0.002,"cubeout")
                tweenShader("bars","blue",0,crochet * 0.002,"cubeout")
             -- tweenShader("mirror2","dist",-0.2,crochet * 0.002,"cubeout")
             tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
             tweenShader("mirror2","angle",360,crochet * 0.002,"expoout")
         elseif curStep == s+52 then 
               tweenShader("bars","effect",0.15,crochet * 0.001,"cubeout")
            tweenShader("mirror","zoom",3,crochet * 0.001,"cubeIn")
            tweenShader("mirror","angle",5,crochet * 0.001,"cubeIn")
         elseif curStep == s+56 then 
                    tween("blackBG",{alpha = 0.4},crochet*0.001,"cubeIn")
             tweenShader("bars","effect",0.25,crochet * 0.001,"cubeIn")
           -- tweenShader("mirror","zoom",1,crochet * 0.001,"cubeout")
           -- tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
             tweenShader("mirror","dist",0,crochet * 0.002,"cubeIn")
         end
    if  curStep == s+64 then 
         tweenShader("pez","power",0.2,crochet*0.001,"cubeout")
                      tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
         tweenShader("mirror","zoom",1.5,crochet * 0.001,"cubeout")
          tweenShader("mirror","angle",25,crochet * 0.001,"cubeIn")
                 tweenShader("bloom","brightness",-0.2,crochet*0.001,"cubeout")

    elseif curStep == s+68 then 
          st(true,true,'mirror4','x','x',0,1,1,crochet,"quadOut")
         tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
                  tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
                 tweenShader("mirror","dist",0,crochet * 0.001,"cubeout")
     elseif curStep == s+72 then 
           tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout")
         tweenShader("mirror4","x",2,crochet*0.001,"cubeout")
        tweenShader("mirror","zoom",0.7,crochet * 0.001,"cubeout")
                  tweenShader("mirror","angle",-20,crochet * 0.001,"cubeout")
                   tweenShader("mirror","x",-0.3,crochet*0.001,"cubeout")
                 elseif curStep == s+76 then 
                      tweenShader("mirror","x",0,crochet*0.001,"cubeIn")
           tweenShader("mirror","angle",20,crochet * 0.001,"cubeout")
       tweenShader("mirror4","x",3,crochet*0.001,"cubeIn")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
            elseif curStep == s+80 then 
                tweenShader("mirror4","x",4,crochet*0.001,"cubeout")
                  tweenShader("bars","effect",0.3,crochet * 0.001,"cubeout")
                        tweenShader("mirror","zoom",2.5,crochet * 0.001,"cubeout")
           tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
            elseif curStep == s+84 then 
                  tweenShader("mirror4","x",5,crochet*0.001,"cubeout")
                tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout")
                        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
                         st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
              elseif curStep == s+88 then 
           tweenShader("bars","effect",0.1,crochet * 0.001,"cubeout")
         tweenShader("mirror4","x",6,crochet*0.001,"cubeout")
        tweenShader("mirror","zoom",0.7,crochet * 0.001,"cubeout")
                  tweenShader("mirror","angle",20,crochet * 0.001,"cubeout")
                   tweenShader("mirror","x",0.3,crochet*0.001,"cubeout")
                 
              elseif curStep == s+92 then 
                 tween("blackBG",{alpha = 0.75},crochet*0.001,"cubeIn")
           tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
         tweenShader("mirror4","x",60,crochet*0.009,"cubeinout")
        tweenShader("mirror","zoom",4,crochet * 0.001,"cubeIn")
                  tweenShader("mirror","angle",0,crochet * 0.001,"cubeIn")
                   tweenShader("mirror","x",0,crochet*0.001,"cubeIn")
                  
               elseif curStep == s+96 then 
                 
                 tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
                tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout")
                 tweenShader("mirror","zoom",1.5,crochet * 0.001,"cubeout")
            end

            
            if curStep == s+96 then 
                   tweenShader("mirror","x",-0.5,crochet*0.001,"cubeout")
            elseif curStep == s+100 then 
                   tweenShader("mirror","x",0,crochet*0.001,"cubeIn")
             tweenShader("mirror","zoom",4,crochet * 0.001,"cubeIn")
             tweenShader("mirror","angle",15,crochet * 0.001,"cubeIn")
            elseif curStep == s+104 then 
                  tweenShader("mirror2","angle",180,crochet * 0.002,"expoin")
                 tweenShader("mirror","x",0.5,crochet*0.001,"cubeout")
                 tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
                 tweenShader("mirror","zoom",1,crochet * 0.001,"cubeout")
                   tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
                   tweenShader("bars","red",255,crochet * 0.002,"expoin")
                   tweenShader("bars","green",255,crochet * 0.002,"expoin")
                   tweenShader("bars","blue",255,crochet * 0.002,"expoin")
             elseif curStep == s+108 then 
                 tweenShader("bars","effect",0.35,crochet * 0.001,"cubeout")
                 tweenShader("mirror","zoom",3,crochet * 0.001,"cubeout")
                 -- tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
                 tweenShader("mirror","x",0,crochet*0.001,"cubeIn")
                   st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
            elseif curStep == s+112 then 
                 tweenShader("bars","red",0,crochet * 0.002,"expoout")
                   tweenShader("bars","green",0,crochet * 0.002,"expoout")
                   tweenShader("bars","blue",0,crochet * 0.002,"expoout")
                tweenShader("mirror2","angle",0,crochet * 0.002,"expoout")
                  st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
                 tweenShader("bars","effect",0.25,crochet * 0.001,"cubeIn")
                 tweenShader("mirror","zoom",2,crochet * 0.001,"cubeIn")
                        elseif curStep == s+116 then 
                             tweenShader("mirror","angle",-25,crochet * 0.001,"cubeIn")
                 tweenShader("bars","effect",0.2,crochet * 0.001,"cubeout")
                 tweenShader("mirror","zoom",1.5,crochet * 0.001,"cubeout")
                  elseif curStep == s+120 then 
                    tweenShader("bloom","brightness",1,crochet*0.002,"cubeIn")
                             tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
                 tweenShader("bars","effect",0.1,crochet * 0.001,"cubeout")
                 tweenShader("mirror","zoom",1,crochet * 0.001,"cubeout")
                   elseif curStep == s+124 then 
                               tween("blackBG",{alpha = 0.2},crochet*0.001,"cubeIn")
                 tweenShader("bars","effect",0.3,crochet * 0.001,"cubeIn")
                 tweenShader("mirror","zoom",4,crochet * 0.001,"cubeIn")
            end
       if curStep >= s and curStep < s+256 then
        if curStep % 4 == 0 then
            local x = ((curStep / 4) % 2 == 0) and 0.1 or -0.1
            st(true,true,'ImageFloat','strength','strength', 1.5,0,2,crochet,"quadOut")
            st(true,true,'bump','zoom','zoom', 0.8,1.025,2,crochet,"quadOut")
            st(true,true,'mirror2','x','x', x,0,1,crochet,"quadOut")
            st(true,true,'bloom','contrast','contrast', 4,1,1,crochet,"quadOut")
            st(true,true,'bloom','effect','effect', 5,1,1,crochet,"quadOut")
            local mod64 = curStep % 64
            if mod64 >= 32 then
            
                local angles = {[32]=7, [36]=0, [40]=-7, [44]=0, [48]=7, [52]=0, [56]=-7, [60]=0}
                local eases = {[36]="cubeIn", [44]="cubeIn", [52]="cubeIn", [60]="cubeIn"}
                
                tweenShader("bars", "angle1", angles[mod64], crochet * 0.001, eases[mod64] or "cubeout")
            end
        end
    end
     
end
function parte5(s)
    local rel = curStep - s
    if rel >= 68 and rel <= 88 then
        rel = rel - 64
    end

    if rel == 0 then 
        posiciones("game")
        tweenShader("pez","power",0.1,crochet*0.001,"cubeout")
        tweenShader("bloom","brightness",0,crochet*0.002,"backout")
        st(true,true,'mirror','zoom','zoom',0.5,2,1,crochet,"quadOut")
        st(true,true,'mirror','angle','angle',-25,0,2,crochet,"quadOut")
        tweenShader("bars","effect",0.1,crochet * 0.001,"quadOut")

    elseif rel == 4 then 
            tween("blackBG",{alpha = 0.7},crochet*0.001,"cubeIn")
        tweenShader("mirror","dist",0.2,crochet * 0.001,"cubeIn")
        st(true,true,'mirror4','x','x',0,0.5,1,crochet,"cubeIn")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")

    elseif rel == 8 then 
        tweenShader("mirror","dist",0,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",25,crochet * 0.001,"cubeout")
        tweenShader("mirror4","x",1,crochet * 0.001,"quadOut")

    elseif rel == 12 then 
        tweenShader("bars","effect",0.3,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeIn")
        tweenShader("mirror4","x",2,crochet * 0.001,"quadOut")

    elseif rel == 16 then 
        tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
        st(true,true,'mirror','angle','angle',25,0,2,crochet,"quadOut")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")

    elseif rel == 20 then 
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
        tweenShader("mirror4","x",2.5,crochet * 0.001,"cubeIn")

    elseif rel == 24 then 
        tweenShader("blur","focusPower",5,crochet * 0.002,"cubeIn")
        tweenShader("bars","effect",0.35,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",-25,crochet * 0.001,"cubeout")
        tweenShader("mirror","zoom",3,crochet * 0.001,"quadOut")
        tweenShader("mirror4","x",3,crochet * 0.001,"quadOut")

    elseif rel == 28 then 
        tween("u",{y = 270},crochet*0.001,"cubeInout")
        tweenShader("bars","effect",0.2,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeIn")
        tweenShader("mirror","zoom",5,crochet * 0.001,"cubeIn")
        tweenShader("mirror4","x",60,crochet * 0.009,"cubeInout")
        

    elseif rel == 32 then 
        
        tween("u",{y = 1000,["scale.y"]=2.5},crochet*0.001,"cubeIn")
        tween("n",{y = 270},crochet*0.001,"cubeInout")
        set("u.z",200)
        tween("u",{z = 0},crochet*0.001,"quadOut")
        tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
        tweenShader("bars","red",255,crochet * 0.002,"cubeIn")
        tweenShader("mirror","zoom",2,crochet * 0.001,"quadOut")
        tweenShader("bars","effect",0.25,crochet * 0.001,"cubeIn")
    
    elseif rel == 36 then 
           tween("n",{y = -500,["scale.y"]=2.5},crochet*0.001,"cubeIn")
        tween("o",{y = 270},crochet*0.001,"cubeInout")
        set("n.z",200)
        tween("n",{z = 0},crochet*0.001,"quadOut")
        tweenShader("mirror","zoom",3,crochet * 0.001,"quadOut")
        

    elseif rel == 40 then 
        
        set("o.z",200)
        tween("o",{z = 0},crochet*0.001,"quadOut")
        tween("o",{y = 1000,["scale.y"]=2.5},crochet*0.001,"cubeIn")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeIn")
        tweenShader("mirror4","angle",45,crochet * 0.002,"cubeIn")
        tweenShader("mirror2","angle",45,crochet * 0.002,"expoin")

    elseif rel == 44 then 
        
        set("n.scale.y", 1)
        setActorText("n","CLOWN")
        set("n.x",370)
        set("n.y",270)
        set("n.z",200)
        tween("n",{z = 0},crochet*0.001,"quadOut")
        tween("n",{alpha = 0,["scale.x"]=2.5},crochet*0.001,"cubeIn")
        tweenShader("bars","effect",0.1,crochet * 0.001,"cubeIn")
        tweenShader("mirror","zoom",1,crochet * 0.001,"quadOut")
    

    elseif rel == 48 then 
        
        set("u.scale.y", 1)
        set("u.x",370)
        set("u.y",70)
        setActorText("u","CLOWN")
        set("u.z",200)
        tween("u",{z = 0},crochet*0.001,"quadOut")
        tween("u",{alpha = 0,["scale.x"]=2.5},crochet*0.001,"cubeIn")
        tweenShader("bars","effect",0.25,crochet * 0.001,"quadOut")
        tweenShader("mirror","zoom",2.5,crochet * 0.001,"quadOut")
        tweenShader("mirror2","angle",90,crochet * 0.002,"expoout")

    elseif rel == 52 then 
      
        set("o.scale.y", 1)
        set("o.x",440)
        set("o.y",550)
        setActorText("o","KILLS")
        set("o.z",200)
        tween("o",{z = 0},crochet*0.001,"quadOut")
        tween("o",{alpha = 0,["scale.x"]=2.5},crochet*0.001,"cubeIn")

    elseif rel == 56 then
        
        set("n.alpha", 1)
        set("n.scale.y", 1)
        set("n.scale.x", 1)
        setActorText("n","YOU")
        set("n.x",480)
        set("n.y",270)
        set("n.z",200)
        tween("n",{z = 0},crochet*0.001,"quadOut")
        tween("n",{alpha = 0,["scale.x"]=3},crochet*0.001,"cubeIn") 
        tweenShader("blur","focusPower",0,crochet * 0.002,"cubeIn")
        tweenShader("bars","red",0,crochet * 0.002,"cubeIn")
        tweenShader("bloom","brightness",1,crochet*0.002,"cubeIn")
        tweenShader("mirror4","angle",0,crochet * 0.002,"cubeIn")
        tweenShader("mirror2","angle",180,crochet * 0.002,"expoin")
        


    elseif rel == 60 then 
        tween("blackBG",{alpha = 0.4},crochet*0.001,"cubeIn")
        tweenShader("mirror","zoom",4,crochet * 0.001,"cubeIn")
        tweenShader("mirror","dist",0.025,crochet * 0.001,"cubeIn")

    elseif rel == 64 then 
        tweenShader("mirror","zoom",1.5,crochet * 0.001,"quadOut")
        tweenShader("mirror","dist",-0.2,crochet * 0.001,"quadOut")
        tweenShader("bloom","brightness",0,crochet*0.002,"backout")
        tweenShader("bars","effect",0,crochet * 0.001,"quadOut")
        tweenShader("mirror2","angle",360,crochet * 0.002,"expoout")
    elseif rel == 92 then 
         tween("blackBG",{alpha = 0},crochet*0.001,"cubeIn")
        tweenShader("mirror","zoom",5,crochet * 0.001,"cubeIn")
        st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
        tweenShader("mirror","dist",0.1,crochet * 0.001,"cubeIn")
        tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
    elseif rel == 96 then 
         tweenShader("blur","focusPower",0,crochet * 0.002,"cubeout")
         tweenShader("pez","power",0.1,crochet*0.001,"cubeout")
        tweenShader("mirror","zoom",3,crochet * 0.001,"quadOut")
        tweenShader("mirror","dist",0,crochet * 0.001,"quadOut")
        tweenShader("bars","effect",0.2,crochet * 0.001,"quadOut")
      elseif rel == 100 then 
        tweenShader("bars","effect",0.3,crochet * 0.001,"cubein")
    elseif rel == 104 then 
         tweenShader("bars","effect",0,crochet * 0.002,"cubein")
          tweenShader("greyscale","strength",1,crochet*0.002,"cubein")
              tweenShader("bloom","brightness",-0.3,crochet*0.002,"expoin")
        tweenShader("blur","focusPower",4,crochet * 0.002,"expoin")
         tweenShader("pez","power",0.2,crochet*0.002,"expoin")
        tweenShader("mirror","zoom",1,crochet * 0.002,"expoin")
        tweenShader("mirror3","dist",-0.2,crochet * 0.002,"expoin")
     elseif rel == 112 then 
         tweenShader("mirror","zoom",5,crochet * 0.002,"quadOut")
                tweenShader("mirror","angle",180,crochet * 0.002,"quadOut")
         tweenShader("bars","effect2",0.2,crochet * 0.002,"quadOut")
     elseif rel == 120 then 
         tweenShader("mirror3","dist",0,crochet * 0.002,"expoin")
           tweenShader("bloom","brightness",1,crochet*0.002,"expoin")
         tweenShader("mirror","zoom",1,crochet * 0.002,"expoin")
                tweenShader("mirror","angle",360,crochet * 0.002,"expoin")
         tweenShader("bars","effect2",0,crochet * 0.002,"expoin")
          tweenShader("greyscale","strength",0,crochet*0.002,"cubein")
          tweenShader("blur","focusPower",0,crochet * 0.002,"expoin")
    end
      if rel >= 96 and rel < 128 then
        local intervalo = (rel < 112) and 4 or 2
        
        if rel % intervalo == 0 then
          
            local esPrimero = ((rel / intervalo) % 2 == 0)
            local val1 = esPrimero and 0 or 1
            local val2 = esPrimero and 1 or 2
            local s_param = (rel < 112) and 1 or 0.5
            st(true, true, 'mirror4', 'x', 'x', val1, val2, s_param, crochet, "quadOut")
        end
    end
end
function parte6(s)
    local rel = curStep - s

    if rel == 0 then 
         posiciones("game")
        tweenShader("pez","power",0.1,crochet*0.001,"cubeout")
        tweenShader("bloom","brightness",0,crochet*0.002,"backout")
        st(true,true,'mirror','zoom','zoom',0.5,2,1,crochet,"quadOut")
        st(true,true,'mirror','angle','angle',25,0,2,crochet,"quadOut")
        tweenShader("bars","effect",0.1,crochet * 0.001,"quadOut")
    elseif rel == 4 then 
         tween("blackBG",{alpha = 0.7},crochet*0.001,"cubeIn")
        tweenShader("mirror","dist",0.2,crochet * 0.001,"cubeIn")
        st(true,true,'mirror4','x','x',0,0.5,1,crochet,"cubeIn")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
    elseif rel == 8 then 
        tweenShader("mirror","dist",0,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",-25,crochet * 0.001,"cubeout")
        tweenShader("mirror4","x",1,crochet * 0.001,"quadOut")

    elseif rel == 12 then 
         tweenShader("mirror","zoom",4,crochet * 0.001,"cubeIn")
        tweenShader("bars","effect",0.3,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeIn")
        tweenShader("mirror4","x",0.5,crochet * 0.001,"cubeIn")

    elseif rel == 16 then 
         tweenShader("mirror4","x",0,crochet * 0.001,"cubeout")
        tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
        st(true,true,'mirror','angle','angle',25,0,2,crochet,"quadOut")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
     elseif rel == 20 then 
         tweenShader("mirror","zoom",1,crochet * 0.001,"cubeout")
         tweenShader("mirror4","x",-1,crochet * 0.001,"cubeout")
    elseif rel == 24 then 
        tweenShader("bars","effect",0.3,crochet * 0.001,"cubeIn")
           tweenShader("mirror","zoom",3,crochet * 0.001,"cubeIn")
         tweenShader("mirror","angle",-25,crochet * 0.001,"cubeIn")
         tweenShader("mirror4","x",-1.5,crochet * 0.001,"cubeIn")
    elseif rel == 28 then 
         tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
           tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
         tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
         tweenShader("mirror4","x",-60,crochet * 0.009,"cubeinout")
    elseif rel == 32 then 
        tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
        tweenShader("bars","red",255,crochet * 0.002,"cubeIn")
         tweenShader("bars","blue",255,crochet * 0.002,"cubeIn")
        tweenShader("mirror","zoom",3,crochet * 0.001,"quadOut")
        tweenShader("bars","effect",0.3,crochet * 0.001,"cubeIn")
     elseif rel == 36 then 
         tweenShader("mirror","zoom",2,crochet * 0.001,"cubeIn")
      elseif rel == 40 then 
         tweenShader("mirror4","angle",-45,crochet * 0.002,"cubeIn")
        tweenShader("mirror2","angle",-180,crochet * 0.002,"expoin")
         tweenShader("mirror","zoom",4,crochet * 0.001,"quadOut")
          tweenShader("greyscale","strength",1,crochet*0.002,"cubein")
        tweenShader("bloom","brightness",-0.3,crochet*0.002,"expoin")
        tweenShader("blur","focusPower",4,crochet * 0.002,"expoin")
        tweenShader("mirror3","dist",-0.2,crochet * 0.002,"expoin")
    
elseif rel == 48 then 
     tweenShader("bars","red",0,crochet * 0.002,"cubeIn")
         tweenShader("bars","blue",0,crochet * 0.002,"cubeIn")
          tweenShader("bars","effect",0.1,crochet * 0.002,"cubeIn")
    tweenShader("mirror3","dist",0,crochet * 0.001,"cubeout")
    tweenShader("mirror4","angle",0,crochet * 0.002,"cubeout")
    tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
    tweenShader("greyscale","strength",0,crochet*0.002,"cubeout")
        tweenShader("bloom","brightness",-0.2,crochet*0.002,"cubeout")
        tweenShader("blur","focusPower",0,crochet * 0.002,"cubeout")
       -- tweenShader("mirror","zoom",1,crochet * 0.002,"expoin")
      --  tweenShader("mirror3","dist",-0.2,crochet * 0.002,"expoin")
        -- tweenShader("mirror4","angle",-45,crochet * 0.002,"cubeIn")
        tweenShader("mirror2","angle",-360,crochet * 0.002,"expoout")     
elseif  rel == 52 then 
     tweenShader("mirror4","angle",-25,crochet * 0.001,"cubeout")
     tweenShader("mirror","zoom",1,crochet * 0.001,"cubeout")
     elseif  rel == 56 then
          tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
     tweenShader("mirror4","angle",25,crochet * 0.001,"cubein")
     tweenShader("mirror","zoom",2,crochet * 0.001,"cubein")
      tweenShader("greyscale","strength",1,crochet*0.002,"cubein")
        tweenShader("bloom","brightness",-0.2,crochet*0.002,"cubein")
       elseif  rel == 60 then
          tweenShader("bars","effect",0.3,crochet * 0.001,"cubeout")
     tweenShader("mirror4","angle",0,crochet * 0.001,"cubeout")
     tweenShader("mirror","zoom",3,crochet * 0.001,"cubeout")
     tweenShader("speedlines","transparency",0,crochet*0.001,"cubein")
            elseif  rel == 64 then
                 tweenShader("mirror3","dist",-0.5,crochet * 0.016,"cubein")
                 tweenShader("pez","power",0.1,crochet*0.0005,"cubeout")
          tweenShader("bars","effect",0,crochet * 0.0005,"cubeout")
     tweenShader("mirror","zoom",1,crochet * 0.0005,"cubeout")
      tweenShader("greyscale","strength",0,crochet*0.002,"cubein")
     elseif  rel == 70 then
         tweenShader("mirror","zoom",2,crochet * 0.0005,"cubeout")
          st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
     elseif rel == 72 then
                  st(true, true, 'mirror', 'x', 'x', 0, 0.5, 1, crochet, "quadOut")
        tweenShader("mirror","zoom",1,crochet * 0.0005,"cubeout")
      tweenShader("greyscale","strength",1,crochet*0.002,"cubein")
         elseif  rel == 76 then
              tweenShader("mirror","x",1,crochet * 0.001,"cubeout")
              tweenShader("mirror","zoom",2,crochet * 0.0005,"cubeout")
          st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
              elseif  rel == 80 then
                 st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
                tweenShader("greyscale","strength",0,crochet*0.004,"cubein")
                tweenShader("bars","effect2",0.3,crochet * 0.0005,"cubeout")
              tweenShader("mirror","zoom",3,crochet * 0.0005,"cubeout")
              elseif  rel == 82 then
                tweenShader("bars","effect2",0.1,crochet * 0.0005,"cubein")
                 tweenShader("mirror","zoom",1,crochet * 0.0005,"cubein")
                elseif  rel == 84 then
              tweenShader("mirror","x",1.5,crochet * 0.001,"cubein")
            elseif  rel == 88 then
                 tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
              tweenShader("mirror","x",2,crochet * 0.001,"cubeout")
              elseif  rel == 92 then
                 tweenShader("mirror","zoom",1.5,crochet * 0.0005,"cubeout")
             elseif  rel == 94 then
                 tweenShader("mirror","zoom",0.85,crochet * 0.0005,"cubeout")
             elseif  rel == 96 then
                    tweenShader("bars","effect2",0,crochet * 0.002,"cubeout")
                 tweenShader("bars","effect",0.25,crochet * 0.002,"cubeout")
                 tweenShader("bloom","brightness",-0.3,crochet*0.004,"cubein")
                tweenShader("greyscale","strength",1,crochet*0.004,"cubein")
                tweenShader("pez","power",0.5,crochet*0.008,"cubein")
                 tweenShader("mirror","zoom",2,crochet * 0.0005,"cubeout")
             elseif rel  == 104 then
                 tweenShader("blur","focusPower",5,crochet * 0.002,"expoin")
                    tweenShader("bars","effect",0,crochet * 0.002,"cubein")
             tweenShader("mirror","zoom",4,crochet * 0.001,"cubeout")
                 elseif rel  == 108 then
             tweenShader("mirror","zoom",1,crochet * 0.001,"cubein")
             elseif rel  == 112 then
                   tweenShader("bars","effect2",0.25,crochet * 0.002,"cubeout")
                tweenShader("mirror","zoom",6,crochet * 0.002,"cubeout")
             tweenShader("mirror","angle",180,crochet * 0.002,"cubeout")
                  elseif rel == 120 then 
         --tweenShader("mirror3","dist",0,crochet * 0.002,"expoin")
           tweenShader("bloom","brightness",1,crochet*0.002,"expoin")
         tweenShader("mirror","zoom",1,crochet * 0.002,"expoin")
                tweenShader("mirror","angle",360,crochet * 0.002,"expoin")
         tweenShader("bars","effect2",0,crochet * 0.002,"expoin")
          tweenShader("greyscale","strength",0,crochet*0.002,"cubein")
          tweenShader("blur","focusPower",0,crochet * 0.002,"expoin")


    end
        if rel >= 64 and rel < 96 then
        local step = rel % 16
        
        if (step <= 9 and step % 3 == 0) or step == 12 or step == 14 then
            local eje = (step == 6 or step == 9) and 'y' or 'x'
            local val = (step == 3 or step == 9 or step == 12) and -0.15 or 0.15
            st(true, true, 'mirror4', eje, eje, val, 0, 0.5, crochet, "quadOut")
             st(true,true,'mirror4','zoom','zoom',0.8,1,0.5,crochet,"quadOut")
        end
    end
     if rel >= 96 and rel < 128 then
        
        
        if rel % 2 == 0 then
          
            local esPrimero = ((rel / 2) % 2 == 0)
            local val1 = esPrimero and 0 or 1
            local val2 = esPrimero and 1 or 2
         st(true,true,'bloom2','contrast','contrast',2.5,1.5,0.5,crochet,"quadOut")
            st(true, true, 'mirror4', 'x', 'x', val1, val2, 0.5, crochet, "quadOut")
        end
    end
end
function parte7(s, completo)
    if completo == nil then completo = true end

    local rel = curStep - s
    local c1 = crochet * 0.001
    local c5 = crochet * 0.0005
    local c2 = crochet * 0.002
    if not completo then
        if curStep == s+4 then 
            tweenShader("mirror","zoom",0.7,c1,"cubeout")
            st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
        elseif curStep == s+88 then 
            tweenShader("mirror","zoom",1.5,c1,"cubeout")
              tweenShader("mirror","x",1.5,c1,"cubein")

            st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
        elseif curStep == s+92 then 
              st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
            tweenShader("mirror","zoom",1,c1,"cubeout")
              tweenShader("mirror","x",2,c1,"cubeout")
               tweenShader("bars","effect",0,c1,"cubeIn")
         elseif curStep == s+96 then 
            tween("blackBG",{alpha = 0.9}, crochet * 0.004,"cubeIn")
               lerpBf,lerpDad = false,false
             tween("boyfriend",{x = get("boyfriend.x")+750,alpha = 0},crochet*0.002,"cubeinout") 
              tween("dad",{x = get("dad.x")+550},crochet*0.002,"cubeinout") 
            tweenShader("mirror3","dist",-0.25,crochet * 0.004,"cubeIn")
            tweenShader("mirror","zoom",1,c1,"cubeout")

          elseif curStep == s+104 then
             intendedPositions["boyfriend"].x = get("boyfriend.x")
             intendedPositions["dad"].x = get("dad.x")
             lerpBf, lerpDad = true, true 
             flashCamera("hud","",crochet*0.002)
           setActorColorTrans("dad",255,255,255)
          elseif curStep == s+116 then
            tween("dad",{x = get("dad.x")+550,alpha = 0 },crochet*0.0009,"cubein") 
          elseif curStep == s+120 then 
             yPositions[1] = 0

                  posiciones("other",50)
            tween("dad",{x = get("dad.x")+550,alpha = 1 },crochet*0.0009,"quadOut") 
               setActorColorTrans("dad",0,155,0)
          setActorRTXProperty("dad","strokeR",0)
            setActorRTXProperty("dad","strokeB",0)
                setActorRTXProperty("dad","stroke",true)
                 setActorRTXProperty("dad","strokeG",255)
             setActorRTXProperty("dad","strokeStrength",3)
           elseif curStep == s+124 then 
               intendedPositions["boyfriend"].x = get("boyfriend.x")
             intendedPositions["dad"].x = get("dad.x")
               tweenShader("mirror3","dist",0,crochet * 0.001,"cubeIn")
              tweenShader("speedlines","transparency",1,crochet*0.001,"cubein")
           elseif curStep == s+128 then 
             tween("boyfriend",{alpha = 1 },crochet*0.0009,"quadOut") 
                resetActorColorTrans("dad")
                
tween("blackBG",{alpha = 0.6}, crochet * 0.001,"quadOut")
 setShaderProperty('glou',"money",0.3)
        end

         if rel >= 96 and rel < 128 then
                local intervalo = (rel < 120) and 4 or 2
                
                if rel % intervalo == 0 then
                
                    local esPrimero = ((rel / intervalo) % 2 == 0)
                    local val1 = esPrimero and 0 or 1
                    local val2 = esPrimero and 1 or 2
                    local s_param = (rel < 120) and 1 or 0.5
                    st(true, true, 'mirror4', 'x', 'x', val1, val2, s_param, crochet, "quadOut")
                end
            end
    end
    if completo or rel < 88 then
        if completo and rel == 0 then 
              posiciones("other",50)
            tweenShader("greyscale","strength",1,c5,"cubeout")
            tweenShader("mirror3","dist",0.5,c5,"cubeout")
            tweenShader("pez","power",0.1,c5,"cubeout")
            tweenShader("bloom","brightness",-0.3,c5,"backout")
            st(true,true,'mirror','zoom','zoom',0.5,2,0.5,crochet,"quadOut")
            tweenShader("bars","effect",0.1,c5,"quadOut")
            
        elseif completo and rel == 2 then 
               tween("blackBG",{alpha = 0.5},c5,"cubeIn")
            tweenShader("mirror3","dist",0,c5,"cubeIn")
            tweenShader("mirror","zoom",1,c5,"cubeIn")
            
        elseif (completo and rel == 4) or (not completo and rel == 0) or rel == 64 then 
            flashCamera("hud","",c1) 
            tweenShader("bloom","brightness",-0.2,c1,"cubeout")
            tweenShader("bars","effect",0.3,c1,"quadOut")
            tweenShader("mirror","zoom",3,c1,"cubeout")
            st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
            tweenShader("greyscale","strength",0,c5,"cubeout")
            st(true,true,'mirror4','x','x',0,1,1,crochet,"cubeout")
            
        elseif rel == 8 or rel == 68 then 
            tweenShader("bars","effect",0.1,c1,"cubeIn")
            st(true,true,'mirror','x','x',0,0.5,1,crochet,"cubeIn")
            tweenShader("mirror","zoom",1,c1,"cubeIn")
            
        elseif rel == 12 or rel == 72 then 
            tweenShader("bars","effect",0.2,c1,"cubeout")
            tweenShader("mirror","x",1,c1,"cubeout")
            tweenShader("mirror","zoom",0.7,c1,"cubeout")
            st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
            
        elseif rel == 16 or rel == 76 then 
            st(true,true,'mirror4','x','x',1,2,1,crochet,"cubeout")
            tweenShader("mirror","zoom",2.5,c1,"cubeout")
            tweenShader("mirror","angle",15,c1,"cubeout")
            
        elseif rel == 20 then 
            tweenShader("mirror4","x",3,c1,"cubeout")
            tweenShader("mirror","zoom",1.5,c1,"cubeIn")
            tweenShader("mirror","angle",0,c1,"cubeIn")
            
        elseif rel == 24 or rel == 88 then 
            tweenShader("mirror","x",1.5,c1,"cubeout")
            st(true,true,'mirror','angle','angle',-25,0,1,crochet,"quadOut")
            
        elseif rel == 28 or rel == 92 then 
            tweenShader("bars","effect",0,c1,"cubeIn")
            tweenShader("mirror","zoom",2.5,c5,"cubeout")
            tweenShader("mirror","x",2,c1,"cubeout")
            st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
            tweenShader("mirror4","x",60,crochet * 0.009,"cubeinout")
            
        elseif rel == 30 or rel == 94 then 
            tweenShader("mirror","zoom",0.5,c5,"cubeIn")
            
        elseif rel == 32 or rel == 96 then 
            tweenShader("pez","power",0.35,c1,"cubeout")
            tweenShader("bars","effect",0.35,c1,"cubeout")
            tweenShader("mirror","zoom",3,c1,"cubeout")
            
        elseif rel == 36 or rel == 100 then 
            tweenShader("mirror","angle",-25,c1,"cubeIn")
            tweenShader("mirror","zoom",2,c1,"cubeIn")
            
        elseif rel == 40 then  
            tweenShader("mirror2","angle",180,c2,"expoin")
            tweenShader("bars","effect",0.2,c1,"quadOut")
            tweenShader("mirror","zoom",1.5,c1,"quadOut")
            st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
            
        elseif rel == 44 or rel == 108 then 
            tweenShader("mirror3","dist",0.5,c1,"cubeIn")
            tweenShader("mirror","zoom",3,c1,"cubeIn")
            
        elseif rel == 48 then
            tweenShader("mirror","zoom",5,c1,"quadOut")
            tweenShader("bars","effect",0.15,c2,"cubeout")
            tweenShader("mirror2","angle",0,c2,"expoout")
            
        elseif rel == 52 or rel == 116 then
            tweenShader("bloom","brightness",-0.3,c1,"cubeIn")
            tweenShader("greyscale","strength",1,c1,"cubeIn")
            tweenShader("pez","power",0,c1,"cubeIn")
            tweenShader("mirror3","dist",-0.5,c1,"cubeIn")
            tweenShader("mirror","zoom",1,c1,"cubeIn")

        elseif rel == 56 or rel == 120 then   
            tweenShader("mirror","zoom",2.5,c1,"cubeout")
            
        elseif rel == 60 or rel == 124 then   
            tweenShader("mirror3","dist",0,c1,"cubeIn")
            tweenShader("bloom","brightness",1,c1,"cubeIn")
            tweenShader("greyscale","strength",0,c1,"cubeIn")
            tweenShader("pez","power",0.2,c1,"cubeIn")
            tweenShader("mirror","zoom",1,c1,"cubeIn")
            
        elseif rel == 80 then 
            tweenShader("mirror","zoom",2,c1,"cubeout")
            tweenShader("mirror","angle",0,c1,"cubeout")
            
        elseif rel == 84 then 
            tweenShader("bars","effect",0.15,c1,"cubeIn")
            tweenShader("mirror","zoom",1,c1,"cubeIn")
            
        elseif rel == 104 then  
            tweenShader("bars","effect",0.2,c1,"quadOut")
            tweenShader("mirror","zoom",1.5,c1,"quadOut")
            st(true,true,'mirror','angle','angle',25,0,1,crochet,"quadOut")
            
        elseif rel == 112 then
            tweenShader("mirror","zoom",5,c1,"quadOut")
            tweenShader("bars","effect",0.15,c2,"cubeout")
        end
    end
    
    if rel >= 56 and rel < 64 and rel % 2 == 0 then
        local val = ((rel / 2) % 2 == 0) and 0 or 1
        st(true,true,'bloom2','contrast','contrast',2.5,1.5,0.5,crochet,"quadOut")
        st(true, true, 'mirror', 'x', 'x', val, val + 1, 0.5, crochet, "quadOut")
    end
      
    if rel >= 0 and rel < 128 and curStep % 4 == 0 then
        local x = ((curStep / 4) % 2 == 0) and 0.1 or -0.1
        st(true,true,'bump','barrel','barrel',
        0.8,0,2,crochet,"quadOut")
        st(true,true,'ImageFloat','strength','strength', 1.5,0,2,crochet,"quadOut")
        st(true,true,'bump','zoom','zoom', 0.8,1.025,2,crochet,"quadOut")
        st(true,true,'mirror2','x','x', x,0,1,crochet,"quadOut")
        st(true,true,'bloom','contrast','contrast', 4,1,1,crochet,"quadOut")
        st(true,true,'bloom','effect','effect', 5,1,1,crochet,"quadOut")
    end
end
function parte2(s)
    local offset = curStep - s
    if offset >= 0 and offset <= 127 then
        local mod = offset % 64
        local isFirstLoop = (offset < 64)

        if mod == 0 then
              hudTween(0, crochet, 2, "cubeOut")
            flashCamera("hud","",crochet*0.002) bump()
            st(true,true,'bloom','contrast','contrast',4,1,2,crochet,"quadOut")
            tweenShader("blur","focusPower",0,crochet * 0.002,"expoout")
            local angle = isFirstLoop and 5 or -5
            tweenShader("mirror", "angle", angle, crochet * 0.002, "expoout")
        elseif mod == 8 then 
            tweenShader("mirror2","dist",-0.5,crochet * 0.002,"cubeIn")
            tweenShader("jitter","gAmnt",0.15,crochet * 0.002,"cubeIn")
        elseif mod == 16 then 
            tweenShader("mirror","angle",0,crochet * 0.002,"expoout") 
            tweenShader("bloom","brightness",-0.2,crochet*0.001,"expoOut")
            tweenShader("pez","power",0.2,crochet*0.001,"expoOut")
            tweenShader("bars","effect",0.25,crochet * 0.002,"cubeout") 
            tweenShader("bars","red",255,crochet * 0.0025,"cubeIn") 
            if not isFirstLoop then
                tweenShader("bars","blue",255,crochet * 0.0025,"cubeIn") 
            end
            st(true,true,'mirror2','x','x',0,1,2,crochet,"cubeout")
            tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout") 
            tweenShader("mirror2","dist",0,crochet * 0.002,"cubeout") 
            tweenShader("jitter","gAmnt",0,crochet * 0.002,"cubeIn")
        elseif mod == 20 then 
            local angle = isFirstLoop and -180 or 180
            tweenShader("mirror2","angle",angle,crochet * 0.001,"expoin") 
        elseif mod == 24 then
            local angle = isFirstLoop and 180 or -180
            st(true,true,'mirror2','angle','angle',angle,0,2.5,crochet,"expoout")
        elseif mod == 28 then 
            tweenShader("bloom","brightness",-0.1,crochet*0.001,"cubeIn")
            tweenShader("bars","red",0,crochet * 0.001,"cubeIn") 
            tweenShader("bars","blue",0,crochet * 0.001,"cubeIn") 
            tweenShader("mirror2","x",2,crochet * 0.001,"cubeIn") 
            tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn") 
            tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
            tweenShader("pez","power",0,crochet*0.001,"cubeIn")
            tweenShader("jitter","gAmnt",0.15,crochet * 0.001,"cubeIn")
            tweenShader("blur","focusPower",5,crochet * 0.001,"cubeIn")
        elseif mod == 32 then
              flashCamera("hud","",crochet*0.002) 
            tweenShader("blur","focusPower",0,crochet * 0.002,"cubeout")
            bump()
            st(true,true,'bloom','contrast','contrast',4,1,2,crochet,"quadOut")
            tweenShader("jitter","gAmnt",0,crochet * 0.002,"cubeout")
        elseif mod == 40 then 
            tween("blackBG",{alpha = 0.5},crochet*0.002,"cubeIn")
            tweenShader("mirror","zoom",2,crochet * 0.002,"cubeIn")
            tweenShader("mirror3","dist",0.5,crochet * 0.002,"cubeIn")
        elseif mod == 48 then 
            tweenShader("mirror","angle",-90,crochet * 0.003,"cubeIn")
            if isFirstLoop then
                  flashCamera("hud","",crochet*0.002)
                tweenShader("mirror3","dist",0,crochet * 0.004,"cubeout")
                bump()

            else
                st(true,true,'mirror2','x','x',0.1,0,1,crochet,"cubeout")
                tweenShader("bloom","brightness",-0.2,crochet*0.002,"cubeout")
                tweenShader("mirror3","dist",0,crochet * 0.004,"cubeIn")
            end
        elseif mod == 50 then 
            st(true,true,'mirror2','x','x',-0.1,0,1,crochet,"cubeout")
        elseif mod == 52 then 
            st(true,true,'mirror2','x','x',0.1,0,1,crochet,"cubeout")
        elseif mod == 56 then 
            tween("blackBG",{alpha = 0.3},crochet*0.002,"cubeIn")
            tweenShader("blur","focusPower",5,crochet * 0.002,"cubeIn")
            tweenShader("mirror2","x",4,crochet * 0.002,"cubeIn")
            tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
            tweenShader("mirror","zoom",1,crochet * 0.002,"cubeIn")
            tweenShader("pez","power",0.1,crochet*0.001,"cubeout")
        elseif mod == 60 then 
            tweenShader("bloom","brightness",-0.1,crochet*0.001,"cubeIn")
            tweenShader("pez","power",0,crochet*0.001,"cubeIn")
            tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
            st(true,true,'mirror','angle','angle',90,0,1,crochet,"expoout")
        end
    end
end
function parte3(s)
    local offset = curStep - s
    if offset == 0 then
         posiciones("other",50)
         flashCamera("hud","",crochet*0.001)
         tweenShader("blur","focusPower",0,crochet * 0.002,"expoout")
         tweenShader("pez","power",0.1,crochet*0.001,"cubeout")
         tweenShader("mirror4","x",1,crochet*0.001,"cubeout")
    elseif offset == 4 or offset == 36 or offset == 52 then 
        tween("blackBG",{alpha = 0.5},crochet*0.001,"cubeIn")
        tweenShader("bloom","brightness",-0.2,crochet*0.001,"cubeIn")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",-5,crochet * 0.001,"cubeIn")
    elseif offset == 8 then 
        tweenShader("mirror4","x",2,crochet*0.001,"cubeout")
        tweenShader("bars","effect",0.25,crochet * 0.002,"cubeout")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
    elseif offset == 12 then
        tweenShader("mirror4","x",4,crochet*0.001,"cubeInout")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeIn")
    elseif offset == 16 then 
        tweenShader("bars","effect",0.3,crochet * 0.001,"cubeout")
    elseif offset == 20 then 
        tweenShader("mirror4","x",6,crochet*0.001,"cubeInout")
        tweenShader("bars","effect",0,crochet * 0.001,"cubeIn")
        tweenShader("mirror","zoom",3,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",5,crochet * 0.001,"cubeIn")
    elseif offset == 24 then 
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
        tweenShader("mirror","zoom",2,crochet * 0.001,"cubeout")
    elseif offset == 28 then 
        tweenShader("mirror4","x",60,crochet*0.009,"cubeInout")
        tweenShader("mirror","angle",-5,crochet * 0.001,"cubeout")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubeout")
    elseif offset == 32 then
        tweenShader("bars","effect",0.25,crochet * 0.001,"cubeout")
    elseif offset == 40 or offset == 56 then
        tweenShader("mirror","zoom",1,crochet * 0.002,"cubeIn")
        tweenShader("mirror","angle",0,crochet * 0.002,"cubeIn")
    elseif offset == 44 or offset == 60 then
        tweenShader("bars","effect",0.15,crochet * 0.001,"cubeout")
    elseif offset == 48 or offset == 64 or offset == 80 or offset == 96 then
               if offset == 80 or offset == 96 then
            tweenActorColor("boyfriend", 0, 0, 0, 255, 255, 255, crochet * 0.001, "cubeIn")
            tweenActorColor("dad", 0, 0, 0, 255, 255, 255, crochet * 0.001, "cubeIn")
        end
        
        tweenShader("bars", "effect", 0, crochet * 0.001, "cubeout")
 
    elseif offset == 68 or offset == 84 then
        local dir = (offset == 84) and -1 or 1
        tweenShader("mirror", "zoom", 3, crochet * 0.001, "cubeIn")
        tweenShader("mirror", "angle", 10 * dir, crochet * 0.001, "cubeIn")
        tweenShader("bars", "effect", 0.15, crochet * 0.001, "cubeout")
        
    elseif offset == 72 or offset == 88 then
        local dir = (offset == 88) and -1 or 1
        tweenShader("mirror", "angle", 5 * dir, crochet * 0.001, "cubeout")
        tweenShader("mirror", "zoom", 2, crochet * 0.001, "cubeout")
        tweenShader("bars", "effect", 0.3, crochet * 0.001, "cubeout")
    elseif offset == 76 or offset == 92 then
        tweenActorColor("boyfriend", 255, 255, 255, 0, 0, 0, crochet * 0.001, "cubeIn")
        tweenActorColor("dad", 255, 255, 255, 0, 0, 0, crochet * 0.001, "cubeIn")
        tweenShader("mirror", "angle", 0, crochet * 0.001, "cubeout")
        tweenShader("mirror", "zoom", 1, crochet * 0.001, "cubeout")
        tweenShader("bars", "effect", 0.1, crochet * 0.001, "cubeout")
    elseif offset == 96 or offset == 104 then
        local dir = (offset == 104 ) and -1 or 1
         tweenShader("bars", "effect", 0.25, crochet * 0.001, "cubeIn")
     tweenShader("mirror","zoom",2,crochet * 0.001,"cubeIn")
        tweenShader("mirror","angle",-5* dir ,crochet * 0.001,"cubeIn")
     elseif offset == 100 or offset == 108 then
         tweenShader("bars", "effect", 0.1, crochet * 0.001, "cubeout")
     tweenShader("mirror","zoom",1.25,crochet * 0.001,"cubeout")
        tweenShader("mirror","angle",0,crochet * 0.001,"cubeout")
     elseif offset  == 112 then
     tweenShader("mirror", "zoom", 1, crochet * 0.001, "cubeout")
        tweenShader("bars", "effect", 0.15, crochet * 0.001, "cubeout")
    elseif offset  == 116 then
     tweenShader("mirror", "zoom", 0.8, crochet * 0.001, "cubeout")
        tweenShader("bars", "effect", 0.2, crochet * 0.001, "cubeout")
     elseif offset  == 120 then
         tweenShader("bloom","brightness",0,crochet*0.002,"cubeIn")
        tweenShader("pez","power",0.25,crochet*0.002,"cubein")
        tweenShader("bars","effect",0.4,crochet * 0.002,"cubein")
        tweenShader("greyscale","strength",1,crochet*0.002,"cubein")
        tweenShader("mirror","zoom",3.5,crochet * 0.002,"cubein")
     elseif offset == 128 then
        posiciones("game") 
        flashCamera("game","black",crochet*0.016) 
    end

    if offset >= 0 and offset < 128 then
        if offset % 4 == 0 then
            local x = ((offset / 4) % 2 == 0) and 0.1 or -0.1
            st(true,true,'ImageFloat','strength','strength', 1.5,0,2,crochet,"quadOut")
            st(true,true,'bump','zoom','zoom', 0.8,1.025,2,crochet,"quadOut")
            st(true,true,'mirror2','x','x', x,0,1,crochet,"quadOut")
            st(true,true,'bloom','contrast','contrast', 2,1,1,crochet,"quadOut")
             st(true,true,'bloom','effect','effect', 5,1,1,crochet,"quadOut")
        end
    end
end
local mirrorStep = 0
function cosonuv(s)
    local offset = curStep - s

    if offset == 12 or offset == 16 or offset == 20 or offset == 24 or offset == 26 or offset == 28 
    or offset == 60 then
        st(true,true,'bloom2','strength','strength',3,0.75,1,crochet,"quadOut")
    end

    if offset == 0 then
        posiciones("other",50) 
        flashCamera("hud","",crochet*0.001)
    elseif offset == 4 then 
        tweenShader("bloom","brightness",-0.25,crochet*0.001,"cubeIn")
        tweenShader("jitter","gAmnt",0.2,crochet * 0.001,"cubeIn")
        tweenShader("blur","focusPower",10,crochet * 0.001,"cubein")
        tweenShader("pez","power",0.1,crochet*0.001,"cubein")
        st(true,true,'mirror','dist','dist',0.15,0,1,crochet,"cubein")
        st(true,true,'mirror','x','x',-20,0,3,crochet,"cubeinout")
        tweenShader("bars","effect",0.37,crochet * 0.001,"cubein")
        tweenShader("bars2","effect",0.3,crochet * 0.001,"cubein")
        tweenShader("greyscale","strength",1,crochet*0.001,"cubeout")
        tweenShader("mirror2","angle",10,crochet * 0.001,"cubein")
        tweenShader("mirror","zoom",1.5,crochet * 0.001,"cubeout")
    elseif offset == 8 then 
        tweenShader("mirror2","dist",-0.5,crochet * 0.002,"cubein")
        tweenShader("mirror2","angle",0,crochet * 0.004,"cubeout")
        tweenShader("bars","red",255,crochet * 0.002,"cubeout")
        tweenShader("bars","green",255,crochet * 0.002,"cubeout")
        tweenShader("bars","blue",255,crochet * 0.002,"cubeout")
        tweenShader("jitter","gAmnt",0,crochet * 0.004,"cubeout")
    elseif offset == 12 then 
        tweenShader("greyscale","strength",0,crochet*0.001,"cubein")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubein")
        tweenShader("bars","effect",0,crochet * 0.001,"cubein")
        tweenShader("bars2","effect",0,crochet * 0.001,"cubein")
        tweenShader("blur","focusPower",0,crochet * 0.001,"cubein")
    elseif offset == 16 then 
        tweenShader("bloom","brightness",-0.1,crochet*0.0005,"cubeout")
        tweenShader("pez","power",0,crochet*0.001,"cubeout")
        tweenShader("mirror2","dist",0,crochet * 0.001,"cubeout")
        tweenShader("bars","red",0,crochet * 0.001,"cubein")
        tweenShader("bars","green",0,crochet * 0.001,"cubein")
        tweenShader("bars","blue",0,crochet * 0.001,"cubein")
        tweenShader("mirror","angle",-90,crochet * 0.001,"cubein")
        tweenShader("mirror","y",-1,crochet * 0.001,"cubein")
    elseif offset == 20 then 
        tweenShader("mirror","zoom",1.5,crochet * 0.001,"cubein")
        st(true,true,'mirror','dist','dist',0.15,0,1,crochet,"quadOut")
        tweenShader("mirror","x",-1,crochet * 0.00001,"quadOut")
        st(true,true,'greyscale','strength','strength', 1,0,1,crochet,"cubein")
        tweenShader("mirror","angle",-180,crochet * 0.002,"cubeout")
    elseif offset == 24 then 
        tweenShader("bloom","brightness",-0.25,crochet*0.0005,"cubeout")
    elseif offset == 26 then
         dadx,dady = 300,-50
        tweenShader("mirror","zoom",2,crochet*0.0005,"cubein")
        tweenShader("greyscale","strength",1,crochet*0.0005,"cubeout")
        tweenShader("pez","power",0.1,crochet*0.0005,"cubein")
    elseif offset == 28 then
                tweenActorColor("boyfriend",255,255,255,0,0,0,crochet * 0.001,"cubeIn")
        tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.001,"cubeIn")
        tweenShader("jitter","gAmnt",0.2,crochet * 0.0005,"cubeout")
        tweenShader("bars","effect",0.4,crochet*0.001,"cubeout")
        tweenShader("greyscale","strength",0,crochet*0.0005,"cubeout")

    elseif offset == 30 then
        tweenShader("mirror","zoom",1,crochet*0.0005,"cubein")
        tweenShader("bars","effect",0,crochet*0.0005,"cubein")
    elseif offset == 32 then
        tweenShader("jitter","gAmnt",0,crochet * 0.001,"cubeout")
        tweenShader("bars","effect",0.2,crochet*0.001,"cubeout")
    elseif offset == 36 or offset == 48 then
        tweenShader("mirror2","dist",-0.65,crochet*0.001,"cubein")
    elseif offset == 40 or offset == 52 then
         tweenShader("jitter","gAmnt",0.05,crochet * 0.0005,"cubeout")
        tweenShader("mirror2","dist",-0.6,crochet*0.0005,"cubeout")
        tweenShader("bars","effect",0.4,crochet*0.001,"cubeout")
    elseif offset == 42 or offset == 54 then
         tweenShader("jitter","gAmnt",0,crochet * 0.0005,"cubein")
        tweenShader("mirror2","dist",0,crochet*0.0005,"cubein")
    elseif offset == 44 then
        tweenShader("bars","effect",0.2,crochet*0.001,"cubeout")
    elseif offset == 56 then
         tween("blackBG",{alpha = 1},crochet*0.001,"cubeIn")
         st(true,true,'jitter','gAmnt','gAmnt',0.2,0,1,crochet,"cubein")
        tweenShader("mirror","zoom",1.5,crochet * 0.001,"cubeout")
        tweenShader("pez","power",0.25,crochet*0.001,"cubeout")
        tweenShader("bars","effect",0.2,crochet*0.001,"cubeout")
        tweenShader("mirror2","angle",-15,crochet*0.001,"cubeout")  
    elseif offset == 60 then
         tween("blackBG",{alpha = 0.3},crochet*0.0005,"cubeout")
        tweenActorColor("boyfriend",0,0,0,255,255,255,crochet * 0.001,"cubeout")
        tweenActorColor("dad",0,0,0,255,255,255,crochet * 0.001,"cubeout")
        tweenShader("greyscale","strength",1,crochet*0.0005,"cubeout")
        tweenShader("mirror2","dist",-0.2,crochet*0.0005,"cubeout")
        tweenShader("mirror2","angle",0,crochet*0.001,"cubein")  
        tweenShader("bars","effect",0,crochet*0.001,"cubein")
        st(true,true,'mirror4','x','x',-16,0,12,crochet,"")
        tweenShader("mirror","zoom",1,crochet * 0.001,"cubein")
        
    elseif offset == 62 then
                 tween("blackBG",{alpha = 1},crochet*0.0005,"cubeIn")
         tweenShader("speedlines","transparency",0,crochet*0.0005,"cubein")
        tweenShader("mirror2","dist",0,crochet*0.0005,"cubein")
        tweenShader("pez","power",0,crochet*0.0005,"cubein")
        tweenShader("greyscale","strength",0,crochet*0.0005,"cubein")
     elseif offset == 64 then
               
     elseif offset == 76  or offset == 92  or offset == 104 then
         tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.001,"cubeIn")
         tween("boyfriend",{angle = 15},crochet*0.001,"cubeIn")  
          tween("dad",{angle = -15},crochet*0.001,"cubeIn")  
          tweenShader("greyscale","strength",1,crochet*0.001,"cubein")
         tweenShader("jitter","scale",90,crochet * 0.001,"cubein")
       tweenShader("jitter","gAmnt",0.05,crochet * 0.001,"cubein")
    elseif offset == 80  or offset == 96  or offset == 108 then
         tweenActorColor("dad",0,0,0,255,255,255,crochet * 0.001,"cubeIn")
         tween("boyfriend",{angle = 0},crochet*0.001,"cubeout")  
          tween("dad",{angle = 0},crochet*0.001,"cubeout")  
          tweenShader("greyscale","strength",0,crochet*0.001,"cubeout")
       tweenShader("jitter","gAmnt",0,crochet * 0.001,"cubeout")
       if offset == 96 then
       tweenShader("bars","effect2",0,crochet * 0.001,"cubeout")
        tweenShader("pez","power",0,crochet*0.001,"cubeout")
       end      
     elseif offset == 88 then
        tweenShader("mirror2","dist",-0.6,crochet*0.006,"cubein")
         tweenShader("bars","effect2",0.25,crochet * 0.001,"cubeout")
        tweenShader("pez","power",0.2,crochet*0.0005,"cubeout")
     elseif offset == 90 then
        bump()
     elseif offset == 112 then
         tweenShader("speedlines","transparency",1,crochet*0.0005,"cubeout")
        tweenShader("mirror2","dist",0.25,crochet*0.001,"cubeout")
        tweenShader("greyscale","strength",1,crochet*0.001,"cubeout")
        tweenShader("mirror2","zoom",1.25,crochet*0.0005,"cubeout")   
    elseif offset == 116 then
          st(true,true,'jitter','gAmnt','gAmnt',0.2,0,1,crochet,"cubeout")
        tweenShader("mirror2","dist",0.14,crochet*0.001,"cubeout")
        tweenShader("mirror2","zoom",1,crochet*0.0005,"cubeout") 
    elseif offset == 120 then
          st(true,true,'jitter','gAmnt','gAmnt',0.2,0,1,crochet,"cubeout")
                 tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
        tweenShader("mirror2","dist",-0.025,crochet*0.001,"cubeout")
         tweenShader("mirror2","angle",90,crochet*0.0005,"cubein") 
        tweenShader("mirror2","zoom",3,crochet*0.0015,"cubeout") 
    elseif offset == 122 then
        st(true,true,'mirror2','angle','angle',-90,0,2,crochet,"cubeout")
    elseif offset == 124 then
         st(true,true,'jitter','gAmnt','gAmnt',0.2,0,1,crochet,"cubeout")
    elseif offset == 126 then
         tween("blackBG",{alpha = 0.5},crochet*0.0005,"quadin")  
        tweenShader("greyscale","strength",0,crochet*0.0005,"quadin")
         tweenShader("mirror2","dist",0,crochet*0.0005,"quadin")
         tweenShader("pez","power",0,crochet*0.0005,"quadin")
        tweenShader("mirror2","zoom",1,crochet*0.0005,"quadin") 
    elseif offset == 128 then
        lerpBf = false
        tween("boyfriend",{x = get("boyfriend.x")-350},crochet*0.001,"cubeout")  
        setActorColor("dad",0,0,0)
        tweenShader("mirror","zoom",1.25,crochet*0.001,"cubeout") 
         tweenShader("mirror","dist",0.2,crochet*0.001,"cubeout")
        elseif offset == 136 or offset == 168  then
              tweenShader("bars","effect2",0.35,crochet * 0.001,"cubeout")
        tweenShader("pez","power",0.3,crochet*0.001,"cubeout")
        tweenShader("mirror","zoom",3,crochet*0.001,"cubeout") 
         tweenShader("mirror","dist",0,crochet*0.001,"cubeout")
        elseif offset == 140 or offset == 172 then
            tween("boyfriend",{x = get("boyfriend.x")+350},crochet*0.001,"cubein") 
           -- tweenShader("greyscale","strength",0,crochet*0.001,"quadin")
              tweenShader("bars","effect2",0,crochet * 0.001,"cubein")
        tweenShader("pez","power",0,crochet*0.001,"cubein")
        tweenShader("mirror","zoom",1,crochet*0.001,"cubein") 
        tweenShader("mirror2","y",-1,crochet*0.001,"cubein") 
        elseif offset == 144 or offset == 176 then
               tweenShader("mirror","zoom",1.25,crochet*0.001,"cubeout") 
         tweenShader("mirror","dist",0.2,crochet*0.001,"cubeout")
          --  tweenShader("greyscale","strength",0,crochet*0.0005,"cubeout")
        tweenShader("mirror2","y",-2,crochet*0.001,"cubeout")
        elseif offset == 152 or offset == 184 then
             tweenShader("mirror","dist",0,crochet*0.0005,"quadout")
             tweenShader("bars","effect",0.25,crochet * 0.0005,"quadout")
             tweenShader("pez","power",0.2,crochet*0.0005,"quadout")
        tweenShader("mirror","zoom",0.7,crochet*0.0005,"quadout") 
        if offset == 184 then
          tweenShader("jitter","gAmnt",0.1,crochet * 0.001,"cubein")
        end
        elseif offset  == 156 or offset == 188 then
             tweenShader("bars","effect",0,crochet * 0.001,"cubein")
             tweenShader("pez","power",0.1,crochet*0.001,"cubein")
        tweenShader("mirror","zoom",1,crochet*0.001,"cubein") 
        st(true,true,'mirror2','y','y',0,-1,1,crochet,"cubein")
        elseif  offset  == 160 or offset == 192 then
             st(true,true,'mirror2','y','y',1,0,1,crochet,"cubeout")
             if offset  == 160 then
                tween("boyfriend",{x = get("boyfriend.x")-350},crochet*0.001,"cubeout")  
              tweenShader("mirror","zoom",1.25,crochet*0.001,"cubeout") 
         tweenShader("mirror","dist",0.2,crochet*0.001,"cubeout")
             end
             if offset == 192 then
                lerpBf = true
                
                tweenActorColor("boyfriend",0,0,0,255,255,255,crochet * 0.001,"cubeout")
        tweenActorColor("dad",0,0,0,255,255,255,crochet * 0.001,"cubeout")
               tweenShader("speedlines","transparency",0,crochet*0.0005,"cubeout")
               tweenShader("jitter","gAmnt",0,crochet * 0.002,"cubeout")
            end
       --  tweenShader("pez","power",0,crochet*0.0005,"quadin")
     --   tweenShader("mirror2","zoom",1,crochet*0.0005,"quadin") 
    end

      if offset == 220 then
           tweenActorColor("boyfriend",255,255,255,0,0,0,crochet * 0.001,"cubein")
        tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.001,"cubein")
           tweenShader("speedlines","transparency",1,crochet*0.0005,"cubeout")
        tweenShader("blur","focusPower",3,crochet * 0.0005,"cubeout")
         tweenShader("bloom","brightness",-0.3,crochet*0.0005,"cubeout")
        tweenShader("greyscale","strength",1,crochet*0.0005,"cubeout")
          tweenShader("mirror","dist",0.1,crochet*0.0005,"quadout")
 tweenShader("mirror","zoom",1.25,crochet*0.0005,"quadout") 
      elseif offset == 222 then
  tweenShader("bloom","brightness",-0.5,crochet*0.0005,"cubein")
    elseif offset == 223 then
         tweenShader("mirror","dist",0,stepCrochet*0.001,"cubein")
 tweenShader("mirror","zoom",1,stepCrochet*0.001,"cubein") 
  elseif offset == 224 then
     perlinCaRange = 0.06
      tweenActorRTXProperty("dad","strokeB",155,crochet * 0.004,"cubein")
      tweenActorRTXProperty("boyfriend","strokeB",155,crochet * 0.004,"cubein")
    tweenShader("blur","focusPower",0,crochet * 0.0005,"cubeout")
     tweenShader("greyscale","strength",0,crochet*0.0005,"cubeout")
      st(true,true,'mirror','dist','dist',-0.2,-0.22,4,crochet,"cubein")
    -- tweenShader("mirror","dist",-0.2,crochet*0.0005,"quadout")
     tweenShader("speedlines","transparency",0,crochet*0.0005,"cubeout")
  tweenShader("bloom","brightness",-0.2,stepCrochet*0.001,"quadout")
   elseif offset == 224+16 then

   -- fadeCamera("other","white",stepCrochet*0.016)
      tweenActorColor("boyfriend",0,0,0,255,255,255,crochet * 0.001,"cubeout")
        tweenActorColor("dad",0,0,0,255,255,255,crochet * 0.001,"cubeout")
     tween("blackBG",{alpha = 1},crochet*0.001,"cubeout")  
      tweenShader("greyscale","strength",1,crochet*0.001,"cubeout")
      tweenShader("bars","effect2",0.3,crochet * 0.0015,"cubeout")
             tweenShader("pez","power",0.2,crochet*0.0015,"cubeout")
    tweenShader("mirror","zoom",6,crochet*0.002,"cubeout") 
     tweenShader("mirror","dist",0,crochet*0.0005,"cubeout") 
      tweenShader("mirror3","dist",-0.1,crochet*0.002,"cubeout") 
    tweenShader("mirror","angle",-360,crochet*0.002,"cubeout") 
       tweenShader("bump","barrel",-2,crochet*0.002,"cubein")  
        tweenShader("bloom","brightness",1,crochet*0.004,"cubein")
    elseif offset == 224+16+8 then
           tweenShader("bump","barrel",0,crochet*0.002,"cubein")  
        tweenShader("bars","effect2",0,crochet * 0.002,"cubein")
         tweenShader("mirror","zoom",1,crochet*0.002,"cubein") 
        tweenShader("mirror","angle",-540,crochet*0.002,"cubein") 
    elseif offset == 224+16+16 then
         tweenActorColor("boyfriend",255,255,255,0,0,0,crochet * 0.0005,"cubeout")
        tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.0005,"cubeout")
           tweenShader("vignette","size",0.5,crochet * 0.001,"cubein")
          tweenShader("speedlines","transparency",1,crochet*0.0005,"cubeout")
              tweenActorRTXProperty("dad","strokeB",0,crochet * 0.001,"cubein")
      tweenActorRTXProperty("boyfriend","strokeB",0,crochet * 0.001,"cubein")
          tweenShader("greyscale","strength",0,crochet*0.001,"cubein")
         st(true,true,'jitter','gAmnt','gAmnt',0.1,0,1,crochet,"cubein")
                tweenShader("bars","effect",0.35,crochet * 0.001,"cubein")
         tweenShader("mirror","zoom",3,crochet*0.001,"cubein") 

        tweenShader("bloom","brightness",-0.3,crochet*0.001,"cubein")
          st(true,true,'mirror4','x','x',0,30,32,crochet)
           tweenShader("pez","power",0.1,crochet*0.001,"cubein")
          tweenShader("bump","barrel",-1,crochet*0.001,"cubein")  
        elseif offset == 260 then
              tweenShader("bump","barrel",0,crochet*0.008,"cubeout")  
        rotCam, rotCamSpd,rotCamRange = true,3,5
             setShaderProperty('mirror', 'y', 0)
             setShaderProperty('mirror', 'x', 0)
              tweenShader("speedlines","transparency",0,crochet*0.0005,"cubeout")
                   tweenShader("bars","effect",0.3,crochet * 0.001,"cubeout")
         tweenShader("mirror","zoom",1,crochet*0.008,"cubeout") 
      end


    if offset == 32 or offset == 44  then
       mostrarTextoCentrado("WATCH", 600, 330, 65)
      animarSeparacionCentrada("tween", 600, 140, stepCrochet * 0.0019, "quadout")
           animarAlphaTexto("tween", 0, stepCrochet * 0.0005, "quadout")
    elseif offset == 34 or offset == 46  then
        mostrarTextoCentrado("ME", 600, 330, 65)
         animarSeparacionCentrada("tween", 600, 95, stepCrochet * 0.0019, "quadout")
    elseif offset == 36  or offset == 48 then
      --  setActorText("text","TAKE")
      mostrarTextoCentrado("TAKE", 600, 330, 55)
         animarSeparacionCentrada("tween", 600, 140, stepCrochet * 0.0019, "quadout")
     elseif offset == 38 or offset == 50  then
       -- setActorText("text","CONTROL")
       mostrarTextoCentrado("CONTROL", 600, 330, 140)
         animarSeparacionCentrada("tween", 600, 65, stepCrochet * 0.0019, "quadout")
         elseif offset == 40  or offset == 52 then
             animarSeparacionCentrada("tween", 600, 120, stepCrochet * 0.0039, "cubein")
             elseif offset == 42  or offset == 54 then
             animarAlphaTexto("tween", 0, stepCrochet * 0.0019, "cubein")
    
    end

    if offset >= 0 and offset < 124 or offset >= 128 and offset < 192  then
        if offset % 4 == 0 then
            dadx = 250
            st(true,true,'bump','barrel','barrel',
        0.8,0,2,crochet,"quadOut")
            st(true,true,'blur','focusPower','focusPower',5,0,1,crochet,"quadOut")
            st(true,true,'bloom','contrast','contrast',8,1,1,crochet,"quadOut")
            st(true,true,'ImageFloat','strength','strength', 1.75,0,1,crochet,"quadOut")
            st(true,true,'bump','zoom','zoom', 0.8,1.025,1,crochet,"quadOut")
            st(true,true,'mirror2','x','x', -0.005,0,1,crochet,"quadOut")
        end
    end
if offset >= 224 and offset  < 256 then
        local intervalo = (offset < 248) and 2 or 1
        
        if offset % intervalo == 0 then
          dadx,bfx = 250,-200
          st(true,true,'bump','barrel','barrel',
        0.8,0,0.5,crochet,"quadOut")
      st(true,true,'ImageFloat','strength','strength', 1.5,0,0.5,crochet,"quadOut")
            st(true,true,'bump','zoom','zoom', 0.8,1.025,0.5,crochet,"quadOut")
            st(true,true,'mirror2','x','x', -0.005,0,0.51,crochet,"quadOut")
          st(true,true,'bloom','contrast','contrast',8,1,0.5,crochet,"quadOut")
        end
    end
     if offset >= 192 and offset < 220 then
        local step = offset % 16
        
        if (step <= 9 and step % 3 == 0) or step == 12 or step == 14 then
            dadx,bfx = 250,-200
            st(true,true,'bump','barrel','barrel',
        0.8,0,0.5,crochet,"quadOut")
           st(true,true,'ImageFloat','strength','strength', 1.5,0,1,crochet,"quadOut")
            st(true,true,'bump','zoom','zoom', 0.8,1.025,0.5,crochet,"quadOut")
            st(true,true,'mirror2','x','x', -0.005,0,0.51,crochet,"quadOut")
          st(true,true,'bloom','contrast','contrast',8,1,0.5,crochet,"quadOut")
        end
    end
    if offset >= 64 and offset < 124 then
        if offset % 4 == 0 then
            tween("blackBG",{alpha = 0.5},crochet*0.0005,"quadOut")
            st(true,true,'blur','focusPower','focusPower',5,0,2,crochet,"quadOut")
             st(true,true,'bloom2','strength','strength',4,0.75,2,crochet,"quadOut")
        elseif offset % 4 == 2 then
             tween("blackBG",{alpha = 1},crochet*0.0005,"cubeIn")  
        end
        if offset % 16 == 0 then 
            tweenShader("greyscale","strength",0,crochet*0.001,"quadOut")
        elseif offset % 16 == 8 then
            tweenShader("greyscale","strength",1,crochet*0.002,"quadin")
        end
        if offset % 32 == 0 or offset % 32 == 8  then 
            tweenActorColor("boyfriend",0,0,0,255,255,25,crochet * 0.001,"quadOut")
          -- tweenActorColor("dad",255,255,255,0,0,0,crochet * 0.001,"cubeIn")
        elseif offset % 32 == 4 or  offset % 32 == 12 then
            tweenActorColor("boyfriend",255,255,255,0,0,0,crochet * 0.001,"cubeIn")
        end
    end
    

    if offset >= 128 and offset < 192 then
        if offset % 4 == 0 then
             set("blackBG.alpha",1)
            tween("blackBG",{alpha = 0.7},crochet*0.001,"cubeIn")
            st(true,true,'bloom2','strength','strength',4,0.75,2,crochet,"quadOut")

           st(true,true,'bump','barrel','barrel',
        0.8,0,2,crochet,"quadOut")
            local s = -0.5 * mirrorStep
            local s2 = s - 0.5

            st(true,true,'mirror4','y','y',s,s2,1,crochet,"quadOut")

            mirrorStep = mirrorStep + 1
            if mirrorStep >= 4 then
                mirrorStep = 0
            end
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
   --  st(true,true,'bloom','strength','strength',
   --     5,0,2,crochet,"quadOut")
    st(true,true,'ImageFloat','strength','strength',
        1.5,0,2,crochet,"quadOut")

    st(true,true,'bump','zoom','zoom',
        0.8,1.025,2,crochet,"quadOut")
    st(true,true,'bump','barrel','barrel',
        0.8,0,2,crochet,"quadOut")


    st(true,true,'bump','x','x',
        0.015,0,2,crochet,"quadOut")
end

local maxLetrasCreadas = 0
local longitudActual = 0

function mostrarTextoCentrado(palabra, centroX, centroY, separacion)
    longitudActual = string.len(palabra)
    
    local anchoTotal = (longitudActual - 1) * separacion
    local startX = centroX - (anchoTotal / 2)
    
    for i = 1, longitudActual do
        local letra = string.sub(palabra, i, i)
        local tag = "letra_sep_" .. i
        local posX = startX + ((i - 1) * separacion)
        
        if i > maxLetrasCreadas then
            makeText(tag, letra, posX, centroY, 100, 500)
            setActorFont(tag, "Electrolize-Regular.ttf")
            setObjectCamera(tag, 'other')
        else
            setActorText(tag, letra)
            setActorX(posX, tag)
            setActorY(centroY, tag)
            setActorAlpha(1, tag) 
        end
    end
    
    if maxLetrasCreadas > longitudActual then
        for i = longitudActual + 1, maxLetrasCreadas do
            setActorAlpha(0, "letra_sep_" .. i)
        end
    end
    
    if longitudActual > maxLetrasCreadas then
        maxLetrasCreadas = longitudActual
    end
end

function animarSeparacionCentrada(modo, centroX, nuevaSeparacion, duracion, ease)
    local anchoTotal = (longitudActual - 1) * nuevaSeparacion
    local startX = centroX - (anchoTotal / 2)
    
    for i = 1, longitudActual do
        local tag = "letra_sep_" .. i
        local nuevaPosX = startX + ((i - 1) * nuevaSeparacion)
        
        if modo == "set" then
            setActorX(nuevaPosX, tag)
        elseif modo == "tween" then
            tween(tag, {x = nuevaPosX}, duracion, ease)
        end
    end
end
function animarAlphaTexto(modo, nuevoAlpha, duracion, ease)
    for i = 1, longitudActual do
        local tag = "letra_sep_" .. i
        
        if modo == "set" then
            setActorAlpha(nuevoAlpha, tag)
        elseif modo == "tween" then
            tween(tag, {alpha = nuevoAlpha}, duracion, ease)
        end
    end
end