local sprites = {
    {'espadas','Songs IMGS/campeones/espadas', 155,-1200,1.35,"game"},-- -123
     {'logo','Songs IMGS/campeones/logo', 100,-150,1.5,"game"},-- -123
     {'torre1','Songs IMGS/campeones/back', 1500,20,0.65,"hud"},--0
      {'torre2','Songs IMGS/campeones/front', 1500,20,0.65,"hud"},--250
         {'espada','Songs IMGS/campeones/espada', -500,230,1.5,"hud"},--250
         {'espada2','Songs IMGS/campeones/espada2', 1300,50,1.9,"hud"},--250
        {'destruido','Songs IMGS/campeones/BLACK-FRONT', -1800,0,0.65,"hud"},--250
        {'roblox','Songs IMGS/campeones/RBLX', -200,-250,1,"other",false,{255,0,0}},--250
             {'flecas','Songs IMGS/campeones/arrowsup', -330,-1700,1,"other"},--250
         {'bf','Songs IMGS/campeones/bf', -1000,1000,1.2,"game",false,{0, 0, 0}},--250
   
}
local textos = {
    {'dos','DOS', -1500, 0, 400,"game","black"},
     {'tres','TRES', -50, 135, 400,"game","#ffffff"},
}
local bgColor = '#000000'
function createPost()
    hudTween(0, crochet, 1, "cubeOut")
      local shaders = { 
        {"fire", "Fire", {strength = 1}},
         {"greyscale", "GreyscaleEffect", {strength = 0.5}},
           {"color", "coloreffect", {money = 0}},--0.45 naranja 0.85 cyan azul0.0.97 moradito 0.7 verde
        {"spin", "SpinGearMania", {strength=0,zoom = 0.53}},
         {"strip", "StripBeatsMania", {strength=0}},
          {"sangre", "NewBlood", {strength=0,hue = 0.95,brillo = 3}},
        {"bars2", "bars", {effect = 0.25,angle1 = -5,effect2 = 0,barsStyle = 1,color = 0}},
      {"bloom", "BloomEffect", {contrast = 0, brightness = -0.2,effect = 1,strength = 0}},
      {"mirror", "BarrelBlurEffect", {zoom = 5, angle = 0, x = 0, y = 0, barrel = 0,warp = 0, doChroma = true}},
        {"speedlines", "speedlines", {transparency=1}},
      {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = false}},
       {"Sunrays", "Sunrays", {strength=10}},
      {"bars", "bars", {effect = 0,effect2 = 0, angle1 = 0 , angle2 = 0}},
      {"ca", "ChromAbEffect", {strength=0.02,strengthY = 0}},
      {"jitter", "JitterGlitchDS", {gAmnt=0.15, scale=1000, chaos=5, speed=1,opacity = 1}},
       {"ImageFloat", "ImageFloat", {strength=0}},
      {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
        {"ruido", "ManiaOscilSound", {strength = 0,w =0.25,amp = 0.25}},
       {"vignette", "vignette", {strength=15,size = 0.1}},
       {"distorcion", "DistortionEffect", {size = 0}},
      {"pez", "EyeFishEffect", {power = 1 }}
  }

      for _, shader in ipairs(shaders) do
          local name, effect, properties = shader[1], shader[2], shader[3]
          initShader(name, effect)
        if name ~= "spin" and name ~= "strip" and name ~= "sangre" and name ~= "distorcion" then
            setCameraShader('game', name)
        end
         if name == "ImageFloat" or name == "ca" or name == "jitter" or name == "bump" or name == "distorcion" then
            setCameraShader('hud', name)
         elseif name == "pez" then
            setCameraShader('other', name)
        end


          for prop, value in pairs(properties) do
              setShaderProperty(name, prop, value)
          end
      end
         -- setProperty('', 'centerCamera', true)
          
    makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), bgColor)
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0, 'blackBG')
              set("dad.drawReflection",true)
    set("boyfriend.drawReflection",true)
      set("girlfriend.drawReflection",true)
         
     --   set("dad.reflectionYOffset",get("dad.y")+300)
    --set("boyfriend.reflectionYOffset",get("boyfriend.y")+230)
   -- set("girlfriend.reflectionYOffset",get("girlfriend.y")+260)

      for _, sprite in ipairs(sprites) do
   
        if sprite[7] == true then
            makeSprite(sprite[1], sprite[2], sprite[3], sprite[4], sprite[5])
        else
            makePerspectiveSprite(sprite[1], sprite[2], sprite[3], sprite[4], sprite[5])
        end

        setObjectCamera(sprite[1], sprite[6])
        setActorScroll(0,0,sprite[1])

        if sprite[6] == "hud" then
            setActorLayer(sprite[1], layershit)
        end

        if sprite[1] == "logo" or sprite[1] == "destruido" or sprite[1] == "roblox" then
            setActorAlpha(0, sprite[1])
        end
        if sprite[1] == "roblox" then
            set(sprite[1]..".z",5000)
        elseif sprite[1] == "flecas" then
            setActorScaleXY(0.6,2,sprite[1])
            setActorFlipY(true,sprite[1])
        end
         if sprite[8] ~= nil then
            local r = sprite[8][1] or 0
            local g = sprite[8][2] or 0
            local b = sprite[8][3] or 0
            setActorColor(sprite[1], r, g, b)
        end
    end

     for _, text in ipairs(textos) do
        makePerspectiveText(text[1], text[2], text[3], text[4], text[5])
        setCamera(text[1], text[6])
        setActorScroll(0, 0,text[1])
        setActorFont(text[1], "Letric.otf")
              setActorTextColor(text[1], text[7])
               if text[1] == "tres" then
            set(text[1]..".angleY",-90)
        end
       -- set(text[1]..".alpha",0)
    end

  end
  function setBlackShader(name)

    setActorShader("blackBG", name)
