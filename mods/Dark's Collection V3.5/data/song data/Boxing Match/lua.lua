

function createPost()
     
    hudTween(0, crochet, 1, "quadOut")
        set("dad.drawReflection",true)
    set("boyfriend.drawReflection",true)
   --      set("girlfriend.drawReflection",true)
      makeStageSprite('blackBG', '', 0, 0, 1) 
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
     actorScreenCenter('blackBG') 
    setActorScroll(0, 0, 'blackBG') setActorAlpha(0.5, 'blackBG')

    setStageLayer("blackBG",1)
       setStageColorSwap("saturation",0.3)
     setStageColorSwap("brightness",0.4)
    -- setStageColorSwap("hue",1.1)
            initShader("glou", "GlowingBlack")
            setActorShader("blackBG","glou")
             setShaderProperty('glou',"strength",1)
              setShaderProperty('glou',"money",1)
                setShaderProperty('glou',"saturation",0.6)
      fadeCamera("game","black",stepCrochet*0.000001)
     local shaders = {
        {"greyscale", "GreyscaleEffect", {strength = 0.5}},
         {"ImageFloat", "ImageFloat", {strength=0}},
         {"pixel", "MosaicEffect", {strength = 0}},
          {"bloom", "BloomEffect", {contrast = 1.5 , brightness = -0.05,effect = 1,strength = 0.2}},
        
         {"mirror", "BarrelBlurEffect", {zoom=0.8, angle=0, x=0, y=0, Xdirection=0, Ydirection=0.7, dist=0}},
          
      
          {"Sunrays", "Sunrays", {strength = 1}},
        
        {"bars", "bars", {effect = 0,angle1 = 0}},
          {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, Xdirection=0, Ydirection=0, dist=0.025}},
        {"bump", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0,barrel=-0.5, doChroma=false,repeatNormal = true}},
         {"pez", "EyeFishEffect", {power = 0 }},
          {"vignette", "vignette", {strength = 15, size = 0.2}},
     {"ca", "ChromAbEffect", {strength = 0.005}}
     }
    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
     setCamOffset(0,-10000)
           setProperty('', 'centerCamera', true)
        set("undefinedSprite4.y",get("undefinedSprite4.y")+1500)
        set("undefinedSprite5.y",get("undefinedSprite5.y")+1500)
        set("boyfriend.y",get("boyfriend.y")+1500)
        set("dad.y",get("dad.y")+1500)
       -- set("girlfriend",get("gf.y")+1500)
      setCamZoom(1.5)
       tweenCamZoom(0.52,crochet,64,"quadOut")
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
    --  setCamOffset(0,-300)
     tweenShader('bars','effect',0.07,crochet*0.064,"cubeOut")
    tween("undefinedSprite5", {y = get("undefinedSprite5.y")-1500}, crochet*0.064, "cubeOut")
    tween("undefinedSprite4", {y = get("undefinedSprite4.y")-1500}, crochet*0.064, "cubeOut")
    tween("dad", {y = get("dad.y")-1500}, crochet*0.064, "cubeOut")
    tween("boyfriend", {y = get("boyfriend.y")-1500}, crochet*0.064, "cubeOut")
  --  tween("girlfriend", {y = get("girlfriend.y")-1500}, crochet*0.064, "cubeOut")
     tweenCamOffset(0,0,crochet,64,"quadOut")
      fadeCamera("game","black",crochet*0.032,true)
   -- tweenCamZoom(0.45,crochet,64,"quadOut")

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
    setShaderProperty("glou","iTime",time)
    setShaderProperty("Sunrays","iTime",time)
    setShaderProperty("ImageFloat","iTime",time)
