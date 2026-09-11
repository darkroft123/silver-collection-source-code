

function createPost()
    
         set("camHUD.alpha", 0)
              tween("camHUD", {alpha = 1}, crochet * 0.032,"cubeIn")
        makeStageSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.35, 'blackBG')
   
      fadeCamera("game","black",stepCrochet*0.000001)
    hudTween(0, crochet, 1, "quadOut")
    initShader("ruleta","SpiralNoiseMania")
    setActorShader("undefinedSprite0","ruleta") 
    setShaderProperty("ruleta","strength",0.5)
    setShaderProperty("ruleta","color",-0.07)
    setShaderProperty("ruleta","rotationDir",-1)
    setShaderProperty("ruleta","offsetX",-0.3)
    setShaderProperty("ruleta","offsetY",0.3)
        set("dad.drawReflection",true)
    set("boyfriend.drawReflection",true)
         set("girlfriend.drawReflection",true)
                 setProperty('', 'centerCamera', true)

        set("dad.reflectionYOffset",-150)
    set("boyfriend.reflectionYOffset",220)
 set("girlfriend.reflectionYOffset",-90)

       set("dad.reflectionAlpha",0.65)
    set("boyfriend.reflectionAlpha",0.65)
 set("girlfriend.reflectionAlpha",0.65)
     local shaders = {
        {"greyscale", "GreyscaleEffect", {strength = 1}},
         {"ImageFloat", "ImageFloat", {strength=0}},
         {"pixel", "MosaicEffect", {strength = 10}},
           {"color", "coloreffect", {money = 0}},--0.45 naranja 0.85 cyan azul0.0.97 moradito 0.7 verde
          {"bloom", "BloomEffect", {contrast = 1 , brightness = -0.05,effect = 1,strength = 0.2}},
         {"mirror3", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, Xdirection=0, Ydirection=0, dist=0}},
         {"mirror", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, Xdirection=0, Ydirection=0, dist=0}},
         {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, Xdirection=0, Ydirection=0, dist=0}},
          {"bump", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0,barrel=0, doChroma=false}},
        {"blur", "zoomblur", {focusPower = 0, posX = -2}},
          {"Sunrays", "Sunrays", {strength = 1}},
        {"vcrchroma", "vcrchroma", {strength = 1,speed = 1.2}},
        {"pez", "EyeFishEffect", {power = 0 }},
        {"bars", "bars", {effect = 0}}
     }
    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end

       --    setProperty('', 'centerCamera', true)

      setCamZoom(1.5)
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
      setCamOffset(0,800)
     tweenCamOffset(0,0,crochet,64,"quadOut")
      fadeCamera("game","black",crochet*0.032,true)
    tweenCamZoom(0.45,crochet,64,"quadOut")
     tweenShader("pixel","strength",0,crochet*0.064,"cubeOut")
   -- tweenShader("greyscale", "strength", 0, crochet * 0.032, "quadIn")
end
function bloomBurst(s, t, ease)

    setShaderProperty('bloom', 'strength', s)
    tweenShader('bloom', 'strength', 0.2, stepCrochet * 0.001 * t, ease)
end
qloco = true
time = 0
function update(elapsed)
      time = time + elapsed
    setShaderProperty("vcrchroma","iTime",time)
    setShaderProperty("Sunrays","iTime",time)
    setShaderProperty("ImageFloat","iTime",time)
    setShaderProperty("ruleta","iTime",time*4)
 setShaderProperty("color","uTime",time*1.49)
end
function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end

function bump(lol, bloomMode, dur3, dur4)

    dur3 = dur3 or 3
    dur4 = dur4 or 4

    local bloomValue = 2.5

    if bloomMode == "2" then
        bloomValue = 1

    elseif bloomMode == "128" then
        local block = math.floor((curStep - 256) / 128)
        bloomValue = (block % 2 == 0) and 5 or 15

    elseif bloomMode == "64" then
        local block = math.floor((curStep - 512) / 64)
        bloomValue = (block % 2 == 0) and 5 or 15

    elseif bloomMode == "fixed15" then
        bloomValue = 15
    end

    bloomBurst(bloomValue, 12, "quadOut")

    if lol then
        st(true,true,'greyscale','strength','strength',
            0,1,dur3,crochet,"quadOut")
    end

    st(true,true,'ImageFloat','strength','strength',
        1.5,0,dur4,crochet,"quadOut")

    st(true,true,'bump','zoom','zoom',
        0.8,1.025,dur3,crochet,"quadOut")

    st(true,true,'bump','barrel','barrel',
        -1,0,dur3,crochet,"quadOut")

    st(true,true,'bump','x','x',
        0.015,0,dur3,crochet,"quadOut")
