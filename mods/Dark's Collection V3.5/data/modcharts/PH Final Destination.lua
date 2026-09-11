local m, ts
function hud(s,step,c,ease)
    tween("healthBar",{alpha = s},step*0.001*c,ease)
    tween("healthBarBG",{alpha = s},step*0.001*c,ease)
    tween("iconP1",{alpha = s},step*0.001*c,ease)
    tween("iconP2",{alpha = s},step*0.001*c,ease)
    tween("scoreTxt",{alpha = s},step*0.001*c,ease)
    tween("timeBar",{alpha = s},step*0.001*c,ease)
    tween("ratingText",{alpha = s},step*0.001*c,ease)
end
function createPost()
     hud(0, crochet, 1, 'cubeOut')
     makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.2, 'blackBG')
    setActorLayer('blackBG', getActorLayer('girlfriend'))
    
    local shaders = { 
        {"greyscale", "GreyscaleEffect", {strength = 1}},  
        {"ImageFloat", "ImageFloat", {strength=0}},
       -- {"color", "ColorOverrideEffect", {red = 2.5 ,blue = 1 , green = 1.25}},
        
        {"disco", "DiscoOverride", {brightness = 1,enableRainbow = 0}},-- 2,0.8
        {"Sunrays", "Sunrays", {strength=2, brightness=1}},
        {"jitter", "JitterGlitchDS", {gAmnt = 0.15, scale = 15 , chaos = 0,speed = 1 , opacity = 0}},-- 0 , 15 , 0.8
        {"distorcion", "DistortionEffect", {size = 0}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = false}}, 
        {"mirror", "BarrelBlurEffect", {zoom = 3, angle = -180, x = 0, y = 0, barrel = 0,Ydirection = 0,Xdirection = 0, doChroma = true}},
        {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0,Ydirection = 0,Xdirection = 0, doChroma = true}},
        {"vignette", "vignette", {strength = 15,size = 1}},
        {"bloom", "BloomEffect", {contrast = 0,brightness = -0.05,effect = 5}},
    }   

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
    -- setCameraShader('hud', "bump")
    -- setCameraShader('hud', "ImageFloat")
     
    setStageColorSwap("hue",0.42)
     setStageColorSwap("saturation",0.3)
     setStageColorSwap("brightness",0.5)
        set("camHUD.alpha",0)
    m  = mirror
    ts = tweenShader
end
perlinX,perlinY,perlinSpeed,perlinXRange,perlinYRange,time = 0,0,1.5,0.06,0.06,0
sxm,bf = false,false
function update(elapsed)
   
    time = time + elapsed
    setShaderProperty("Sunrays", "iTime", time)
    setShaderProperty("jitter", "iTime", time)
    setShaderProperty("distorcion", "iTime", time)

    setShaderProperty("disco", "iTime", time/3)
     setShaderProperty("ImageFloat", "iTime", time)

    zoom = lerp(zoom, 1, elapsed * 6)
    setShaderProperty("bump", "zoom", zoom)
    x = lerp(x, 0, elapsed * 6)
    angle = lerp(angle,0,elapsed*10)
    setShaderProperty("mirror2", "angle", angle)
    local r1, r2 = math.random(), math.random()
    perlinX = perlinX + elapsed * r1 * perlinSpeed
    perlinY = perlinY + elapsed * r2 * perlinSpeed

    local perlinNoiseX = (perlin(perlinX, 0, 0) - 0.5) * perlinXRange
    local perlinNoiseY = (perlin(0, perlinY, 0) - 0.5) * perlinYRange

    setShaderProperty("bump", "x", perlinNoiseX+x)
    setShaderProperty("bump", "y", perlinNoiseY)

    if sxm then
        set("defaultCamZoom", 0.75) 
        set("camFollow.x", 800)
        set("camFollow.y", 770)
    elseif bf then
               set("defaultCamZoom", 1) 
        set("camFollow.x", get("boyfriend.x") + 390)
        set("camFollow.y", get("boyfriend.y") + 350)
    end
end

function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShader('mirror',value2,valor2, speed*0.001*s,ease)
    end