end
local angle = {352,368,384,440,448,560,568,608,640,656,664,672,2832,2840,2848,2912,2928,2944,3000,3008,3168,3200,3216,3224,3232}
local angleToggle = 1
function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end
function stepHit()
    for _,step in ipairs(angle) do
        if curStep == step then
            st(true,true,'mirror2','zoom','zoom',1.26,1,2,crochet,"quadOut")
             st(true,true,'bump','angle','angle',-15*angleToggle,0,2,crochet,"quadOut")
            angleToggle = angleToggle * -1
        end
    end
    if curStep == 240  then
        mirror(false,true,"","dist",0,0.2,4,crochet,"cubeIn")
         mirror(false,true,"","zoom",0,1,4,crochet,"cubeIn")
         mirror(false,true,"","Ydirection",0,0,4,crochet,"cubeIn")
        tweenShader('bloom','contrast',5,crochet*0.004,"cubeIn")
         tweenShader('ca','strength',0,crochet*0.004,"cubeIn")
          tweenShader('greyscale','strength',0,crochet*0.004,"cubeIn")
    elseif curStep == 256 then
          setProperty('', 'centerCamera', false)
         hudTween(1, crochet, 4, "quadOut")
                    flashCamera('hud', '#FFFFFF', 0.7)
            mirror(false,true,"","dist",0,0,4,crochet,"cubeOut")
          --  mirror(false,true,"","Ydirection",0,0.7,4,crochet,"cubeOut")
            tweenShader('bloom','contrast',1,crochet*0.004,"cubeOut")
    end
    if curStep == 768 then
        flashCamera('hud', '#FFFFFF', 0.7)
         hudTween(0, crochet, 4, "quadOut")
         mirror(true,true,"zoom","zoom",0.5,1,4,crochet,"backout")
    elseif curStep == 778 or curStep == 804 then
         mirror(true,true,"x","x",0,1,2,crochet,"cubeinout")
    elseif curStep == 786 or curStep == 820 then
         mirror(true,true,"x","x",1,2,2,crochet,"cubeinout")
    elseif curStep == 1008 then
         tweenShader('bars','angle1',360,crochet*0.004,"cubeout")
        tweenShader('bars','effect',0.15,crochet*0.004,"backout")
          tweenShader('bloom','contrast',5,crochet*0.004,"cubeIn")
          tweenShader('greyscale','strength',1,crochet*0.004,"cubeIn")
        mirror(false,true,"","zoom",0,2,2,crochet,"cubeout")
    elseif curStep == 1012 then
         mirror(true,true,"y","y",-2,0,4,crochet,"cubeInOut")
    elseif curStep == 1016 then
         mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
    elseif curStep == 1024 then
         setStageColorSwap("hue",1.1)
        setStageColorSwap("speed",3)
          tweenShader('greyscale','strength',0,crochet*0.001,"quadOut")
                 flashCamera('hud', '#FFFFFF', 0.7)
            tweenShader('bloom','contrast',1,crochet*0.004,"cubeOut")
     end
   if (curStep >= 768 and curStep < 1008 or curStep >= 1024 and curStep < 1555) and (curStep - 768 or curStep - 1024) % 4 == 0 then
    local s = math.floor(((curStep - 768) % 32) / 4)
    local a = curStep % 8
    local props  = {"x","x","x","x","y","y","y","y"}
    local values = {0.1, 0, -0.1, 0, 0.1, 0, -0.1, 0}
    local zooms  = {1.15, 1, 1.2, 1, 1.1, 1, 1.05, 1}
    local eases  = {"quadOut","quadIn","quadOut","quadIn","quadOut","quadIn","quadOut","quadIn"}

    tweenShader('mirror2', props[s+1], values[s+1], crochet * 0.001, eases[s+1])
    tweenShader('mirror2', 'zoom', zooms[s+1], crochet * 0.001, eases[s+1])
    if a == 0 then
        st(true,true,'ImageFloat','strength','strength',1,0,2,crochet,"quadOut")

        st(true,true,'bump','zoom','zoom',0.8,1.007,2,crochet,"quadOut")

        st(true,true,'bump','barrel','barrel',-0.5,0,2,crochet,"quadOut")

        st(true,true,'bump','x','x', 0.007,0,2,crochet,"quadOut")
        end
