
function createPost()
 
    
       makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.45, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dad')-2)
  
    
        local shaders = {  
              {"ImageFloat", "ImageFloat", {strength=0}},
             {"greyscale", "GreyscaleEffect", {strength = 0.25}},
              {"SunRayG", "Sunrays", {strength = 1.5,brightness = 1.25 }},
         {"color", "ColorOverrideEffect", {red = 1.4 ,blue = 1.85 , green = 1.3}},
        {"bloom", "BloomEffect", {contrast = 1.1 , brightness = -0.25,effect = 15,strength = 0}},
        {"mirror1", "BarrelBlurEffect", {zoom = 2.5, angle = 0, x = 0, y = 0}},
         {"ca", "ChromAbEffect", {strength = 0.002}},
          {"sketch", "sketch", {strength = 1,speed = 14}},
         {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0.3 , angle2 = 0}},
          {"bump", "BarrelBlurEffect", {zoom = 1.05, angle = 0, x = 0, y = 0, dist = -0.07}},
        {"scanline", "ScanlineEffect", {strength = 0.25, pixelsBetweenEachLine = 5}},
        
       
        {"pez", "EyeFishEffect", {power = 1}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)

        setCameraShader('game', name)

      
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
end
function bloomBurst(s, t, ease)

    setShaderProperty('bloom', 'strength', s)
    tweenShader('bloom', 'strength', 0.2, stepCrochet * 0.001 * t, ease)
end

local time = 0
function update(elapsed)
    time = time + elapsed
    setShaderProperty('SunRayG', 'iTime', time)
    setShaderProperty('sketch', 'iTime', time)
      setShaderProperty("ImageFloat","iTime",time)
end
function bump(dur3, dur4)

    st(true,true,'ImageFloat','strength','strength',
        1,0,dur4,crochet,"quadOut")

    st(true,true,'bump','zoom','zoom',
        0.9,1.025,dur3,crochet,"quadOut")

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
 tweenShader("pez", "power",0.05, crochet * 0.032, "quadOut")
    tweenShader("bars", "effect",0.1, crochet * 0.032, "quadOut")
     tweenShader("greyscale", "strength",0.8, crochet * 0.032, "quadOut")
    mirror(false,true,"","zoom",0,1,32,crochet,"quadOut")
end

function stepHit()
if curStep >= 128 and curStep < 240 then
   

    local s = curStep % 32 
    if s == 0 or s == 8 or s == 24 or s == 26 then
    bump(2,2)
    end
end
if (curStep >= 148 and curStep <= 150)
    or curStep == 180
    or curStep == 190
    or (curStep >= 212 and curStep <= 214)
    or curStep == 236
    or curStep == 238
    or curStep == 242
    or curStep == 244
    or curStep == 248 then
        bump(2,2)
    end

   if curStep == 112 then
       mirror(false,true,"","zoom",0,2,2,crochet,"quadOut")
          mirror(false,true,"","angle",0,90,4,crochet,"expoIn")
         mirror(false,true,"","y",0,-6,4,crochet,"expoIn")
   elseif curStep == 120 then
      tweenShader("greyscale", "strength",0, crochet * 0.002, "quadIn")
   elseif curStep == 124 then
    tweenShader("bars","effect",0.55,stepCrochet*0.004,"cubeIn")
     elseif curStep == 128 then
        bloomBurst(5,8,"quadOut")
        setShaderProperty("sketch","strength",0)
           mirror(true,true,"zoom","zoom",0.5,1,3,crochet,"quadOut")
          mirror(true,true,"angle","angle",-20,0,3,crochet,"quadOut")
           mirror(true,true,"x","x",-1,0,3,crochet,"quadOut")
    tweenShader("bars","effect",0.1,stepCrochet*0.008,"cubeOut")
     elseif curStep == 140 or curstep == 148 or curStep == 156 or curStep == 196 then
          mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
           tweenShader("pez", "power",0.05, crochet * 0.001, "cubeIn")
    tweenShader("bars", "effect",0.1, crochet * 0.001, "cubeIn")
     elseif curStep == 144  then
         tweenShader("pez", "power",0.2, crochet * 0.001, "quadOut")
    tweenShader("bars", "effect",0.2, crochet * 0.001, "quadOut")
          mirror(false,true,"","zoom",0,1.5,1,crochet,"quadOut")
            mirror(true,true,"angle","angle",-25,0,1,crochet,"quadOut")
           mirror(true,true,"x","x",-0.1,0,1,crochet,"quadOut")

    elseif curStep == 152  then
         tweenShader("pez", "power",0.2, crochet * 0.001, "quadOut")
    tweenShader("bars", "effect",0.25, crochet * 0.001, "quadOut")
          mirror(false,true,"","zoom",0,2,1,crochet,"quadOut")
            mirror(true,true,"angle","angle",25,0,1,crochet,"quadOut")
           mirror(true,true,"x","x",0.1,0,1,crochet,"quadOut")
    elseif curStep == 184 then
           tweenShader("pez", "power",0.2, crochet * 0.001, "quadOut")
        tweenShader("bars", "effect",0.25, crochet * 0.001, "quadOut")
         mirror(false,true,"","zoom",0,2,1,crochet,"quadOut")
    elseif curStep == 188 then
          mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
        mirror(false,true,"","angle",0,90,1,crochet,"quadIn")
    elseif curStep == 192 then
            bloomBurst(5,8,"quadOut")
          mirror(false,true,"","zoom",0,2,1,crochet,"quadOut")
        mirror(true,true,"angle","angle",-90,0,1,crochet,"cubeOut")
         tweenShader("greyscale", "strength",0.8, crochet * 0.002, "quadIn")
        tweenShader("bump", "x",1, crochet * 0.001, "quadInOut")
        tweenShader("bump", "zoom",0.8, crochet * 0.002, "quadIn")
         tweenShader("bump", "angle",20, crochet * 0.001, "quadOut")
    end
    if curstep == 196 or curStep == 204 then
          tweenShader("bump", "angle",0, crochet * 0.001, "quadIn")
    elseif curStep == 200 then
         mirror(false,true,"","zoom",0,2,1,crochet,"quadOut")
          tweenShader("pez", "power",0.2, crochet * 0.001, "quadOut")
        tweenShader("bars", "effect",0.25, crochet * 0.001, "quadOut")
        tweenShader("bump", "x",2, crochet * 0.001, "quadInOut")
        tweenShader("bump", "angle",-20, crochet * 0.001, "quadOut")
        tweenShader("greyscale", "strength",0, crochet * 0.001, "quadOut")
        tweenShader("bump", "zoom",1, crochet * 0.002, "quadOut")
    
  end
end
