
function createPost()
        set("camHUD.alpha", 0)
  
       setStageColorSwap("saturation",0.2)
     setStageColorSwap("brightness",0.3)
     setStageColorSwap("hue",0.05)

     local shaders = {  
         {"bars2", "bars", {effect = 0.2,angle1 = -5,effect2 = 0,barsStyle = 1,color = 0}},
         {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
      {"particles", "ManiaParticules", {strength = 0.5,starDensity = 2,color = 0.9,brightnessStars = 1.5,saturation = 0.8,brightnessBitmap = 1.2,form = 1,mode = 2,starSpeed = 5,starSize = 1.52}},
    {"bloom", "BloomEffect", {contrast = 0 , brightness =-0.1,effect = 1,strength = 0}},
    {"mirror", "BarrelBlurEffect", {zoom = 3, angle = 0, x = 0, y = 0}},
    {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0,dist = -0.05}},
     {"Sunrays", "Sunrays", {strength = 2}},
    {"ca", "ChromAbEffect", {strength=0.004,strengthY = 0}},
    {"jitter", "JitterGlitchDS", {gAmnt=0, scale=30, chaos=1, speed=1.5,opacity = 0.8}},
     {"vignette", "vignette", {strength=15,size = 0.35}}
}

  
for _, shader in ipairs(shaders) do
    local name, effect, properties = shader[1], shader[2], shader[3]
    initShader(name, effect)

    setCameraShader('game', name)

    if name == "bump" or name == "ca" then
        
        setCameraShader('hud', name)
    end

    for prop, value in pairs(properties) do
        setShaderProperty(name, prop, value)
    end
end

  end
  
    local invertAngle = false

function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShaderProperty('mirror',value2,valor2, speed*0.001*s,ease)
    end
end
local perlinX,perlinY ,time = 0, 0, 0
local perlinSpeed,perlinXRange,perlinYRange = 2, 0.075, 0.075
function update(elapsed)
    time = time + elapsed

     setShaderProperty("particles","iTime",time)
     setShaderProperty("Sunrays","iTime",time)

        
    setShaderProperty("jitter","iTime",time)
   
        
    x = lerp(x, 0, elapsed * 8)
    y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle,0,elapsed*8)
    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed
    local perlinOffsetX = (-0.5 + perlin(perlinX, 0, 0)) * perlinXRange
    local perlinOffsetY = (-0.5 + perlin(0, perlinY, 0)) * perlinYRange

    setShaderProperty('bump', 'x', x + perlinOffsetX)
    setShaderProperty('bump', 'y', y + perlinOffsetY)

end
function startSong()
     tween("camHUD", {alpha = 1}, crochet * 0.004,"cubeIn")
        mirror(false,true,"","zoom",0,1,4,crochet,"cubeIn")
--  mirror(false,true,"","angle",0,0,8,crochet,"cubeOut")
   --tweenShader('bars','effect',0.025,crochet*0.004)

   tweenShader('bloom','contrast',1,crochet*0.004,'linear')
    
end
bloomnose = {16,144,208,272,336,400}
function stepHit()
     for i = 1, #bloomnose do
        if curStep == bloomnose [i]-4 then
            tweenShader('bloom','contrast',15,crochet*0.001,'expoin')
        elseif curStep == bloomnose [i] then
              st(true,true,'bump','zoom','zoom',
            0.8,1,1,crochet,"cubeOut")
           tweenShader('bloom','contrast',1.5,crochet*0.002,'cubeout')
        end
    end
    if curStep == 28 then
           tweenCameraZoom(0.5,crochet*0.001,"cubeIn")
    elseif curStep == 104 then
           tweenCameraZoom(0.55,crochet*0.0005,"cubeout")
        elseif curStep == 108 then
           tweenCameraZoom(0.7,crochet*0.0005,"cubeout")
        elseif curStep == 112 then
           tweenCameraZoom(0.4,crochet*0.001,"cubeout")
    end
    if curStep == 128 or curStep == 134 then
           st(true,true,'bump','zoom','zoom',
            0.8,1,1,crochet,"cubeOut")
        
    end
    if curStep == 44 or curStep == 108 or curStep == 172 or curStep == 212 or curStep == 236 then
                st(true,true,'mirror2','angle','angle',
            25,0,1,crochet,"cubeOut")  
           st(true,true,'bump','zoom','zoom',
            0.8,1,1,crochet,"cubeOut")
    elseif curStep == 76 then
        mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
    elseif curStep == 80 then
           tweenCameraZoom(0.4,crochet*0.002,"cubeout")
         mirror(false,true,"","zoom",0,1,1,crochet,"cubeout")
    elseif curStep == 104 or curStep == 168 or curStep == 220 or curStep == 232 or curStep == 260 then
          st(true,true,'mirror2','angle','angle',
            -25,0,1,crochet,"cubeOut")   st(true,true,'bump','zoom','zoom',
            0.8,1,1,crochet,"cubeOut")
    elseif curStep == 136 then
        mirror(false,true,"","zoom",0,3,1,crochet,"cubeout")
    elseif curStep == 140 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    end
    if curStep == 202 then
         mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeIn")
    elseif curStep == 204 then
         mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 232 then
         mirror(false,true,"","zoom",0,1.2,0.1,crochet,"cubeout")
        elseif curStep == 236 then
         mirror(false,true,"","zoom",0,1.5,0.1,crochet,"cubeout")
        elseif curStep == 240 then
         mirror(false,true,"","zoom",0,1,0.1,crochet,"cubeout")
        elseif curStep == 266 then
         mirror(false,true,"","zoom",0,2.5,0.5,crochet,"cubeIn")
    elseif curStep == 268 then
              tweenCameraZoom(0.7,crochet*0.001,"cubeIn")
         mirror(false,true,"","zoom",0,1.1,1,crochet,"cubeIn")
    elseif curStep == 336 then
        setShaderProperty("jitter","gAmnt",0.1)
    elseif curStep == 396 then
        mirror(false,true,"","zoom",0,1.5,0.5,crochet,"cubeout")
    elseif curStep == 398 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
    elseif curStep == 400 then
         setShaderProperty("jitter","gAmnt",0)
    end
    if curStep >= 144 and curStep < 400 then
        local a = curStep % 16
        if a == 0 or a == 3 or a == 6 or a == 10 then
               st(true,true,'bump','zoom','zoom',
            0.8,1,1,crochet,"cubeOut")
        end
    end
    if curStep >= 272 and curStep < 400 then

        if curStep >= 336 and not invertAngle then
            invertAngle = true
        end

        local a = curStep % 16

        local posAngle = 15
        local negAngle = -15

        if invertAngle then
            posAngle = -15
            negAngle = 15
        end
        if a == 8 then
            triggerEvent('screen shake', (crochet*0.001)..',0.025')
        end
        if a == 0 then
            tweenShader('mirror2','angle',posAngle,crochet*0.001,'cubeout')
            if curStep >= 336 then
                tweenShader('mirror2','x',-0.05,crochet*0.001,'cubeout')
            end

        elseif a == 6 or a == 14 then
            if curStep >= 336 then
                tweenShader('mirror2','x',0,crochet*0.0005,'cubeIn')
            end
            tweenShader('mirror2','angle',0,crochet*0.0005,'cubeIn')

        elseif a == 8 then
            if curStep >= 336 then
                tweenShader('mirror2','x',0.05,crochet*0.001,'cubeout')
            end
            tweenShader('mirror2','angle',negAngle,crochet*0.001,'cubeout')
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