end
function updateBG()
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), bgColor)
end

  local perlinX,perlinY ,time = 0, 0, 0
local perlinSpeed,perlinXRange,perlinYRange = 0, 0.075, 0.075

local ovalSpeed = 4
local radiusX = 0
local radiusY = 0
local caRadiusX = 0
local caRadiusY = 0
  function update(elapsed)
    time = time + elapsed
    setShaderProperty("speedlines","iTime",time)
    setShaderProperty("spin","iTime",time)
    setShaderProperty("Sunrays","iTime",time)
    setShaderProperty("strip","iTime",time*2)
      setShaderProperty("color","uTime",time*6)
    setShaderProperty("sangre","iTime",time*2)
     setShaderProperty("ImageFloat","iTime",time)
   setShaderProperty("jitter","iTime",time)
    setShaderProperty("ruido","iTime",time)
      setShaderProperty("fire","iTime",time)
         setShaderProperty("distorcion","iTime",time)
    
       local t = time * ovalSpeed

    local ovalX = math.cos(t) * radiusX
    local ovalY = math.sin(t) * radiusY


    setShaderProperty("ca", "strength", math.cos(t) * caRadiusX)
    setShaderProperty("ca", "strengthY", math.sin(t) * caRadiusY)
    if caRadiusX == 0 and caRadiusY == 0 then
        setShaderProperty("ca", "strength", 0)
        setShaderProperty("ca", "strengthY", 0)
    end

    x = lerp(x, 0, elapsed * 8)
    y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle,0,elapsed*8)
    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed
    local perlinOffsetX = (-0.5 + perlin(perlinX, 0, 0)) * perlinXRange
    local perlinOffsetY = (-0.5 + perlin(0, perlinY, 0)) * perlinYRange
    setShaderProperty('bump', 'x', x + perlinOffsetX)
    setShaderProperty('bump', 'y', y + perlinOffsetY)

    zespada = lerp(zespada, 0, elapsed * 8)
     set('espadas.z', zespada)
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
function bloomBurst(s, t, ease)

    setShaderProperty('bloom', 'strength', s)
    tweenShader('bloom', 'strength', 0.2, stepCrochet * 0.001 * t, ease)
end
function startSong()

      tweenShader('mirror', 'zoom', 1, crochet * 0.064,"cubeout")
       tweenShader('ca', 'strength', 0, crochet * 0.064,"linear")
        tweenShader('greyscale', 'strength', 0, crochet * 0.064,"cubein")
   tweenShader('jitter', 'opacity', 0, crochet * 0.064,"cubein")
         tweenShader('bloom', 'contrast', 1, crochet * 0.096,"cubeout")
end

function stepHit()
    if curStep == 240 then
        bloomBurst(4, 4, "cubeOut")
         tweenShader('Sunrays', 'strength', 2, crochet * 0.004,"cubeIn")
          tweenShader('pez', 'power', 0.2, crochet * 0.002,"cubeout")
       mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,-15,2,crochet,"cubeOut")
    elseif curStep == 248 then
          tweenShader('pez', 'power', 0, crochet * 0.002,"cubeIn")
       mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
        mirror(false,true,"","angle",0,0,2,crochet,"cubeIn")
                tweenShader('vignette', 'size', 0.3, crochet * 0.002,"cubeIn")
    elseif curStep == 256 then
         caRadiusX,caRadiusY= 0.007, 0.007
          tweenShader('Sunrays', 'strength', 0, crochet * 0.008,"quadOut")
           st(true,true,'bloom','brightness','brightness',1,-0.1,8,crochet,"quadOut")
    elseif curStep == 296 then
         caRadiusX,caRadiusY= 0, 0
    end
    if curStep == 304 or curStep == 432 then
      mirror(false,true,"","zoom",0,0.7,4,crochet,"cubeIn")
        tweenShader('bars', 'effect', 0.1, crochet * 0.004,"cubeIn")
    elseif curStep == 320 or curStep == 448 then
         tweenShader('Sunrays', 'strength', 2, crochet * 0.004,"cubeOut")
          tweenShader('bars', 'effect', 0.2, crochet * 0.004,"cubeOut")
    elseif curStep == 368 or curStep == 496 then
           tweenShader('Sunrays', 'strength', 0, crochet * 0.004,"cubeIn")
        mirror(false,true,"","zoom",0,1,4,crochet,"cubeIn")
        tweenShader('bars', 'effect', 0, crochet * 0.004,"cubeIn")
    elseif curStep == 384 then
          st(true,true,'Sunrays','strength','strength',5,0,8,crochet,"quadOut")
         bloomBurst(4, 4, "cubeOut")
    end
    if curStep >= 256 and curStep < 768 or curStep >= 896 and curStep < 1280 then
        local s = curStep % 64
        local a = curStep % 128
        if s == 0 or s == 40 or s == 52 or a == 120 or a == 124  then
                st(true,true,'ImageFloat','strength','strength',0.5,0,2,crochet,"quadOut")

            st(true,true,'bump','zoom','zoom',0.93,1,2,crochet,"quadOut")
            st(true,true,'bump','x','x',0.007,0,2,crochet,"quadOut")
        end
    end
    parte0(512)
   
    parteroblox(512+256)
    parte1(896)
    parte2(1024)--1280
       parteufff(1280)--1280
       parteufff2(1536)
