function hud(s, step, c, ease)
    tween("healthBar", {alpha = s}, step * 0.001 * c, ease)
    tween("healthBarBG", {alpha = s}, step * 0.001 * c, ease)
    tween("iconP1", {alpha = s}, step * 0.001 * c, ease)
    tween("iconP2", {alpha = s}, step * 0.001 * c, ease)
    tween("scoreTxt", {alpha = s}, step * 0.001 * c, ease)
    tween("timeBar", {alpha = s}, step * 0.001 * c, ease)
    tween("ratingText", {alpha = s}, step * 0.001 * c, ease)
end
function createPost()
    hud(0, crochet, 1, 'cubeOut')
    local shaders = { 
        {"speedlines", "speedlines", {transparency=1}},
         {"vcrchroma", "vcrchroma", {strength = 1,speed = 1.2}},
        {"ImageFloat", "ImageFloat", {strength=0}},
        {"mirror", "BarrelBlurEffect", {zoom = 2, angle = 25, x = 0, y = 0, barrel = 0, doChroma = true}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0.1, y = 0, barrel = 0, doChroma = false}},
        {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0 , angle2 = 0}},
        {"pez", "EyeFishEffect", {power = 0.3}},
        {"vignette", "vignette", {strength = 15, size = 0.4}},
        {"blur", "AnotherBlur", {amt = 3.5}},
        {"bloom", "BloomEffect", {contrast = 1.5 , brightness = 0,effect = 1, strength = 1}},
        {"ca", "ChromAbEffect", {strength = 0.002}},
        {"greyscale", "GreyscaleEffect", {strength = 1}},
        {"oldfilm", "oldfilm", {opacity = 1}}
     }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end

   
     makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.5, 'blackBG')
    setActorLayer('blackBG', getActorLayer('gfCharacter0'))
    setProperty('', 'centerCamera', true)

    set("camHUD.alpha", 0)

end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","strength",contrast)
	tweenShader("bloom","strength",value1,speed*0.001*curStep,ease)
    setShaderProperty("blur","amt",2)
     tweenShader('blur','amt',0,speed*0.001*curStep,ease)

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
    tween("camHUD", {alpha = 1}, crochet * 0.0016, 'cubeOut')
    mirror(false,true,"","zoom",0,1,24,crochet,"")
    mirror(false,true,"","angle",0,0,24,crochet,"")
    tweenShader('bars','effect',0,crochet*0.024)
    tweenShader('pez','power',0,crochet*0.024)
     tweenShader('bloom','strength',0,crochet*0.024)
    tweenShader('blur','amt',0,crochet*0.024)
end
local perlinX,perlinY,perlinZ ,time = 0, 0, 0,0
local perlinSpeed,perlinXRange,perlinYRange,perlinZRange = 2, 0.075, 0.075,5
local perlinCa = 0
local perlinCaSpeed = 12.0
local perlinCaRange = 0.0
matt,bf = false,false
function update(elapsed)
    time = time + elapsed
    if curStep < 96 then
    setCamZoom(0.55)
    end
    if perlinCaRange == 0 then
        setShaderProperty('ca', 'strength', 0.002)
    else
        perlinCa = perlinCa + (elapsed * math.random() * perlinCaSpeed)
        local strength = (-0.5 + perlin(0, perlinCa, 0)) * perlinCaRange
        setShaderProperty('ca', 'strength', strength)
    end
     for _, s in pairs({"vcrchroma", "oldfilm","speedlines","ImageFloat"}) do
        setShaderProperty(s, "iTime", time)
    end
     if matt then
		set("camFollow.x", get("dad.x")+285)
        set("camFollow.y", get("dad.y")+240)
        set("defaultCamZoom", 1)
    end
    if bf then
		set("camFollow.x", get("boyfriend.x")+225)
        set("camFollow.y", get("boyfriend.y")+120)
        set("defaultCamZoom", 1)
    end
     zoom = lerp(zoom, 1, elapsed * 6)
    setShaderProperty('bump', 'zoom', zoom)
     x = lerp(x, 0, elapsed * 6)
     setShaderProperty('bump', 'x', x)
end
function toggleoscurto(s,a,c,x)
     setShaderProperty("greyscale","strength",s)
         setShaderProperty("oldfilm","opacity",a)
        setShaderProperty("vignette","size",c)
        setActorAlpha(x, 'blackBG')
    end