end


moneySteps = {
    [1664] = {0.7, 0.85},
    [1696] = {0.85, 0.97},
    [1728] = {-0.03, 0.45},
    [1760] = {0.45, 0.55}
}


function stepHit()
    if curStep == 248 then
        triggerEvent('screen shake',(stepCrochet*0.012)..',0.01')
          mirror(false,true,"","zoom",0,1.5,1,crochet,"quadOut")
        mirror(false,true,"","angle",0,15,1,crochet,"quadOut")
           tweenShader("mirror2","dist",-0.25,crochet*0.001,"quadOut")
          tweenShader("bloom","brightness",1,crochet*0.002,"quadIn")
          tweenShader("bloom","strength",15,crochet*0.002,"quadIn")
           tweenCamOffset(-150,150,crochet,4,"cubeInOut")
            tweenCameraZoom(0.6,crochet*0.004,"cubeOut")
    elseif curStep == 252 then
           tweenShader("mirror2","dist",-0.5,crochet*0.001,"quadIn")
    elseif curStep == 256 then
         
         setProperty('', 'centerCamera', false)
             tweenShader("bloom","strength",0,crochet*0.002,"quadOut")
         st(true,true,'greyscale','strength','strength',0.5,1,4,crochet,"quadOut")
          tweenShader("bloom","brightness",-0.05,crochet*0.002,"quadOut")
         mirror(true,true,"zoom","zoom",0.7,1,2,crochet,"quadOut")
        mirror(true,true,"angle","angle",-15,0,2,crochet,"quadOut")
         tweenShader("mirror2","dist",0,crochet*0.002,"quadOut")
    elseif curStep == 376 or curStep == 568  or curStep == 696 or curStep == 776 or curStep == 856 or curStep == 1048
    or curStep == 1208 or curStep == 2200 or curStep == 2328 or curStep == 2616  then
         tweenCameraZoom(0.6,crochet*0.004,"cubeInOut")
        tweenCamOffset(300,150,crochet,4,"cubeInOut")
    elseif curStep == 472 or curStep == 2008 then
          mirror(false,true,"","zoom",0,1.5,2,crochet,"quadIn")
    elseif curStep == 480 or curStep == 2016 then
        tweenCamOffset(0,0,crochet,8,"cubeInout")
             tweenActorColor("dad",255,255,255,0,0,0,crochet*0.004,"cubeIn")
                tweenActorColor("boyfriend",255,255,255,0,0,0,crochet*0.004,"cubeIn")
                   tweenActorColor("girlfriend",255,255,255,0,0,0,crochet*0.004,"cubeIn")
       -- coloresActor("dad",0,4,"cubeIn")
        -- coloresActor("boyfriend",0,4,"cubeIn")
        --  coloresActor("girlfriend",0,4,"cubeIn")
         tweenShader("pixel","strength",70,crochet*0.004,"expoIn")
          tweenShader("mirror2","dist",-0.5,crochet*0.004,"expoIn")
           mirror(false,true,"","angle",0,180,4,crochet,"expoIn")
        triggerEvent('screen shake',(stepCrochet*0.032)..',0.01')
    elseif curStep == 496 or curStep == 2032 then
        tweenShader("pixel","strength",0,crochet*0.004,"expoOut")
         tweenShader("mirror2","dist",0,crochet*0.003,"expoOut")
           mirror(false,true,"","angle",0,360,4,crochet,"expoOut")
    elseif curStep == 504 or curStep == 2040 then
        tweenActorColor("dad",0,0,0,255,255,255,crochet*0.002,"cubeIn")
        tweenActorColor("boyfriend",0,0,0,255,255,255,crochet*0.002,"cubeIn")
         tweenActorColor("girlfriend",0,0,0,255,255,255,crochet*0.002,"cubeIn")
     

        mirror(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
    elseif curStep == 512 or curStep == 2048 then
         hudTween(1, crochet, 4, "quadOut")
         tweenCameraZoom(0.45,crochet*0.004,"cubeOut")
         if curStep == 512 then
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
         end
         if curStep == 2048 then
        setActorAlpha(0.5, 'blackBG')
         setShaderProperty("color","money",1.1)
        end
         bloomBurst(15, 8, "quadOut")
          tweenShader("greyscale","strength",0,crochet*0.002,"quadOut")
    end
    if curStep == 608  or curStep == 2208 then
  st(true,true,'mirror3','angle','angle',0,-180,4,crochet,"expoIn")
          tweenShader("pez","power",0.35,crochet*0.004,"expoOut")
         mirror(false,true,"","zoom",0,3,4,crochet,"expoOut")
    elseif curStep == 624 or curStep == 2224 then
         tweenShader("mirror3","angle",-360,crochet*0.004,"expoOut")
    elseif curStep == 632 or curStep == 664 or curStep == 808 or curStep == 2072 
     or curStep == 2232 then
        mirror(false,true,"","zoom",0,1,2,crochet,"expoIn")
    elseif curStep == 636  or curStep == 2236 then
         tweenShader("pez","power",0,crochet*0.001,"cubeIn")
    elseif curStep == 640 or curStep == 2048 then
        tweenShader("blur","focusPower",2,crochet*0.004,"expoIn")
        st(true,true,'mirror2','x','x',0,-1,4,crochet,"expoIn")
        mirror(false,true,"","zoom",0,1.25,1,crochet,"expoOut")
        mirror(true,true,"angle","angle",0,15,4,crochet,"expoIn")
    elseif curStep == 656 or curStep == 2064 then
        tweenShader("blur","focusPower",0,crochet*0.002,"cubeOut")
        tweenShader("mirror2","x",-2,crochet*0.002,"cubeOut")
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
    end
    if curStep == 720 or curStep == 758 or curStep == 1064 or curStep == 1424
    or curStep == 1444 or curStep == 1452 or curStep == 2128 then
        st(true,true,'mirror2','angle','angle',45,0,4,crochet,"expoOut")
     elseif curStep == 752 or curStep == 764 or curStep == 1080 or curStep == 1440
     or curStep == 1448 or curStep == 2080 or curStep == 2136 then
         st(true,true,'mirror2','angle','angle',-45,0,4,crochet,"expoOut")
     end
     if curStep == 784 then
         tweenShader("blur","focusPower",2,crochet*0.004,"expoIn")
          tweenShader("mirror2","x",-3,crochet*0.004,"expoIn")
        mirror(false,true,"","zoom",0,1.25,2,crochet,"cubeOut")
    elseif curStep == 800 then
        tweenShader("blur","focusPower",0,crochet*0.002,"cubeOut")
        tweenShader("mirror2","x",-4,crochet*0.002,"cubeOut")
    elseif curStep == 1008 then
        mirror(false,true,"","angle",0,-180,4,crochet,"expoIn")
    elseif curStep == 1024 then
         tweenCameraZoom(0.5,crochet*0.004,"cubeOut")
        mirror(false,true,"","angle",0,-360,2,crochet,"cubeOut")
    elseif curStep == 1056 or curStep == 1408 or curStep == 2080 or curStep == 2144 then
           tweenShader("mirror2","dist",-0.5,crochet*0.002,"cubeOut")
        mirror(false,true,"","zoom",0,2,2,crochet,"cubeOut")
         mirror(true,true,"angle","angle",0,15,2,crochet,"cubeOut")
          mirror(false,true,"","x",0,0.1,2,crochet,"cubeOut")
    elseif curStep == 1068 or curStep == 1420 or curStep == 2092 or curStep == 2156 then
         mirror(false,true,"","angle",0,0,1,crochet,"expoIn")
          mirror(false,true,"","x",0,0,1,crochet,"expoIn")
    elseif curStep == 1072 or curStep == 1424 or curStep == 2096 or curStep == 2160 then
          mirror(false,true,"","angle",0,-15,2,crochet,"cubeOut")
          mirror(false,true,"","x",0,-0.1,2,crochet,"cubeOut")
    end
    if curStep == 640 or curStep == 736  or curStep == 1024 or curStep == 1152 or curStep == 1280 or curStep == 1408 
    or curStep == 2304 or curStep == 2544 or curStep == 2672  then
        setCamOffset(-300,150)
    elseif curStep == 920  or curStep == 1016 or curStep == 1280 or curStep == 1464 or curStep == 2104 or curStep == 2168 then
     tweenCamOffset(-300,100,crochet,4,"cubeInOut")
    elseif curStep == 832 or curStep == 944 or curStep == 1344 or curStep == 2064  or curStep == 2128 or curStep == 2680 then
         setCamOffset(300,150)
    elseif curStep == 664 or  curStep == 752 or  curStep == 1256 or  curStep == 1520 or curStep == 2360 then
              tweenCameraZoom(0.45,crochet*0.004,"cubeInOut")
         tweenCamOffset(0,0,crochet,4,"cubeInOut")
     elseif curStep == 2552 or curStep == 2688  then
            hudTween(0, crochet, 4, "quadOut")
         tweenCamOffset(0,100,crochet,4,"cubeInOut")
    elseif curStep == 2048 then
        tweenCamOffset(-300,150,crochet,4,"cubeInOut")
            tweenCameraZoom(0.6,crochet*0.004,"cubeOut")
    end
    if curStep == 976 or curStep == 1280 or curStep == 2424 then
    tweenCameraZoom(0.65,crochet*0.004,"cubeInOut")
    end
    if curStep == 1080 or curStep == 1432 or curStep == 2104 or curStep == 2168 then
           tweenShader("mirror2","dist",0,crochet*0.002,"expoIn")
        mirror(false,true,"","zoom",0,1,2,crochet,"expoIn")
         mirror(false,true,"","angle",0,0,2,crochet,"expoIn")
          mirror(false,true,"","x",0,0,2,crochet,"expoIn")
    elseif curStep == 1248 then
         tweenShader("greyscale","strength",1,crochet*0.002,"cubeOut")
        tweenShader("pixel","strength",40,crochet*0.002,"cubeOut")
         mirror(false,true,"","zoom",0,2,2,crochet,"cubeOut")
    elseif curStep == 1272 then
                 tweenShader("greyscale","strength",0,crochet*0.002,"cubeIn")
        tweenShader("pixel","strength",0,crochet*0.002,"cubeIn")
         mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
    elseif curStep == 1504 then
            tweenCamZoom(1.2,crochet,8,"expoIn")
            tweenShader("bloom","strength",15,crochet*0.008,"expoIn")
        tweenShader("greyscale","strength",1,crochet*0.004,"cubeOut")
         hudTween(0, crochet, 8, "cubeIn")
    elseif curStep == 1536 then
       
        tweenCamZoom(0.45,crochet,16,"expoOut")
        bump(true, "fixed15")
    elseif curStep == 1760 then

        tweenCamZoom(1.5,crochet,8,"expoIn")
    elseif curStep == 1792 then
     bump(true, "fixed15") 
      st(true,true,'color','money','money',
            0,
            0,
            4,crochet,"quadOut"
        )
    elseif curStep == 2544 or curStep == 2736 then
                  tweenShader("pez","power",1,crochet*0.004,"cubeOut")
        tweenShader("pixel","strength",50,crochet*0.004,"cubeOut")
    elseif curStep == 2552 or curStep == 2744 then
         tweenShader("mirror3","zoom",2,crochet*0.002,"cubeIn")
          tweenShader("mirror3","angle",90,crochet*0.002,"cubeIn")

    elseif curStep == 2560 or curStep == 2752 then
        triggerEvent('screen shake',(stepCrochet*0.256)..',0.015')
            tweenShader("pez","power",0,stepCrochet*0.000001,"cubeOut")
        tweenShader("pixel","strength",0,crochet*0.002,"cubeOut")
         st(true,true,'mirror3','angle','angle',
            -90,
            0,
            2,crochet,"cubeOut"
        )
         
        if curStep == 2560 then
              setActorLayer('blackBG', getActorLayer('girlfriend')-1)
        tweenShader("mirror3","zoom",0.6,crochet*0.004,"expoIn")
        end
    elseif curStep == 2576 or curStep == 2816 then
        bump(false, "fixed15") 
         tweenShader("mirror3","zoom",1,crochet*0.002,"cubeOut")
    end
      if curStep == 2808 then
        tweenShader("mirror3","zoom",0.6,crochet*0.002,"expoIn")
      elseif curStep == 2816 then
         setShaderProperty("color","money",0.7)
         tweenShader("pixel","strength",1,crochet*0.004,"cubeOut")
         tweenShader("mirror3","zoom",1,crochet*0.004,"cubeOut")
      bump(false, "fixed15") 
      elseif curStp == 2832 then
         fadeCamera("game","black",stepCrochet*0.024,false)
        end
   if moneySteps[curStep] then
        bloomBurst(5, 12, "cubeOut")

        st(true,true,'greyscale','strength','strength',0,1,4,crochet,"cubeOut")
        st(true,true,'bump','zoom','zoom',0.87,1.025,4,crochet,"cubeOut")
        st(true,true,'bump','barrel','barrel',-1,0,4,crochet,"cubeOut")
        st(true,true,'color','money','money',
            moneySteps[curStep][1],
            moneySteps[curStep][2],
            4,crochet,"cubeOut"
        )
    end

    if curStep == 256 or curStep == 296 or curStep == 320 or curStep == 356 or curStep == 360
    or curStep == 376 or curStep == 384 or curStep == 424 or curStep == 448 or curStep == 1832
    or curStep == 1856 or curStep == 1892 or curStep == 1896 or curStep == 1912 or curStep == 1920
    or curStep == 1960 or curStep == 1984 or curStep == 2800 then

    if curStep == 384 then
        bump(true, "fixed15") 
    elseif curStep == 972 or curStep == 1012 or curStep == 1504
     or curStep == 2508  or curStep == 2548  then
          bump(false) 
    else
        bump(true) 
    end
end
    if curStep >= 2304 and curStep < 2816  then
        if curStep % 32 == 0 then
            tweenShader("blur","focusPower",2,crochet*0.004,"expoIn")
            st(true,true,'mirror2','x','x',0,-1,4,crochet,"expoIn")
            mirror(true,true,"angle","angle",0,15,4,crochet,"expoIn")
        elseif curStep % 32 == 16 then
            tweenShader("blur","focusPower",0,crochet*0.002,"cubeOut")
            tweenShader("mirror2","x",-2,crochet*0.002,"cubeOut")
            mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
        end
    end
       if ({
            [736]=1,[748]=1,[752]=1,
            [992]=1,[1004]=1,
            [1248]=1,[1260]=1,[1264]=1,
            [2272]=1,[2284]=1,[2288]=1,
            [2528]=1,[2540]=1
        })[curStep] then
            qloco = false
            bump(false)

        elseif ({
            [768]=1,[1008]=1,[1280]=1,
            [2304]=1,[2544]=1
        })[curStep] then
            qloco = true
        end

    if curStep >= 512 and curStep < 1488 or curStep >= 2048 and curStep < 2560 then
        local s = curStep % 128
        local a = curStep % 64

        local bloomMode = nil

        if s == 0 then
            bloomMode = "fixed15"
        end

      
        if s == 32 or s == 40 or s == 48 then
            bump(false, bloomMode)
        end

        if qloco and (s == 100 or s == 104 or s == 112 or s == 120) then
            bump(false, bloomMode)
        end

        if a == 0 or a == 16 then
            bump(false, bloomMode)
        end
    end

if curStep >= 2560 and curStep < 2784 then
    bloomMode = (curStep % 64 == 0) and "fixed15" or "2"

    local is8 =
        ((curStep >= 2560 and curStep < 2688) or (curStep >= 2720 and curStep < 2752))
        and curStep % 8 == 0

    local is4 =
        ((curStep >= 2688 and curStep < 2720) or (curStep >= 2752 and curStep < 2784))
        and curStep % 4 == 0

    if is8 or is4 then
        local dur = is8 and 2 or 1
        bump(false, bloomMode, dur, dur)
    end
end


end