end
function st(set,tween,shader,value,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value,valor2, speed*0.001*s,ease)
    end
end
function startSong()
     tween("camHUD",{alpha = 1},crochet*0.008)
    m(false,true,"","zoom",0,1,24,crochet,"cubeOut")
    m(false,true,"","angle",0,0,28,crochet,"cubeOut")
    ts("bloom", "contrast",1, crochet * 0.004)
    ts("greyscale", "strength",0, crochet * 0.028,"cubeIn")
    ts("vignette", "size",0.3, crochet * 0.028)
end
function stepHit()
    if curStep % 16 == 0 then
        set("defaultCamZoom", math.random() * 0.15 + 0.55)
    end

    if curStep == 112 then
        m(false, true, "", "zoom", 0, 3, 2, crochet, "cubeIn")
    elseif curStep == 120 or curStep == 1464 then
        ts("greyscale", "strength", 0, crochet * 0.002, "cubeIn")
        ts("bloom", "contrast", 15, crochet * 0.002, "cubeIn")
        m(false, true, "", "zoom", 0, 0.9, 2, crochet, "cubeIn")
    elseif curStep == 128 then
        hud(1, crochet, 4, 'cubeOut')
        ts("bloom", "contrast", 1, crochet * 0.002, "quadOut")
        m(false, true, "", "zoom", 0, 1, 2, crochet, "cubeOut")
    elseif curStep == 1472 then
        ts("bloom", "contrast", 1, crochet * 0.002, "quadOut")
        m(false, true, "", "zoom", 0, 1, 2, crochet, "cubeOut")
    end

    if curStep == 348 then
        ts("jitter", "gAmnt",0.4, crochet * 0.004,"cubeIn")
        m(false,true,"","zoom",0,1.25,1,crochet,"cubeIn")
    elseif curStep == 356 then
        m(false,true,"","zoom",0,2.7,1,crochet,"cubeIn")
    elseif curStep == 364 then
        m(false,true,"","zoom",0,3.5,1,crochet,"cubeIn")
    elseif curStep == 368 then
        ts("mirror2", "x",-2, crochet * 0.004,"cubeInOut")
    elseif curStep == 376 then
         ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
        ts("jitter", "opacity",0, crochet * 0.002,"cubeIn")
        ts("jitter", "gAmnt",0.15, crochet * 0.002,"cubeIn")
         m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
           ts("vignette", "size",0.3, crochet * 0.002,"cubeIn")
    elseif curStep == 384 then
        hud(1, crochet, 4, 'cubeOut')
        bf = false         setProperty('', 'cameraSpeed', 1)
        ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    end
    
    if curStep == 1516 then
         m(false,true,"","zoom",0,1.15,1,crochet,"cubeIn")
         m(false,true,"","angle",0,-25,1,crochet,"cubeIn")
    elseif curStep == 1520 or curStep == 1528 then
        zoom = 0.87
    elseif curStep == 1524 then
         m(false,true,"","zoom",0,1.5,1,crochet,"cubeIn")
         m(false,true,"","angle",0,25,1,crochet,"cubeIn")
    elseif curStep == 1532 then
        m(false,true,"","zoom",0,0.9,1,crochet,"cubeIn")
         m(false,true,"","angle",0,0,1,crochet,"cubeIn")
    elseif curStep == 1656 or curStep == 1848 then
         ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
         if curStep == 1656 then
         m(false,true,"","zoom",0,2,2,crochet,"cubeIn")
         end
    elseif curStep == 1664 or curStep == 1856 then
       ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
    elseif curStep == 1672 then
        m(false,true,"","zoom",0,0.87,2,crochet,"cubeIn")
    elseif curStep == 1680 then
          m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        elseif curStep == 1688 then
        m(false,true,"","zoom",0,1.15,2,crochet,"cubeIn")
            elseif curStep == 1704 then
        m(false,true,"","zoom",0,1.5,2,crochet,"cubeIn")
         m(false,true,"","angle",0,-25,2,crochet,"cubeIn")
            elseif curStep == 1720 then
                 m(false,true,"","zoom",0,1,2,crochet,"cubeIn")
         m(false,true,"","angle",0,0,2,crochet,"cubeIn")
            elseif curStep == 1812 or curStep == 1844 then
                  m(false,true,"","zoom",0,1.5,1,crochet,"cubeIn")
                           ts("jitter", "opacity",1, crochet * 0.001,"cubeIn")
        ts("jitter", "gAmnt",0.35, crochet * 0.001,"cubeIn")
            elseif curStep == 1820 or curStep == 1852 then
                         ts("jitter", "opacity",0, crochet * 0.001,"cubeIn")
        ts("jitter", "gAmnt",0.15, crochet * 0.001,"cubeIn")
              m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    end
    if curStep == 2881 then
         m(false,true,"","angle",0,-180,2,crochet,"cubeIn")
    elseif curStep == 2888 then
         m(false,true,"","angle",0,-360,2,crochet,"cubeOut")
         m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
        ts("greyscale", "strength", 0, crochet * 0.002, "cubeIn")
        ts("bloom", "contrast", 15, crochet * 0.002, "cubeIn")
    elseif curStep == 2896 then
        zoom = 0.8
         ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
         m(false,true,"","zoom",0,1.5,64,crochet,"")
    elseif curStep == 2960 then
        ts("bloom", "contrast",0, crochet * 0.012,"cubeIn")
    end

    if (
        (curStep >= 128  and curStep < 640)  or
        (curStep >= 896  and curStep < 1120) or
        (curStep >= 1280 and curStep < 1408) or
        (curStep >= 1728 and curStep < 1792) or
        (curStep >= 1856 and curStep < 2096) or
        (curStep >= 2368 and curStep < 2480) or
        (curStep >= 2496 and curStep < 2608) or
        (curStep >= 2624 and curStep < 2752)
    )
    and ({[0]=1,[20]=1,[28]=1})[curStep % 32]
    then
        zoom, x = 0.875, 0.04
        st(true, true, 'ImageFloat', 'strength', 1.2, 1, 1, crochet, "quadOut")
    end


    if curStep >= 1600 and curStep < 1728 and curStep % 16 == 0 then
        zoom = 0.875
    elseif ((curStep >= 1792 and curStep < 1816) or (curStep >= 1824 and curStep < 1840)) 
    and curStep % 4 == 0 then
        zoom = 0.875
    elseif ((curStep >= 1816 and curStep < 1824) or (curStep >= 1840 and curStep < 1856)) 
    and curStep % 2 == 0 then
        zoom = 0.9
    end

    parte1(224,false)parte2(400)parte3(640)parte4(1200,false)
    parte1(992,true)
     
   parte2(1872)parte3(2112)parte1(2464,true)parte4(2672,true)
     