function stepHit()
    if (curStep >= 96 and curStep <= 224 or curStep >= 512 and curStep < 896 or curStep >= 928 and curStep < 1153 ) and curStep % 32 == 0 then
        bloom(6,0,2,crochet,"cubeOut")
    end
    if curStep == 240 then
        mirror(false,true,"","zoom",0,1.25,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,5,2,crochet,"cubeOut")
        tweenShader('pez','power',0.15,crochet*0.002,"cubeOut")
         tweenShader('blur','amt',3,crochet*0.002,"cubeOut")
        
    elseif curStep == 248 then
               mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,-5,1,crochet,"cubeOut")
    elseif curStep == 252 then
          mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
        mirror(false,true,"","angle",0,10,1,crochet,"cubeIn")
         tweenShader('pez','power',0,crochet*0.001,"cubeIn")
    elseif curStep == 256 then
        hud(1, crochet, 4, 'cubeOut')
          setProperty('', 'centerCamera', false)
         bloom(6,0,2,crochet,"cubeOut")
         toggleoscurto(0,0,0,0)
        setShaderProperty("bloom","contrast",1)
           mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
    end
   if curStep == 380 or curStep == 508 then
        local ang = (curStep == 380) and 180 or -508
        tweenShader('pez','power',0.25,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        mirror(true,true,"angle","angle",0,ang,1,crochet,"cubeIn")
        if curStep == 508 then
        tweenShader('bars','effect',0.55,crochet*0.001,"cubeIn")
        end
    elseif curStep == 382 or curStep == 510 or curStep == 638 then
            tweenShader('pez','power',0,crochet*0.0005,"cubeIn")
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
   elseif curStep == 384 or curStep == 512 then
        local fromAng = (curStep == 384) and -180 or 180
        local toAng   = (curStep == 384) and 360  or -360
        setShaderProperty("bloom","contrast",1.5)
        if curStep == 512 then
            set("defaultCamZoom", 1)
            hud(0, crochet, 2 , 'cubeOut')
            toggleoscurto(1,1,0.4,0.5)
        end
        mirror(true,true,"angle","angle",fromAng,toAng,2,crochet,"cubeOut")
        bloom(6,0,2,crochet,"cubeOut")
        tweenShader('bars','effect',0,crochet*0.004,"cubeOut")
    end
    if curStep == 544
    or curStep == 574
    or curStep == 576
    or curStep == 608
    or curStep == 622
    or curStep == 908
    or curStep == 916
    or curStep == 1184 or curStep == 1208 or curStep == 1212
    or (curStep >= 628 and curStep <= 636 and curStep % 4 == 0) then
        setShaderProperty("ImageFloat","strength",1.5)
        tweenShader('ImageFloat','strength',0,crochet*0.001,"quadOut")
        zoom, x = 0.8, 0.04
    end


    if curStep == 636 then
        tweenShader('pez','power',0.15,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        mirror(true,true,"angle","angle",0,15,1,crochet,"cubeIn")
    elseif curStep == 640 then
        toggleoscurto(0,0,0,0) 
        bloom(6,0,2,crochet,"cubeOut")
         mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
    end
    if curStep == 704 or curStep == 832 then
                setProperty('', 'cameraSpeed', 3)
                matt,bf = true,false
    elseif curStep == 712 or curStep == 728 or curStep == 840 or curStep == 856 or curStep == 896 then
        matt,bf = false,true
    elseif curStep == 720 or curStep == 848 or curStep == 912 then
        matt,bf = true,false
    elseif curStep == 736 or curStep == 864 or curStep == 928 then
        matt,bf = false,false
    elseif curStep == 768 or curStep == 896 then
        setProperty('', 'centerCamera', false)
                setProperty('', 'cameraSpeed', 1)
    end
    if curStep == 736 or curStep == 864 then
        perlinCaRange = 0.05  setProperty('', 'centerCamera', true)
        setShaderProperty("speedlines","transparency",0)
         tweenShader('pez','power',0.2,crochet*0.002,"cubeOut")
              tweenShader('bars','effect',0.2,crochet*0.002,"cubeOut")
        mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
    elseif curStep == 752 or curStep == 880 then
          tweenShader('bars','effect',0.3,crochet*0.002,"cubeOut")
        mirror(false,true,"","zoom",0,2.5,2,crochet,"cubeOut")
    elseif curStep == 764 or curStep == 892 then
            tweenShader('bars','effect',0,crochet*0.001,"cubeIn")
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
             tweenShader('pez','power',0,crochet*0.001,"cubeIn")
    elseif curStep == 768 or curStep == 896 then
        setShaderProperty("speedlines","transparency",1)
        bloom(6,0,2,crochet,"cubeOut")
        perlinCaRange = 0
        if curStep == 896 then
             set("defaultCamZoom", 1)
                    setShaderProperty("bloom","contrast",1)
        end
         
    end
    if curStep == 912 then
         mirror(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
    elseif curStep == 916 then
         mirror(false,true,"","zoom",0,2.5,1,crochet,"cubeIn")
          mirror(false,true,"","angle",0,-180,1,crochet,"cubeIn")
    elseif curStep == 920 then
        mirror(false,true,"","angle",0,-3060,2,crochet,"")
    elseif curStep == 924 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 928 then
         perlinCaRange = 0.05 bloom(6,0,2,crochet,"cubeOut")
        setShaderProperty("speedlines","transparency",0)
         
          mirror(true,true,"angle","angle",180,0,2,crochet,"cubeOut")
    end
    if curStep == 1008 then
          mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
          mirror(false,true,"","angle",0,5,1,crochet,"cubeOut")
             tweenShader('pez','power',0.2,crochet*0.001,"cubeOut")
    elseif curStep == 1012 then
            mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
            mirror(false,true,"","angle",0,-5,1,crochet,"cubeOut")
    elseif curStep == 1016 then
            mirror(false,true,"","angle",0,5,1,crochet,"cubeOut")
    elseif curStep == 1020 then
          mirror(false,true,"","zoom",0,2.5,0.5,crochet,"cubeOut")
            mirror(false,true,"","angle",0,-5,0.5,crochet,"cubeOut")
    elseif curStep == 1022 then
         mirror(false,true,"","zoom",0,0.87,0.5,crochet,"cubeIn")
            mirror(false,true,"","angle",0,15,0.5,crochet,"cubeIn")
             tweenShader('pez','power',0,crochet*0.0005,"cubeIn")
    elseif curStep == 1024 then
        setShaderProperty("bloom","contrast",1.5)
         mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
    end
    if curStep == 1152 then
        toggleoscurto(1,1,0.4,0.5)
        setShaderProperty("speedlines","transparency",1)
        bloom(6,0,2,crochet,"cubeOut")
        perlinCaRange = 0  tweenShader('pez','power',0.2,crochet*0.016)
         mirror(false,true,"","zoom",0,2,16,crochet,"")
        mirror(false,true,"","angle",0,-5,16,crochet,"")
         tweenShader('blur','amt',5,crochet*0.016)
    elseif curStep == 1200 then
            tweenShader('bars','effect',0.55,crochet*0.004,"cubeIn")
    elseif curStep == 1184 then
        setShaderProperty("bloom","strength",6)
	tweenShader("bloom","strength",0,crochet*0.002,"cubeOut")
    end
    if (curStep >= 96 and curStep < 256 or curStep >= 512 and curStep < 896 or curStep >= 1152 ) and curStep % 8 == 0 then
        zoom = 0.87
    end
    if curStep >= 256 and curStep < 512 or curStep >= 640 and curStep < 769 or curStep >= 928 and curStep < 1153  then
        if curStep % 64 == 0 or curStep % 64 == 24 or curStep % 64 == 32 
        or curStep % 64 == 54 or curStep % 64 == 56 or curStep % 64 == 60 then
         zoom,x = 0.8,0.04
           setShaderProperty("ImageFloat","strength",1.5)
           tweenShader('ImageFloat','strength',0,crochet*0.001,"quadOut")
        elseif curStep % 64 == 8 or curStep % 64 == 40 then
            zoom = 1.1
        elseif curStep % 64 == 16 or curStep % 64 == 48 then
            zoom = 0.85
        end
        if curStep % 8 == 0 then
        set("defaultCamZoom", 0.7 + math.random() * 0.25)
    end

    end
    saltito(278)
    saltito2(312)
    saltito(406)
    saltito2(440)
end
function saltito(s)
     if curStep == s then
         mirror(false,true,"","zoom",0,0.9,0.5,crochet,"cubeIn")
     elseif curStep == s+2 then
          tweenShader('pez','power',0.15,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.15,1,crochet,"cubeOut")
     elseif curStep == s+6 then
          tweenShader('pez','power',0.25,crochet*0.0005,"cubeOut")
         mirror(false,true,"","zoom",0,2.5,0.5,crochet,"cubeOut")
     elseif curStep == s+8 then
          tweenShader('pez','power',0,crochet*0.0005,"cubeIn")
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
     elseif curStep == s+10 then
         bloom(6,0,2,crochet,"cubeOut")
     end

    end
function saltito2(s)
     if curStep == s then
          tweenShader('pez','power',0.25,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.15,1,crochet,"cubeOut")
        mirror(true,true,"angle","angle",0,-5,1,crochet,"cubeOut")
     elseif curStep == s+4 then
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
         mirror(false,true,"","angle",0,5,1,crochet,"cubeOut")
     elseif curStep == s+8 then
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
          tweenShader('pez','power',0,crochet*0.001,"cubeOut")
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
         bloom(6,0,2,crochet,"cubeOut")
     end

    end