end
    if curStep >= 256 and curStep < 768 then
        local s = curStep % 64 
         local a = curStep % 128 
        if s == 0 or s == 8 or s == 24 or s == 36 or s == 56 or a == 120 or a == 121 or a == 122 or a == 123 or a == 124  then
        st(true,true,'ImageFloat','strength','strength',1,0,2,crochet,"quadOut")

        st(true,true,'bump','zoom','zoom',0.89,1.007,2,crochet,"quadOut")

        st(true,true,'bump','barrel','barrel',-0.25,0,2,crochet,"quadOut")

        st(true,true,'bump','x','x', 0.007,0,2,crochet,"quadOut")
        end
    end
    parte1(256,true)
     parte1(320,false)
     parte2(384)
     parte2(448)
     parte3(512)
    parte4(512+128)

     parte1(2816,true)
     parte1(2880,false)
     parte2(2944)
     parte2(3008)
     parte3(3072)
end
function parte1(s,xd)
    if xd then
        if curStep == s+8 then
            mirror(false,true,"","zoom",0,0.8,2,crochet,"quadIn")
            tweenShader('pez','power',0.15,crochet*0.002,"quadIn")
        elseif curStep == s+12 then
            mirror(false,true,"","y",0,1,2,crochet,"cubeinout")
        elseif curStep == s+16 then
            tweenShader('bars','effect',0.1,crochet*0.001,"quadOut")
            mirror(false,true,"","zoom",0,1.25,1,crochet,"quadOut")
        
            elseif curStep == s+24 then
                tweenShader('greyscale','strength',1,crochet*0.002,"cubeIn")
                tweenShader('bloom','brightness',-0.2,crochet*0.002,"cubeIn")
                tweenShader('bars','effect',0.2,crochet*0.001,"quadOut")
                mirror(false,true,"","zoom",0,1.5,1,crochet,"quadOut")
            elseif curStep == s+20 then
                mirror(false,true,"","y",0,2,2,crochet,"cubeinout")
        elseif curStep == s+32 then
            bloomBurst(4, 12, "cubeOut")
            tweenShader('greyscale','strength',0,crochet*0.001,"quadOut")
                tweenShader('bloom','brightness',-0.05,crochet*0.001,"quadOut")
            tweenShader('bars','effect',0,crochet*0.002,"quadOut")
            mirror(false,true,"","zoom",0,1,2,crochet,"quadOut")
            tweenShader('pez','power',0,crochet*0.002,"quadOut")
        end
    end
    if curStep == s+56 then
         tweenShader('greyscale','strength',1,crochet*0.002,"cubeIn")
         mirror(false,true,"","zoom",0,2,1,crochet,"quadOut")
        tweenShader('pez','power',0.15,crochet*0.001,"quadOut")
        tweenShader('bump','barrel',-1,crochet*0.002,"cubeIn")
        elseif curStep == s+60 then
             mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
        tweenShader('pez','power',0,crochet*0.001,"cubeIn")
            mirror(true,true,"y","y",-2,0,3,crochet,"cubeinout")
    elseif curStep == s+64 then
         tweenShader('greyscale','strength',0,crochet*0.001,"quadOut")
        tweenShader('bump','barrel',0,crochet*0.002,"quadOut")
        bloomBurst(4, 12, "cubeOut")
    end