end
function parte1(s,lol)
    if curStep == s then
         hud(0, crochet, 4, 'cubeIn')
         ts("greyscale", "strength",1, crochet * 0.004,"cubeIn")
         ts("vignette", "size",0.5, crochet * 0.004,"cubeIn")
    elseif curStep == s+8 then
        ts("jitter", "opacity",1, crochet * 0.002,"cubeIn")
        ts("jitter", "gAmnt",0.35, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,2,2,crochet,"cubeIn")
    elseif curStep == s+16 then
         ts("mirror2", "y",-1, crochet * 0.004,"cubeOut")
    elseif curStep == s+24 then
         ts("jitter", "gAmnt",0.2, crochet * 0.002,"cubeIn")
          ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
     elseif curStep == s+26 then
         ts("mirror2", "x",0.3, crochet * 0.0015,"cubeIn")
         ts("greyscale", "strength",0, crochet * 0.0015,"cubeIn")
    elseif curStep == s+32 then
        sxm = true
            setProperty('', 'cameraSpeed', 3)
         ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
         m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
         ts("mirror2", "y",0, crochet * 0.000001,"cubeOut")
         ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
    elseif curStep == s+42 then
         ts("jitter", "opacity",0, crochet * 0.0015,"cubeIn")
         ts("greyscale", "strength",1, crochet * 0.004,"cubeIn")
         ts("mirror2", "x",-0.3, crochet * 0.0015,"cubeIn")
    elseif curStep == s+48 then
              ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
          setStageColorSwap("hue",0)
         st(true, true, 'greyscale', 'strength', 0, 1, 4, crochet, "cubeIn")
    elseif curStep == s+58 then
        ts("jitter", "opacity",0, crochet * 0.0015,"cubeIn")
        ts("mirror2", "x",0, crochet * 0.0015,"cubeIn")
        ts("mirror2", "y",-0.3, crochet * 0.0015,"cubeIn")
    elseif curStep == s+64 then
              ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
          setStageColorSwap("hue",0.2)
         st(true, true, 'greyscale', 'strength', 0, 1, 4, crochet, "cubeIn")
    elseif curStep == s+72 then
          mirror(false,true,"","zoom",0,2,2,crochet,"cubeIn")
        ts("mirror2", "y",0, crochet * 0.002,"cubeIn")
          mirror(true,true,"angle","angle",0,180,2,crochet,"cubeIn")
                ts("jitter", "opacity",0, crochet * 0.002,"cubeIn")
     elseif curStep == s+80 then
            ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
          setStageColorSwap("hue",0.7)
         st(true, true, 'greyscale', 'strength', 0, 1, 4, crochet, "cubeIn")
          m(true,true,"angle","angle",-180,0,4,crochet,"cubeOut")
     elseif curStep == s+88 then
         ts("jitter", "opacity",0, crochet * 0.002,"cubeIn")
         m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
     elseif curStep == s+96 then
        setStageColorSwap("hue",0.42)
        sxm,bf = false,true
           -- setProperty('', 'cameraSpeed', 1)
        if lol == false then
           
        ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
        end
        ts("greyscale", "strength",0, crochet * 0.001,"cubeOut")
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    end

    if lol == true then
        if curStep == s+120 then
        ts("greyscale", "strength",1, crochet * 0.002,"cubeIn")
        elseif curStep == s+136 then
            m(false,true,"","zoom",0,3,2,crochet,"cubeIn")
        elseif curStep == s+144 then
          hud(0, crochet, 4, 'cubeIn')
          m(true,true,"angle","angle",0,-180,2,crochet,"cubeIn")
    elseif curStep == s+152 then
        m(false,true,"","angle",0,-360,2,crochet,"cubeOut")
        ts("vignette", "size",0.5, crochet * 0.002,"cubeIn")
         ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
    elseif curStep == s+160 then
        bf = false
        ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
          ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        end
    end