end
function parte0(s)
     local a = curStep 
    if a == s then
        mirror(false,true,"","zoom",0,1.1,2,crochet,"cubeOut")
        mirror(true,true,"angle","angle",5,-10,2,crochet,"cubeOut")
          st(true,true,'mirror2','barrel', 'barrel', -2, 0,2,crochet,"cubeOut")
    elseif a == s+8 or a == s+24 or a == s+40 then
        mirror(false,true,"","zoom",0,1,2,crochet,"cubein")
        mirror(false,true,"","angle",0,0,2,crochet,"cubein")
         tweenShader('mirror2', 'x', 0, crochet * 0.002,"cubein")
    elseif a == s+16 then
        st(true,true,'mirror2','x', 'x', 0, -1,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,15,2,crochet,"cubeOut")
    elseif a == s+32 then
         mirror(false,true,"","angle",0,-45,2,crochet,"cubeOut")
    elseif a == s+48 then
          st(true,true,'mirror2','y', 'y', -2, 0,4,crochet,"cubein")
          mirror(false,true,"","zoom",0,1.75,2,crochet,"cubeOut")
         mirror(false,true,"","angle",0,90,2,crochet,"cubeOut")
    elseif a == s+56 then
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
    elseif a == s+64 then
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
    elseif a == s+72 then
        mirror(false,true,"","zoom",0,0.9,2,crochet,"cubeIn")
    elseif a == s+80 then
        mirror(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
    elseif a == s+88 then
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
    elseif a == s+96  then
         tweenShader('pez', 'power', 0.2, crochet * 0.001,"cubeOut")
         mirror(true,true,"angle","angle",25,0,2,crochet,"cubeOut")
        st(true,true,'mirror2','x', 'x', 0, -0.5,2,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1.2,1,crochet,"cubeOut")
    elseif a == s+104  then
         mirror(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
        st(true,true,'mirror2','x', 'x', -0.5, -1,2,crochet,"cubeOut")
    elseif a == s+112  then
          mirror(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
        st(true,true,'mirror2','x', 'x', -1, -1.5,2,crochet,"cubeOut")
    elseif a == s+120 then
         st(true,true,'mirror2','x', 'x', -1.5, -2,2,crochet,"cubeOut")
        
              tweenShader('pez', 'power', 0, crochet * 0.002,"cubeIn")
        elseif a == s+128 then
            setShaderProperty('greyscale', 'strength', 1)
             st(true,true,'ca','strength','strength',0,0.1,2,crochet,"quadOut")
             mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
              mirror(true,true,"angle","angle",-180,0,3,crochet,"cubeOut")
             tweenShader('pez', 'power', 0.2, crochet * 0.001,"cubeOut")
             tweenShader('mirror2', 'barrel', -1, crochet * 0.001,"cubeOut")
        elseif a == s+132 or a == s+196 then
             tweenShader('mirror2', 'barrel', -0.1, crochet * 0.001,"cubeIn")
             mirror(false,true,"","zoom",0,2.5,1,crochet,"cubeIn")
        elseif a == s+136 or a == s+200 then
             tweenShader('mirror2', 'barrel',0, crochet * 0.002,"cubeIn")
                mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
                if a == s+136 then
             st(true,true,'ca','strength','strength',0,0,1,crochet,"quadOut")
                end
        elseif a == s+144 or a == s+208 then
             caRadiusX,caRadiusY,ovalSpeed= 0.012, 0.012,10
                                     triggerEvent('screen shake',(stepCrochet*0.032)..',0.02')
             setShaderProperty('speedlines', 'transparency', 0)
            bloomBurst(4, 4, "cubeOut")
              setShaderProperty('greyscale', 'strength', 0)
              st(true,true,'Sunrays','strength','strength',5,1,2,crochet,"quadOut")
             tweenShader('pez', 'power', 0, crochet * 0.00001,"cubeOut")
            st(true,true,'mirror2','barrel','barrel',-1,0,2,crochet,"quadOut")
        elseif a == s+184 then
             mirror(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
        elseif a == s+192 then
            setShaderProperty('speedlines', 'transparency', 1)
        
             caRadiusX,caRadiusY,ovalSpeed= 0, 0,10
             mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
              mirror(true,true,"angle","angle",180,0,3,crochet,"cubeOut")
             tweenShader('pez', 'power', 0.2, crochet * 0.001,"cubeOut")
             tweenShader('mirror2', 'barrel', -1, crochet * 0.001,"cubeOut")
        elseif a == s+224 then
            tweenShader('bars', 'effect',0.55, crochet * 0.008,"expoIn")
        elseif a == s+240 then
              bgColor = '#FFFFFF'
        updateBG()
            tween("blackBG",{alpha = 1},crochet* 0.004,"cubeIn")
                mirror(false,true,"","zoom",0,3,4,crochet,"cubeIn")
              tweenShader('pez', 'power', 0.35, crochet * 0.002,"cubeOut")
              tween("roblox",{z = 1000,angle = -180},crochet* 0.004,"cubeIn")
               tween("roblox",{x = -100,y = -300},crochet* 0.002,"cubeOut")
        elseif a == s+244 then
            set("roblox.alpha",1)
        elseif a == s+248 then
            tweenShader('pez', 'power', 0.5, crochet * 0.002,"cubeIn")
             tween("roblox",{x = -336, y = -185},crochet* 0.002,"cubeIn")
              mirror(false,true,"","angle",0,180,3,crochet,"cubeIn")
        elseif a == s+256 then
             setShaderProperty('speedlines', 'transparency', 1)
             caRadiusX,caRadiusY,ovalSpeed= 0, 0,10
    end
    if a >= s+240 and a < s+256 then
        
        if a % 4 == 0 then
            setActorColor("roblox",255,0,0)
            
            if a < s+248 then
                setShaderProperty('greyscale', 'strength', 1)
            end
            
        elseif a % 4 == 2 then
            setActorColor("roblox",255,255,255)
            
            if a < s+248 then
                setShaderProperty('greyscale', 'strength', 0)
            end
        end
    end
end
function parteroblox(s)
     local a = curStep 
        if a == s then
             setShaderProperty('pez', 'power', 0.2)
            tweenShader('pez', 'power', 0, crochet * 0.002,"cubeOut")
             setShaderProperty('fire', 'strength', 0)
              setShaderProperty('distorcion', 'size', 0.07)
                        tweenShader('bars', 'effect',0, crochet * 0.00000001,"cubeOut")
                         mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
            setActorColor("blackBG",0,0,0)
            tweenActorColor("roblox",255,0,0,255,255,255,crochet*0.001,"cubeOut")
             setShaderProperty('ruido', 'strength', 1)
             tween("espada2",{x = 800},crochet* 0.004,"cubeOut")
             tween("espada2",{angle = 25},crochet* 0.002,"quadout")
             tween("roblox",{z = 2000,x = -310},crochet* 0.002,"cubeOut")
                          tween("roblox",{angle = -360},crochet* 0.004,"cubeOut")
        elseif a == s+8 then
            tween("espada2",{angle = -25},crochet* 0.002,"quadIn")
             tween("roblox",{z = 1000,x = -310},crochet* 0.002,"cubeIn")
            elseif a == s+16 then
                 tween("espada2",{x = 1800,angle = 45},crochet* 0.004,"cubeOut")
                tween("roblox",{angle=-450},crochet*0.00388,"expoin")
            tween("roblox",{["scale.x"]=7.5,x = -250,y=-150},crochet*0.002,"cubeOut")
        elseif a == s+24 then
        tween("roblox",{["scale.y"]=7.5},crochet*0.002,"cubeOut")
        tween("roblox",{y=-300},crochet*0.0018,"cubeIn")
         tweenShader('pez', 'power', 0.05, crochet * 0.002,"cubeIn")
        elseif a == s+32 then
            
            setCameraShader("other","jitter")
             tweenShader('jitter', 'opacity', 1, crochet * 0.00001,"cubeOut")
             tweenShader('jitter', 'scale', 22, crochet * 0.00001,"cubeOut")
             tweenShader('jitter', 'gAmnt', 0.055, crochet * 0.00001,"cubeOut")
            set("roblox.x",-400)
            set("roblox.y",-170)
             set("roblox.angle",45)
                    tween("roblox",{angle=-90},crochet*0.004,"cubeOut")
        elseif curStep == s+33 then
                 set("roblox.x",-300)
            set("roblox.y",-70)
        elseif curStep == s+34 then
                 set("roblox.x",-200)
            set("roblox.y",-70)
        elseif curStep == s+35 then
            set("roblox.y",-250)
            elseif curStep == s+36 then
                 set("roblox.x",-350)
            set("roblox.y",-100)
          elseif curStep == s+38 then
                 set("roblox.x",-450)
            set("roblox.y",-550)
             tween("roblox",{y=-450,x = -550},crochet*0.00045)
        elseif curStep == s+40 then
             set("roblox.x",-200)
            set("roblox.y",-400)
            tween("roblox",{y=-150},crochet*0.00045,"cubeIn")
        elseif curStep == s+42 then
            set("roblox.y",80)
             tween("roblox",{y=150},crochet*0.00095,"cubeIn")
        elseif curStep == s+44 then
              set("roblox.x",-450)
        elseif curStep == s+46 then
                set("roblox.y",-350)
        elseif curStep == s+48 then
             setCameraShader('other', "bloom")
            tween("roblox",{angle=-45,y=-400,x = -200},crochet*0.002,"quadout")
            tween("flecas",{y=1500},crochet*0.004,"quadIn") 
        elseif curStep == s+56 then
             tweenShader('bloom', 'brightness',5, crochet * 0.002, "cubein")
            tween("roblox",{angle=0,y = 250},crochet*0.002,"cubein")
        elseif curStep == s+64 then
            set("roblox.alpha",0)
              set("blackBG.alpha",0)
                            setShaderProperty('distorcion', 'size', 0)
             setShaderProperty('ruido', 'strength', 0)
                    removeCameraShader('other', "jitter")
                     removeCameraShader('other', "bloom")
             tweenShader('bloom', 'brightness',0, crochet * 0.002, "quadout")
              tweenShader('bars', 'effect',0.1, crochet * 0.002, "quadout")
        end
end
function parte1(s)
    local a = curStep 
    if a == s then
        set("dos.x",-1000)
        set("dos.y",135)
        tween("dos",{x = -250,angle = 55},crochet* 0.001,"quadout")

         tweenShader('Sunrays', 'strength', 1, crochet * 0.002,"cubeOut")
        mirror(true,true,"x","x",-0.1,0,2,crochet,"cubeOut")
          st(true,true,'mirror2','barrel', 'barrel', -2, 0,2,crochet,"cubeOut")
    elseif a == s+4 or a == s+12 then
        local posX = (a == s+12) and 2000 or -1000
        tween("dos", {x = posX}, crochet * 0.0009, "cubeIn")

    elseif a == s+8 then
              set("dos.x",2000)
              set("dos.angle",0)
        tween("dos",{x = 400,angle = -55},crochet* 0.001,"quadout")
        mirror(true,true,"x","x",0.1,0,2,crochet,"cubeOut")
     elseif a == s+16 then
         mirror(true,true,"angle","angle",25,0,2,crochet,"cubeOut")
           mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
           
         st(true,true,'mirror2','y', 'y', 0, 2,4,crochet,"cubeIn")
     elseif a == s+24 then
          mirror(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
           mirror(false,true,"","zoom",0,1,2,crochet,"cubeIn")
     elseif a == s+32 then
         mirror(true,true,"angle","angle",25,0,2,crochet,"cubeOut")
     elseif a == s+56 then
        tweenShader('bars', 'effect', 0.15, crochet * 0.002,"cubeIn")
          mirror(false,true,"","zoom",0,0.8,1.5,crochet,"cubeOut")
     elseif a == s+62 then
         mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
     elseif a == s+64 then
        mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeOut")

         st(true,true,'bars','effect', 'effect', 0.1, 0.15,2,crochet,"cubeOut")
        elseif a == s+68 then
         mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
        elseif a == s+72 then
            mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
            mirror(false,true,"","angle",0,-15,1,crochet,"cubeOut")
            elseif a == s+76 then
            mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeIn")
             mirror(false,true,"","angle",0,0,1,crochet,"cubeIn")
        elseif a == s+80 then
            mirror(false,true,"","zoom",0,1.05,1,crochet,"cubeOut")
            mirror(false,true,"","angle",0,15,1,crochet,"cubeOut")
        elseif a == s+84 then
                mirror(false,true,"","zoom",0,1.15,1,crochet,"cubeIn")
                mirror(false,true,"","angle",0,0,1,crochet,"cubeIn")
        elseif a == s+88 then
                 
         st(true,true,'mirror2','x', 'x', 0, -1,2,crochet,"cubeIn")
             mirror(false,true,"","zoom",0,2,2,crochet,"cubeOut")
        elseif a == s+92 then
           mirror(false,true,"","angle",0,-10,1,crochet,"cubeIn")
        elseif a == s+96 then
            mirror(false,true,"","angle",0,-25,2,crochet,"cubeOut")
         st(true,true,'mirror2','x', 'x', -1, -2,2,crochet,"cubeOut")
             mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        elseif a == s+104 or a == s+116 or a == s+120 or a == s+124 then
    local v1 = (a == s+120 or a == s+124) and 0.05 or 0.1
    local v2 = (a == s+120 and 0.1) or (a == s+124 and 0) or 0.15

    st(true,true,'bars','effect','effect', v1, v2, 2, crochet,"cubeOut")
         elseif a == s+108 then
           mirror(false,true,"","angle",0,-15,1,crochet,"cubeIn")
            elseif a == s+112 then
              
                mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
             --   mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
    end
end
function parte2(s)
     local a = curStep 
     if a == s-16 then
        set("logo.y",-150)
        set("logo.alpha",0)
         set("logo.angleY",0)
        tween("logo",{y = 0,alpha = 1},crochet* 0.004,"cubeIn")
     end
    if a == s or a == s+16 then
        if a == s then
            set("dos.angle",0)
            set("dos.x",2000)
             tween("dos",{x = 450},crochet* 0.001,"cubeOut")
            tween("logo",{angleY = 90},crochet* 0.002,"cubeIn")
              tweenShader('pez', 'power', 0.2, crochet * 0.002,"cubeOut")
            elseif a == s+16 then
                  set("logo.angleY",-90)
        tween("logo",{angleY = 0},crochet* 0.004,"cubeOut")
        end
        st(true,true,'Sunrays','strength', 'strength', 3, 0,2,crochet,"cubeIn")

         mirror(false,true,"","angle",0,-15,2,crochet,"cubeOut")
            mirror(true,true,"x","x",-0.1,0,2,crochet,"cubeOut")
    elseif a == s+4 then
         tween("dos",{x = -1500},crochet* 0.001,"cubeIn")
    elseif a == s+8 then
         st(true,true,'Sunrays','strength', 'strength', 3, 0,2,crochet,"cubeIn")
        mirror(false,true,"","angle",0,15,2,crochet,"cubeOut")
            mirror(true,true,"x","x",0.1,0,2,crochet,"cubeOut")
         set("tres.angleY",-90)
         tween("tres",{angleY = -180},crochet* 0.001,"cubeOut")
    elseif a == s+12 then
         tween("tres",{angleY =- 270},crochet* 0.001,"cubeIn")
    elseif a == s+24 then

         st(true,true,'Sunrays','strength', 'strength', 3, 1,2,crochet,"cubeIn")
       mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
         mirror(true,true,"angle","angle",-15,0,1,crochet,"cubeOut")
            mirror(true,true,"x","x",0.25,0.1,1,crochet,"cubeIn")
    elseif a == s+28 then
         mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
         mirror(false,true,"","x",0,0,2,crochet,"cubeOut")
    elseif a == s+32 then
         mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
          mirror(false,true,"","angle",0,-180,2,crochet,"cubeIn")
    elseif a == s+40  then
         tweenShader('pez', 'power', 0.5, crochet * 0.002,"cubeOut")
          mirror(true,true,"angle","angle",180,-25,4,crochet,"cubeOut")
    elseif a == s+48 then
           tweenShader('pez', 'power', 0, crochet * 0.004,"cubeIn")
         st(true,true,'mirror2','x', 'x', 0, -1,4,crochet,"cubeIn")
       mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
    elseif a == s+52 then
          mirror(false,true,"","zoom",0,1,3,crochet,"cubeIn")
    elseif a == s+64 then
         st(true,true,'mirror2','x', 'x', -1, -2,3,crochet,"cubeOut")
    --elseif a == s+80 then
           mirror(true,true,"angle","angle",15,0,2,crochet,"cubeOut")
    elseif a == s+80 then
        mirror(false,true,"","zoom",0,0.95,1,crochet,"cubeOut")
        tweenShader('pez', 'power', 0.2, crochet * 0.002,"cubeOut")
    elseif a == s+88 then
          tweenShader('Sunrays', 'strength', 0, crochet * 0.002,"cubeIn")
        mirror(false,true,"","zoom",0,0.9,1,crochet,"cubeOut")
    elseif a == s+96 then
         tweenShader('pez', 'power', 0, crochet * 0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
         mirror(true,true,"angle","angle",-15,0,2,crochet,"cubeOut")
     elseif a == s+104 then
          st(true,true,'mirror2','y', 'y', 0, 2,6,crochet,"cubeIn")
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
         mirror(true,true,"angle","angle",15,0,2,crochet,"cubeOut")
     elseif a == s+112 then
          mirror(false,true,"","zoom",0,1.75,1,crochet,"cubeOut")
         mirror(true,true,"angle","angle",-15,0,2,crochet,"cubeOut")
     elseif a == s+120 then
          mirror(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
     elseif a == s+128 then
          mirror(false,true,"","zoom",0,1.15,2,crochet,"cubeOut")
          mirror(false,true,"","angle",0,25,2,crochet,"cubeOut")
            tweenShader('Sunrays', 'strength', 3, crochet * 0.004,"cubeOut")
          st(true,true,'mirror2','barrel', 'barrel', -2, 0,2,crochet,"cubeOut")

           tween("logo",{angle = -15,z = 400,x = -300},crochet* 0.002,"cubeOut")
     elseif a == s+136 or a == s+152 then
    
           tween("logo",{angle = 0,x = 100},crochet* 0.002,"cubeIn")
        
         mirror(false,true,"","zoom",0,1.1,2,crochet,"cubeIn")
          mirror(false,true,"","angle",0,0,2,crochet,"cubeIn")
      elseif a == s+144 then
         tween("logo",{angle = 15,z = 0,x = 400},crochet* 0.002,"cubeOut")
          mirror(false,true,"","zoom",0,1.25,2,crochet,"cubeOut")
          mirror(false,true,"","angle",0,-25,2,crochet,"cubeOut")
        elseif a == s+160 then
                     tween("logo",{angle = 25,x = 400},crochet* 0.002,"cubeOut")
             mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
          mirror(false,true,"","angle",0,15,2,crochet,"cubeOut")
        elseif a == s+168 or a == s+184 then
            if a == s+168 then
                     tween("logo",{angle = 0,z = 300,x = 100},crochet* 0.002,"cubeIn")
            end
              mirror(false,true,"","zoom",0,1.25,2,crochet,"cubeIn")
          mirror(false,true,"","angle",0,0,2,crochet,"cubeIn")
          if a == s+184 then
            tween("logo",{angle = 0,x = 100},crochet* 0.002,"cubeIn")
              tweenShader('Sunrays', 'strength', 0, crochet * 0.002,"cubeIn")
          end
          elseif a == s+176 then
          mirror(false,true,"","zoom",0,1.1,2,crochet,"cubeOut")
          mirror(false,true,"","angle",0,-25,2,crochet,"cubeOut")
                   tween("logo",{angle = -15,x = -300},crochet* 0.002,"cubeOut")
            elseif a == s+192 then
                 tween("logo",{z = 0},crochet* 0.002,"cubeOut")
                        setShaderProperty('color', 'money', -0.1)
                 mirror(false,true,"","zoom",0,1.1,2,crochet,"cubeOut")
           elseif a == s+200 or a == s+224 then
            mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")

            if a == s+200 then
                setShaderProperty('color', 'money', 0.9)
            elseif a == s+224 then
                        triggerEvent('screen shake',(stepCrochet*0.032)..',0.02')
                setShaderProperty('color', 'money', 1.1)
                 tweenShader('speedlines', 'transparency', 0, crochet * 0.002,"cubeOut")
            end

                   elseif a == s+208 then
                     setShaderProperty('color', 'money', 0.7)
                 mirror(false,true,"","zoom",0,2,2,crochet,"cubeOut")
                  elseif a == s+216 then
                     setShaderProperty('color', 'money', 0.6)
                 mirror(false,true,"","zoom",0,3,2,crochet,"cubeOut")
                   tweenShader('bars2', 'effect', -0.5, crochet * 0.004,"cubeIn")
        elseif a == s+232 then
              tween("logo",{alpha = 0},crochet* 0.006,"cubeIn")
            mirror(false,true,"","zoom",0,0,6,crochet,"cubeIn")
            mirror(false,true,"","angle",0,-180,6,crochet,"cubeIn")
            tweenShader('mirror2', 'barrel', -3, crochet * 0.006,"cubeIn")
             tweenShader('bloom', 'contrast', -0.5, crochet * 0.006,"cubeIn")
               tweenShader('pez', 'power', 1, crochet * 0.006,"cubeIn")
                tweenShader('Sunrays', 'strength', 3, crochet * 0.006,"cubeIn")
                    tweenShader('vignette', 'size', 0.5, crochet * 0.006,"cubeIn")
        elseif a == s+256 then
            mirror(false,true,"","zoom",0,1,0.000001,crochet,"cubeOut")
            tweenShader('mirror2', 'barrel', 0, crochet * 0.00000001,"cubeOut")
            tweenShader('vignette', 'size', 0, crochet * 0.00000001,"cubeOut")
            tweenShader('speedlines', 'transparency', 1, crochet * 0.00000001,"cubeOut")
            tweenShader('Sunrays', 'strength', 0, crochet * 0.00000001,"cubeOut")
            tweenShader('pez', 'power', 0, crochet * 0.00000001,"cubeOut")
                   end
     if a >= s+192 and a < s+224 then
        if a % 8 == 0 then
            
            local angleValue
            
            if a % 16 == 0 then
                angleValue = -5
            else
                angleValue = 5
            end
            
            mirror(true,true,"angle","angle",angleValue,0,2,crochet,"cubeOut")
            st(true,true,'mirror2','barrel','barrel',-0.25,0,2,crochet,"cubeOut")
            st(true,true,'greyscale','strength','strength',1,0,2,crochet,"cubeOut")
            
        end
    end
end
function parteufff(s)
    local a = curStep 
    if a == s then
              setShaderProperty('fire', 'strength',0)
        setActorAlpha(1, 'blackBG')
        zespada = 300
        setBlackShader("spin") 
        setShaderProperty('bars2', 'color', 1)
          setShaderProperty('color', 'money', 0)
        setShaderProperty('bars2', 'barsStyle', 0)
        setShaderProperty('bars2', 'effect', 0)
        setShaderProperty('bars2', 'angle1', 0)
        setShaderProperty('spin', 'strength', 1)
        setShaderProperty('mirror', 'zoom', 1.1)
        
      
        st(true,true,'bars','effect', 'effect', 0.1, 0,16,crochet,"cubeIn")
        st(true,true,'bloom','contrast', 'contrast', 0, 1,4,crochet,"cubeOut")
        mirror(true,true,"angle","angle",0,35,5,crochet,"cubeOut")
    elseif a == s+4 then
        tween('espadas',{y = -123,angle=-180}, crochet * 0.008,"cubeOut")
        tweenShader('bars2', 'effect2', 0.08, crochet * 0.004,"cubeOut")
    elseif a == s+16 or a == s+40 or a == s+52 then
        zespada = 300

    elseif a == s+24 then
        mirror(false,true,"","angle",0,0,2,crochet,"cubeIn")

    elseif a == s+32 then
         zespada = 300
        tweenShader('bars2', 'effect2', 0.03, crochet * 0.004,"cubeOut")
        mirror(false,true,"","angle",0,-90,5,crochet,"cubeOut")
         tween('espadas',{x = 2000,angle=-360}, crochet * 0.008,"expoIn")
    elseif a == s+48 then
        tweenShader('bars2', 'effect2', 0, crochet * 0.004,"cubeOut")
        mirror(false,true,"","angle",0,-180,5,crochet,"cubeOut")
           zespada = 300
    elseif a == s+56 then
        st(true,true,'bloom','contrast', 'contrast', 1, 0,2,crochet,"cubeIn")
           zespada = 300
    elseif a == s+64 then
        setBlackShader("strip")
         mirror(false,true,"","angle",0,0,0.00000001,crochet,"cubeOut")
        setShaderProperty('mirror', 'zoom', 1)
        setShaderProperty('strip', 'strength', 1)
        st(true,true,'bloom','contrast', 'contrast', 0, 1,4,crochet,"cubeOut")

    elseif a == s+176 then
        tweenShader('strip', 'strength', 0, crochet * 0.002,"cubeIn")
    elseif a == s+184 then
                setBlackShader("sangre") 
        tweenShader('sangre', 'strength', 1, crochet * 0.002,"cubeOut")
    elseif a == s+192 then
        tweenShader('bars', 'effect', 0.1, crochet * 0.004,"cubeOut")
    end

    if a >= s+64 and a < s+256 then
        if a % 16 == 0 then
         
            st(true,true,'ca','strength', 'strength', 0.03, 0,4,crochet,"cubeOut")
        end
    end
    if a == s+56 then
         tween('torre1',{x = 1105}, crochet * 0.002,"cubeIn",0.02)
          tween('torre2',{x = 1105}, crochet * 0.002,"cubeIn")
    elseif a == s+64 then
        tween('torre1',{x = 700}, crochet * 0.004,"cubeOut",0.02)
        tween('torre2',{x = 700}, crochet * 0.004,"cubeOut")
    elseif a == s+80 then
       tween('torre1',{x = -10}, crochet * 0.004,"cubeOut",0.02)
        tween('torre2',{x = -10}, crochet * 0.004,"cubeOut")
    elseif a == s+96 then
       tween('torre1',{x = -780}, crochet * 0.004,"cubeIn",0.02)
        tween('torre2',{x = -780}, crochet * 0.004,"cubeIn")
       --  tween('torre3',{x = 0}, crochet * 0.004,"cubeIn")
    elseif a == s+112 then
         tween('torre1',{x = -870}, crochet * 0.001,"cubeOut",0.02)
         tween('torre2',{x = -870}, crochet * 0.001,"cubeOut")
    elseif a == s+116 then
           tween('torre1',{x = -780}, crochet * 0.002,"cubeOut",0.02)
        tween('torre2',{x = -780}, crochet * 0.002,"cubeOut")
         --tween('torre3',{x = 0}, crochet * 0.002,"cubeOut")
     elseif a == s+124 then
         tween('torre1',{x = -850}, crochet * 0.001,"cubeIn",0.02)
        tween('torre2',{x = -850}, crochet * 0.001,"cubeIn")
        elseif a == s+128 then
       tween('torre1',{x = -1000}, crochet * 0.004,"cubeOut")
       tween('torre2',{x = -1000}, crochet * 0.004,"cubeOut")
     elseif a == s+144 then
       tween('torre1',{x = -1290}, crochet * 0.004,"cubeOut")
       tween('torre2',{x = -1290}, crochet * 0.004,"cubeOut")
     elseif a == s+160 then
       tween('torre1',{x = -1460}, crochet * 0.004,"cubeOut")
       tween('torre2',{x = -1460}, crochet * 0.004,"cubeOut")
     elseif a == s+176 then
       tween('torre1',{x = -1520}, crochet * 0.004,"cubeOut")
       tween('torre2',{x = -1520}, crochet * 0.004,"cubeOut")
     elseif a == s+184 then
       tween('espada',{x = 500}, crochet * 0.002,"cubeIn")
     elseif a == s+192 then
           setCameraShader('hud', "mirror")
          mirror(true,true,"angle","angle",15,0,4,crochet,"cubeOut")
        set("torre1.alpha",0)
        set("torre2.alpha",0)
        set("destruido.alpha",1)
          setShaderProperty('jitter', 'gAmnt', 0.035)
        tween('destruido',{x = -1700}, crochet * 0.002,"cubeOut")
     elseif a == s+200 then
          tween('espada',{x = 450}, crochet * 0.002,"cubeOut")
          tween('destruido',{x = -1850}, crochet * 0.002,"cubeOut")
     elseif a == s+208 then
          tween('espada',{x = 350}, crochet * 0.002,"cubeOut")
          tween('destruido',{x = -1950}, crochet * 0.002,"cubeOut")
    elseif a == s+216 then
          tween('espada',{x = 250}, crochet * 0.002,"cubeOut")
          tween('destruido',{x = -2050}, crochet * 0.002,"cubeOut")
    elseif a == s+224 then
        tweenShader('bars', 'effect', 0.55, crochet * 0.004,"cubeIn")
    elseif a == s+240 then
         tweenShader('jitter', 'gAmnt', 0, crochet * 0.004,"cubeIn")
        tweenShader('bars', 'effect', 0, crochet * 0.004,"cubeOut")
       set("destruido.angle",-90)
       set("destruido.x",-1200)
       set("destruido.y",1900)
       set("destruido.scale.x",1.5)
        set("destruido.scale.y",1.5)
         tween('destruido',{y = 2500}, crochet * 0.006,"cubeOut")
          tweenShader('vignette', 'size', 0.35, crochet * 0.004,"cubeIn")
          tweenShader('bloom', 'contrast', -0.5, crochet * 0.004,"cubeIn")
      --  removeCameraShader('hud', "mirror")
    end
end
function parteufff2(s)
    if curStep == s then
          tween('bf',{y = -250,x = -430}, crochet * 0.008,"cubeOut")
        set("espada.alpha",0)
            st(true,true,'ca','strength', 'strength', -0.02, -0.005,4,crochet,"cubeOut")
         tweenShader('bloom', 'contrast', 1, crochet * 0.004,"cubeOut")
    set("destruido.alpha",0)
    removeActorShader("blackBG")
     setShaderProperty('bars2', 'barsStyle', 1)
      setShaderProperty('bars2', 'color', 0)
        setShaderProperty('bars2', 'effect', 0.25)
        setShaderProperty('bars2', 'angle1', -5)
         bgColor = '#FFFFFF'
        updateBG()
    elseif curStep == s+32 then
        tween('bf',{y = -1000,x = -1000}, crochet * 0.008,"expoIn")
                   mirror(true,true,"angle","angle",0,180,8,crochet,"expoIn")
    elseif curStep == s+64 then
        mirror(true,true,"angle","angle",-180,0,6,crochet,"cubeOut")
    end
end