end
function parte2(s)

        if curStep == s+8 then
            mirror(false,true,"","zoom",0,0.6,2,crochet,"backin")
            tweenShader('pez','power',0.15,crochet*0.002,"backin")
        elseif curStep == s+16 then
          --  tweenShader('bars','effect',0.1,crochet*0.001,"quadOut")
            mirror(false,true,"","zoom",0,1.25,1,crochet,"quadOut")
        elseif curStep == s+20 then
          --  tweenShader('bars','effect',0.1,crochet*0.001,"quadOut")
            mirror(false,true,"","zoom",0,1,3,crochet,"quadOut")
            elseif curStep == s+32 then
                mirror(true,true,"x","x",0.1,0,1,crochet,"quadOut")
            elseif curStep == s+36 then
                 mirror(true,true,"x","x",-0.1,0,1,crochet,"quadOut")
            elseif curStep == s+56 then
                tweenShader('bump','barrel',-1,crochet*0.002,"cubeIn")
            tweenShader('greyscale','strength',1,crochet*0.002,"cubeIn")
         mirror(false,true,"","zoom",0,2,1,crochet,"quadOut")
        tweenShader('pez','power',0.15,crochet*0.001,"quadOut")
        elseif curStep == s+60 then
             mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
        tweenShader('pez','power',0,crochet*0.001,"cubeIn")
            mirror(true,true,"y","y",-2,0,3,crochet,"cubeinout")
    elseif curStep == s+64 then
         tweenShader('greyscale','strength',0,crochet*0.001,"quadOut")
        tweenShader('bump','barrel',0,crochet*0.002,"quadOut")
        bloomBurst(4, 12, "cubeOut")
    end

end
function parte3(s)

        if curStep == s+8 or curStep == s+100 then
            mirror(false,true,"","zoom",0,0.8,3,crochet,"backinOut")
            tweenShader('pez','power',0.15,crochet*0.003,"backinOut")
        end
        if curStep == s+8 or curStep == s+16 then
             mirror(true,true,"x","x",0.1,0,1,crochet,"quadOut")
            elseif curStep == s+12 then
                 mirror(true,true,"x","x",-0.1,0,1,crochet,"quadOut")   
        elseif curStep == s+24 then
             mirror(true,true,"y","y",-2,0,3,crochet,"cubeinout")
          --  tweenShader('bars','effect',0.1,crochet*0.001,"quadOut")
            mirror(false,true,"","zoom",0,1,2,crochet,"quadIn")
        elseif curStep == s+32 then
           -- tweenShader('mirror2','angle',-15,crochet*0.002,"quadOut")
           tweenShader('bump','barrel',-1,crochet*0.002,"quadOut")
            tweenShader('bars','effect',0.25,crochet*0.002,"quadOut")
            mirror(false,true,"","zoom",0,2,2,crochet,"quadOut")
        elseif curStep == s+40 then
             tweenShader('bump','barrel',0.25,crochet*0.002,"quadIn")
             tweenShader('pez','power',0,crochet*0.002,"quadIn")
           --  mirror(true,true,"x","x",-2,0,3,crochet,"cubeinout")
           -- tweenShader('mirror2','angle',0,crochet*0.002,"quadIn")
            tweenShader('bars','effect',0.1,crochet*0.002,"quadIn")
            mirror(false,true,"","zoom",0,1,2,crochet,"quadIn")
      elseif curStep == s+48 or curStep == s+56 or curStep == s+112 or curStep == s+120 then
           tweenShader('bump','barrel',0,crochet*0.002,"quadOut")
            setShaderProperty('mirror','x',0)

            local normalStep = curStep == s+48 or curStep == s+112
            local ang = normalStep and 15 or -15
            local x1 = normalStep and 0 or 1
            local x2 = normalStep and 1 or 2
            local xa = normalStep and 0.1 or -0.1

            tweenShader('bars','effect',0.35,crochet*0.001,"quadOut")
            st(true,true,'mirror2','angle','angle',ang,0,2,crochet,"quartOut")
            st(true,true,'mirror2','x','x',xa,0,2,crochet,"quartOut")
            tweenShader('pez','power',0.15,crochet*0.001,"quadOut")
            mirror(false,true,"","zoom",0,3,1,crochet,"quadOut")
            mirror(false,true,"","x",x1,x2,2,crochet,"quadOut")
            elseif curStep == s+52 or curStep == s+60 or curStep == s+116 or curStep == s+124 then
             mirror(false,true,"","zoom",0,1,1,crochet,"quadIn")
                if curStep == s+60 or curStep == s+124 then
                     tweenShader('bars','effect',0,crochet*0.001,"quadIn")
                    tweenShader('pez','power',0,crochet*0.001,"quadIn")
                    mirror(false,true,"","angle",0,90,1,crochet,"quadOut")
                end
     
          
    elseif curStep == s+64 or curStep == s+128 then
         
         if curStep == s+64 then
            mirror(false,true,"","zoom",0,0.8,2,crochet,"quadOut")
            mirror(true,true,"angle","angle",-90,15,3,crochet,"quadOut")
         elseif curStep == s+128 then
            mirror(true,true,"zoom","zoom",3,1,2,crochet,"quadOut")
            mirror(true,true,"angle","angle",-90,0,2,crochet,"quadOut")
         end
        bloomBurst(4, 12, "cubeOut")
    elseif curStep == s+76 then
        mirror(false,true,"","angle",0,0,1,crochet,"quadIn")
    elseif curStep == s+80 then
        mirror(false,true,"","zoom",0,0.7,3,crochet,"quadOut")
        mirror(false,true,"","angle",0,-15,3,crochet,"quadOut")
    elseif curStep == s+96 then
        mirror(false,true,"","zoom",0,1,1,crochet,"backout")
        mirror(false,true,"","angle",0,0,2,crochet,"backout")
    end

