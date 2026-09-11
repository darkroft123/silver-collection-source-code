
function createPost()
 
    
       makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.5, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dad')-1)
        local shaders = {  
              {"SunRayG", "Sunrays", {strength = 1,brightness = 1 }},
         {"color", "ColorOverrideEffect", {red = 1.4 ,blue = 1.5 , green = 1.3}},
        {"bloom2", "BloomEffect", {contrast = 1.1 , brightness = -0.25,effect = 15,strength = 0}},
        {"mirror1", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
        {"scanline", "ScanlineEffect", {strength = 0.25, pixelsBetweenEachLine = 5}},
        {"ca", "ChromAbEffect", {strength=0.0025,strengthY = 0}},
                  {"grey", "GreyscaleEffect", {strength = 1}},
         {"bars", "bars", {effect = 0.1,effect2 = 0, angle1 = 0.3 , angle2 = 0}}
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


local perlinX,perlinY ,perlinz= 0, 0, 0
local perlinSpeed,perlinXRange,perlinYRange ,perlinZRange= 2, 0.1, 0.1,15

local time = 0
function update(elapsed)
    time = time + elapsed
    setShaderProperty('SunRayG', 'iTime', time)

        x = lerp(x, 0, elapsed * 8)
        y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle,0,elapsed*8)
    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed
    perlinZ = perlinZ + elapsed * math.random() * perlinSpeed
    local perlinOffsetX = (-0.5 + perlin(perlinX, 0, 0)) * perlinXRange
    local perlinOffsetY = (-0.5 + perlin(0, perlinY, 0)) * perlinYRange
    local perlinOffsetZ = (-0.5 + perlin(0, 0, perlinZ)) * perlinZRange
    setShaderProperty('bump', 'x', x + perlinOffsetX)
    setShaderProperty('bump', 'y', y + perlinOffsetY)
    setShaderProperty('bump', 'angle', angle + perlinOffsetZ)
end


function stepHit()


   if curStep == 128 then
       tweenShader("SunRayG","brightness",2.4,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 132 then
       tweenShader("SunRayG","brightness",1,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 248 then
       tweenShader("SunRayG","brightness",2.4,stepCrochet*0.001*4,"cubeOut")
       tweenShader("mirror1","angle",360,stepCrochet*0.001*18,"cubeOut")
   elseif curStep == 252 then
       tweenShader("SunRayG","brightness",1.3,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 256 then
       setShaderProperty('grey', 'strength', 0)
   elseif curStep == 380 then
       tweenShader("SunRayG","brightness",2.4,stepCrochet*0.001*4,"cubeOut")
       tweenShader("mirror1","angle",720,stepCrochet*0.001*18,"cubeOut")
       tweenShader("grey","strength",1,stepCrochet*0.001*8,"cubeOut")
   elseif curStep == 384 then
       tweenShader("SunRayG","brightness",1,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 504 then
       tweenShader("SunRayG","brightness",2.4,stepCrochet*0.001*4,"cubeOut")
       tweenShader("mirror1","angle",1080,stepCrochet*0.001*18,"cubeOut")
   elseif curStep == 508 then
       tweenShader("SunRayG","brightness",1,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 512 then
       tweenShader("grey","strength",0,stepCrochet*0.001*8,"cubeOut")
   elseif curStep == 640 then
       tweenShader("SunRayG","brightness",2.4,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 644 then
       tweenShader("SunRayG","brightness",1,stepCrochet*0.001*4,"cubeOut")
   elseif curStep == 764 then
       tweenShader("SunRayG","brightness",2.4,stepCrochet*0.001*4,"cubeOut")
       tweenShader("mirror1","angle",1440,stepCrochet*0.001*18,"cubeOut")
   elseif curStep == 768 then
       tweenShader("SunRayG","brightness",1,stepCrochet*0.001*4,"cubeOut")
  end
end
