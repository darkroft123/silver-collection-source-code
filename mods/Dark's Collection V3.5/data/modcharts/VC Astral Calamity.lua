function createPost()
    hudTween(0, crochet, 1, "cubeOut")
      local shaders = { 
       {"bars2", "bars", {effect = 0.25,angle1 = -5,effect2 = 0,barsStyle = 1,color = 0}},
        {"speedlines", "speedlines", {transparency=1}},
    {"particles", "ManiaParticules", {strength = 0.5,starDensity = 1,color = 0.8,brightnessStars = 3.5,saturation = 0.8,brightnessBitmap = 1.2,form = 1,mode = 2,starSpeed = 4,starSize = 1.25}}, 
     {"glitc", "glitchPeak", {speed = 15,opacity = 0.1}},
    {"bloom", "BloomEffect", {contrast = -0.2, brightness = -0.04,effect = 1,strength = 0}},
      {"vcrchroma", "vcrchroma", {strength = 1,speed = 1.2}},
      {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
      {"mirror", "BarrelBlurEffect", {zoom = 2, angle = 0, x = 0, y = 0, barrel = 0,warp = 0, doChroma = true}},
      {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
       {"mirror3", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
      {"bars", "bars", {effect = 0.25,effect2 = 0, angle1 = 0 , angle2 = 0}},
      {"pez", "EyeFishEffect", {power = 0.25 }},
      {"greyscale", "GreyscaleEffect", {strength = 0.5}},
         {"scanline", "ScanlineEffect", {strength = 0.15, pixelsBetweenEachLine = 5}}
     
      
  }

      for _, shader in ipairs(shaders) do
          local name, effect, properties = shader[1], shader[2], shader[3]
          initShader(name, effect)
          setCameraShader('game', name)

          for prop, value in pairs(properties) do
              setShaderProperty(name, prop, value)
          end
      end
          setProperty('', 'centerCamera', true)
          
   createCheckerBG(40,4,0)
       setChecker("speed",conductor.crochet * 4)
  end
  local perlinX,perlinY ,time = 0, 0, 0
local perlinSpeed,perlinXRange,perlinYRange = 5, 0.075, 0.075
  function update(elapsed)
    time = time + elapsed
      setShaderProperty("vcrchroma","iTime",time)
       setShaderProperty("particles","iTime",time)
 setShaderProperty("speedlines","iTime",time)
 setShaderProperty("glitc","iTime",time)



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
   
          triggerEvent('screen shake', (stepCrochet * 0.008) .. ',0.02')
    mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    tweenShader('bloom','contrast',1,crochet*0.002,'cubeOut')
     tweenShader('greyscale','strength',1,crochet*0.002,'cubeIn')

         tweenShader('bars','effect',0,crochet*0.002,'cubeOut')
    tweenShader('pez','power',0,crochet*0.002,'cubeOut')
end
grey,bloomlol = true,true
function stepHit()
       local s = curStep % 64
        local a = curStep % 32
    if curStep < 256 then
        if a == 0 or s == 28 or s == 56 then
            triggerEvent('screen shake', (stepCrochet * 0.004) .. ',0.02')
            if grey then
            st(true,true,'greyscale','strength','strength',
                0,1,2,crochet,"cubeIn")
            end
            if bloomlol then
                bloomBurst(10, 8, "cubeOut")
            end
            st(true,true,'bump','zoom','zoom',
            0.8,1,2,crochet,"cubeOut")

        end
    end
    if curStep == 120 or curStep == 184 or curStep == 376 or curStep == 440 
    or curStep == 504 then
        if curStep == 120 then
            grey = false
            st(true,true,'greyscale','strength','strength',0,0,2,crochet,"quadOut")
            mirror(false,true,"","angle",0,-25,1,crochet,"quadOut")
           
        end
        
            mirror(false,true,"","zoom",0,3,1,crochet,"quadOut") 
        tweenShader('pez','power',0.35,crochet*0.001,'quadOut')
        if curStep ~= 440 then
        tweenShader('bars','effect',0.4,crochet*0.002,'expoIn')
        end
    elseif curStep == 124 or curStep == 188 or curStep == 252 or curStep == 380 
    or curStep == 444 or curStep == 508 then
        mirror(false,true,"","zoom",0,1,1,crochet,"quadIn")
        if curStep == 124 then
            mirror(false,true,"","angle",0,25,1,crochet,"quadIn")
        end
    elseif curStep == 128 or curStep == 192 or curStep == 448 or curStep == 512 then
        tweenShader('bars','effect',0,crochet*0.002,'quadOut')
        if curStep ~= 512 then
        tweenShader('pez','power',0,crochet*0.001,'quadOut')
        end
         bloomBurst(10, 8, "cubeOut")
        if curStep == 128 then
            bloomlol = false
            mirror(false,true,"","angle",0,0,2,crochet,"quadOut")
        end

    end

    if curStep == 240 then
         tweenShader('greyscale','strength',1,crochet*0.002,'cubeOut')
    elseif curStep == 248 then
        mirror(false,true,"","zoom",0,3,1,crochet,"quadOut") 
          mirror(false,true,"","angle",0,-180,2,crochet,"quadIn") 
        tweenShader('pez','power',0.35,crochet*0.001,'quadOut')
    elseif curStep == 256 then
         hudTween(1, crochet, 3, "cubeOut")
         bloomBurst(10, 8, "cubeOut")
        tweenShader('pez','power',0,crochet*0.001,'quadOut')
        tweenShader('greyscale','strength',0,crochet*0.0005,'cubeOut')
            mirror(true,true,"angle","angle",180,0,1.5,crochet,"quadOut")
    elseif curStep == 304 then
         tweenShader('mirror2','x',1,crochet*0.004,'expoin')
    elseif curStep == 320 or curStep == 352 then
          bloomBurst(10, 8, "cubeOut")
    elseif curStep == 344 then
         tweenShader('mirror2','angle',-180,crochet*0.002,'cubeIn')
    elseif curStep == 368 then
        tweenShader('mirror2','x',0,crochet*0.002,'cubeIn')
        tweenShader('mirror2','y',1,crochet*0.002,'cubeIn')
    elseif curStep == 376 then
        tweenShader('mirror2','y',2,crochet*0.002,'cubeOut')
    elseif curStep == 384 then
         tweenShader('bars','effect',0,crochet*0.002,'quadOut')
        tweenShader('pez','power',0,crochet*0.001,'quadOut')
         bloomBurst(10, 8, "cubeOut")
          tweenShader('mirror2','angle',0,crochet*0.0015,'quadOut')
   elseif curStep == 398 or curStep == 462 then
            mirror(false,true,"","zoom",0,5,2.5,crochet,"quadIn")
            local targetAngle
            local greyTime
            if curStep == 398 then
                targetAngle = -1440
                greyTime = 0.5
            else 
                targetAngle = 1440
                greyTime = 2
            end
            mirror(true,true,"angle","angle",targetAngle,0,4.5,crochet,"quadInOut")
            tweenShader('greyscale','strength',1,crochet*0.001*greyTime,'cubeOut')
    elseif curStep == 408 or curStep == 472  then
         mirror(false,true,"","zoom",0,1,2,crochet,"quadIn") 
    elseif curStep == 416 or curStep == 480 then
          bloomBurst(10, 8, "cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.0005,'cubeOut')
    elseif curStep == 498 then
         tweenShader('greyscale','strength',1,crochet*0.004,'cubeOut')
    end

    if curStep >= 256 then
        if a == 0 or s == 6 or s == 12 or s == 14 or s == 22
        or s == 28  or s == 38 or s == 42 or s == 56 then
        triggerEvent('screen shake', (stepCrochet * 0.004) .. ',0.02')
        st(true,true,'bump','zoom','zoom', 0.8,1,2,crochet,"cubeOut")
        end
    end
    lol1(512)
end
function lol1(s)
    if curStep == s then
              setShaderProperty('speedlines', 'transparency', 0)
         setStageColorSwap("hue",0.95)
         st(true,true,'pez','power','power', 0,0.3,8,crochet,"cubeOut")
          setChecker("alpha",0.15)
                  bloomBurst(10, 8, "cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.0005,'cubeOut')
           tweenShader('mirror2','zoom',1.2,crochet*0.008,'quadInOut')
    elseif curStep == s+4 then
       mirror(false,true,"","angle",0,-5,6,crochet,"quadInOut")
       mirror(true,true,"x","x",0,6,6,crochet,"quadInOut")
    elseif curStep == s+32 then
           mirror(false,true,"","zoom",0,1.2,1,crochet,"quadOut")
       mirror(false,true,"","angle",0,0,2,crochet,"quadOut")
    elseif curStep == s+36 then
        st(true,true,'mirror2','y','y', 0,-6,6,crochet,"quadInOut")
          mirror(false,true,"","zoom",0,2,6,crochet,"quadInOut")
       mirror(false,true,"","angle",0,15,6,crochet,"quadInOut")
    elseif curStep == s+48 then
         tweenShader('mirror2','zoom',1,crochet*0.004,'quadInOut')
    elseif curStep == s+64 then
          mirror(false,true,"","zoom",0,2.5,1.5,crochet,"quadOut")
         mirror(false,true,"","angle",0,0,1.5,crochet,"quadOut")
    elseif curStep == s+68 then
        mirror(true,true,"zoom","zoom",1,1,0.00000001,crochet,"quadOut")
         mirror(false,true,"x","x",0,0,6,crochet,"quadInOut")
        setShaderProperty("mirror2","zoom",2.5)
          st(true,true,'mirror2','angle','angle', 0,-5,6,crochet,"quadInOut")
    end
end