end
function parte4(s)
    if curStep == s+16 then
        mirror(false,true,"","zoom",0,2,2,crochet,"backout")
    elseif curStep == s+24 then
        mirror(false,true,"","zoom",0,3,2,crochet,"backout")
    elseif curStep == s+32 then
        mirror(false,true,"","zoom",0,1,2,crochet,"backout")
    elseif curStep == s+44 then
        mirror(false,true,"","zoom",0,0.8,3,crochet,"cubeinout")
    elseif curStep == s+56 then
        
        st(true,true,'mirror2','y','y', -2,0,4,crochet,"cubeinout")
        mirror(false,true,"","zoom",0,0.5,2,crochet,"cubein")
    elseif curStep == s+64 then
        tweenShader('mirror2','dist',-1,crochet*0.016,"expoin")
        bloomBurst(4, 12, "cubeOut")
         mirror(false,true,"","zoom",0,1,2,crochet,"backout")
    elseif curStep == s+96 then
         tweenShader('bars','effect',0.35,crochet*0.004,"quadOut")
            tweenShader('pez','power',0.2,crochet*0.004,"quadOut")
        mirror(false,true,"","zoom",0,3,4,crochet,"quadOut")
         mirror(false,true,"","angle",0,90,4,crochet,"quadOut")
    elseif curStep == s+112 then
         mirror(false,true,"","zoom",0,0,4,crochet,"cubeIn")
        mirror(false,true,"","angle",0,180,4,crochet,"cubeIn")
        -- tweenShader('mirror2','y',1,crochet*0.002,"cubeout")
         tweenShader('bars','effect',0,crochet*0.004,"cubeIn")
         tweenShader('bars','angle1',90,crochet*0.004,"cubeIn")
         tweenShader('pez','power',0,crochet*0.004,"cubeIn")
        tweenShader('bloom','contrast',25,crochet*0.004,"cubeIn")
     elseif curStep == s+120 then
        mirror(true,true,"y","y",2,0,5,crochet,"cubeInOut")
     elseif curStep == s+128 then
         mirror(false,true,"","zoom",0,1,4,crochet,"cubeout")
        mirror(false,true,"","angle",0,0,0.0000001,crochet,"cubeout")
         tweenShader('mirror2','dist',0.1,crochet*0.002,"cubeout")
         tweenShader('bloom','contrast',1,crochet*0.002,"cubeout")
    end
end