end
function parte2(s)
    if curStep == s+12 then
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeIn")
    elseif curStep == s+16 then
        zoom = 0.875
    elseif curStep == s+20 then
        m(false,true,"","zoom",0,0.9,1,crochet,"cubeIn")
    elseif curStep == s+24 then
        ts("greyscale", "strength",1, crochet * 0.0005,"cubeIn")
        m(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
    elseif curStep == s+26 then
         m(false,true,"","zoom",0,3,0.5,crochet,"cubeIn")
    elseif curStep == s+28 then
        zoom = 0.875
        ts("greyscale", "strength",0, crochet * 0.0025,"cubeIn")
         m(false,true,"","zoom",0,1.5,2.5,crochet,"cubeIn")
    elseif curStep == s+40 then
        ts("jitter", "opacity",1, crochet * 0.001,"cubeOut")
    elseif curStep == s+44 then
        ts("jitter", "opacity",0, crochet * 0.001,"cubeIn")
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == s+88 then
         st(true, true, 'mirror2', 'x', 0, 0.8, 2, crochet, "cubeIn")
    elseif curStep == s+96 then
        setStageColorSwap("hue",0.7)
        ts("jitter", "opacity",0.5, crochet * 0.001,"cubeOut")
         m(false,true,"","zoom",0,1.15,0.5,crochet,"cubeOut")
    elseif curStep == s+98 then
        ts("mirror2", "x",-0.8, crochet * 0.0005,"cubeIn")
    elseif curStep == s+102 then
        ts("mirror2", "x",0, crochet * 0.0005,"cubeIn")
        ts("mirror2", "y",-0.2, crochet * 0.0005,"cubeIn")
    elseif curStep == s+106 then
        ts("mirror2", "y",1, crochet * 0.0005,"cubeIn")
    elseif curStep == s+108 then
         m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == s+110 then
        ts("mirror2", "y",0, crochet * 0.0005,"cubeIn")
    elseif curStep == s+112 then
        ts("jitter", "opacity",0, crochet * 0.001,"cubeOut")
         setStageColorSwap("hue",0.42)
    elseif curStep == s+168 then
         m(false,true,"","zoom",0,2.7,2,crochet,"cubeIn")
    elseif curStep == s+184 then
         m(false,true,"","zoom",0,1,6,crochet,"cubeIn")
    elseif curStep == s+216 then
        m(false,true,"","zoom",0,3,2,crochet,"cubeIn")
    elseif curStep == s+224 then
          hud(0, crochet, 4, 'cubeIn')
          ts("jitter", "opacity",1, crochet * 0.001,"cubeOut")
        ts("jitter", "gAmnt",0.4, crochet * 0.002,"cubeOut")
        m(false,true,"","angle",0,-180,2,crochet,"cubeIn")
    elseif curStep == s+232 then
            m(false,true,"","angle",0,-360,2,crochet,"cubeOut")
        ts("jitter", "gAmnt",0.15, crochet * 0.001,"cubeIn")
         ts("jitter", "opacity",0, crochet * 0.001,"cubeIn")
        ts("vignette", "size",0.5, crochet * 0.002,"cubeIn")
         ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
    elseif curStep == s+240 then
    ts("distorcion", "size",0.015, crochet * 0.001,"cubeOut")
          ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
         setShaderProperty("disco","enableRainbow",1)
             setActorAlpha(0.5, 'blackBG')
                             setShaderProperty("Sunrays","brightness",2.5)
        setShaderProperty("disco","brightness",1.2) 
            setProperty('', 'cameraSpeed', 2)
    end
end
function parte3(s)
    if curStep >= s and curStep < s+128 then
        local m = curStep % 16
        if m == 0 or m == 8 then
            angle, zoom = (m == 0 and -25 or 25), 0.825
        end
        if curStep % 64 == 60 then
            angle, zoom = 25, 0.825
        end
    end

    if curStep >= s+128 and curStep < s+240 then
        local m = curStep % 32
        if m == 0 or m == 16 then
            angle, zoom = -25, 0.825
        elseif m == 8 or m == 22 or m == 28 then
            angle, zoom = 25, 0.825
        end
    end

    if curStep == s+48 then
                 setProperty('', 'cameraSpeed', 100)
                 sxm = true
        setShaderProperty("mirror","zoom",1.5) 
    elseif curStep == s+56 then
        sxm,bf = false,true
        setShaderProperty("mirror","zoom",0.3) 
     elseif curStep == s+60 then
        sxm,bf = true,false
        setShaderProperty("mirror","zoom",5) 
      elseif curStep == s+64 or curStep == s+128 then
        setShaderProperty("mirror","zoom",1) 
        if curStep == s+64 then
        sxm = false
        end
        if curStep == s+128 then
            bf = false
        end
         setProperty('', 'cameraSpeed', 2)
      elseif curStep == s+112 then
         bf = true  setProperty('', 'cameraSpeed', 100)
        setShaderProperty("mirror","zoom",2) 
    elseif curStep == s+120 then
         sxm,bf = true,false
        setShaderProperty("mirror","zoom",1.15)
    elseif curStep == s+124 then
        sxm,bf = false,true
        setShaderProperty("mirror","zoom",3) 
    end
    if curStep == s+156 then
         ts("jitter", "opacity",1, crochet * 0.001,"cubeIn")
        ts("jitter", "gAmnt",0.175, crochet * 0.001,"cubeIn")
        m(false,true,"","zoom",0,2,1,crochet,"cubeIn")
    elseif curStep == s+168 then
         ts("jitter", "gAmnt",0.15, crochet * 0.002,"cubeIn")
          ts("jitter", "opacity",0, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,1,2,crochet,"cubeIn")
    elseif curStep == s+236 then
         m(false,true,"","zoom",0,3,1,crochet,"cubeIn")
    elseif curStep == s+240 then
         m(true,true,"angle","angle",0,-180,2,crochet,"cubeIn")
    elseif curStep == s+248 then
         m(false,true,"","angle",0,-360,2,crochet,"cubeOut")
        ts("vignette", "size",0.3, crochet * 0.002,"cubeIn")
        ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
      elseif curStep == s+256 then
         hud(1, crochet, 4, 'cubeOut')
          ts("distorcion", "size",0, crochet * 0.001,"cubeOut")
          ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
         setShaderProperty("disco","enableRainbow",0)
        setShaderProperty("disco","brightness",1)
                setShaderProperty("Sunrays","brightness",1)
            setActorAlpha(0.2, 'blackBG')    setProperty('', 'cameraSpeed', 1)
    end
end
function parte4(s,a)
    if curStep == s+8 then
        ts("jitter", "opacity",0, crochet * 0.002,"cubeIn")

    elseif curStep == s+48 then
        tweenStageColorSwap("hue",0.1,crochet*0.004,"cubeIn")
        ts("jitter", "opacity",0.5, crochet * 0.004,"cubeIn")
        ts("greyscale", "strength",0, crochet * 0.004,"cubeIn")
        m(false,true,"","zoom",0,2,4,crochet,"cubeIn")

    elseif curStep == s+64 then
        zoom = 0.875 
        st(true, true, 'mirror2', 'y', 0, 2, 4, crochet, "cubeInOut")

    elseif curStep == s+72 then
        ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
        m(false,true,"","zoom",0,1.25,2,crochet,"cubeIn")
        m(true,true,"angle","angle",0,25,2,crochet,"cubeIn")
        ts("vignette", "size",0.3, crochet * 0.002,"cubeIn")

    elseif curStep == s+80 then
        if a then
             setStageColorSwap("hue",1.1)
        end
        ts("bloom", "contrast",1, crochet * 0.002,"quadOut")
    elseif  curStep == s+84
        or curStep == s+116
        or curStep == s+148
        or curStep == s+180 then

        m(false,true,"","angle",0,-25,3,crochet,"cubeIn")

    elseif curStep == s+88 then
        m(false,true,"","zoom",0,2.5,2,crochet,"cubeIn")
    elseif curStep == s+100
        or curStep == s+132
        or curStep == s+164
        or curStep == s+196 then
            if a and curStep == s+196 then
                 m(false,true,"","angle",0,0,3,crochet,"cubeIn")
            else
                 m(false,true,"","angle",0,25,3,crochet,"cubeIn")
            end

    elseif curStep == s+104 then
        m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")

    elseif curStep == s+124 then
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeIn")

    elseif curStep == s+132 then
        m(false,true,"","zoom",0,0.5,3,crochet,"cubeIn")
    elseif curStep == s+152 then
        m(false,true,"","zoom",0,3,2,crochet,"cubeIn")

    elseif curStep == s+168 then
        m(false,true,"","zoom",0,1.25,2,crochet,"cubeIn")

    elseif curStep == s+184 then
        m(false,true,"","zoom",0,0.3,2,crochet,"cubeIn")

    elseif curStep == s+200 then
        if a then
            m(false,true,"","zoom",0,1.15,2,crochet,"cubeIn")
        else 
            ts("bloom", "contrast",15, crochet * 0.002,"cubeIn")
            m(false,true,"","zoom",0,1,2,crochet,"cubeIn")
        end
    elseif curStep == s+204 then
        ts("greyscale","strength",1, crochet * 0.001,"cubeIn")
    elseif curStep == s+208 then
        setStageColorSwap("hue",0.42)
        ts("jitter","opacity",0, crochet * 0.001,"cubeOut")
        m(false,true,"","angle",0,0,2,crochet,"cubeOut")
        ts("bloom","contrast",1, crochet * 0.002,"quadOut")

    end

    if curStep >= s+80 and curStep < s+208 then
        if curStep % 16 == 0 then
            zoom = 0.875
        end
    end
end

