local sprites = {
    {'uno','uno paper', 100, 100, 1.5},
    {'dos','dos paper', 100, 100, 1.5},
    {'tres','tres paper', 100, 100, 1.5},
    {'cuatro','cuatro paper', 100, 100, 1.5},
}
baseXDad = 0
 baseYDad = 0
 baseXBF = 0
 baseYBF = 0
function createPost()
     set("camHUD.alpha",0)
     hudTween(0, crochet, 1, "cubeOut")
    initShader("smoker", "smoker")
    makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.2, 'blackBG')
    setActorShader("blackBG","smoker")
    setShaderProperty("smoker","strength",0.3)
    setShaderProperty("smoker","direction",45)
    setActorLayer('blackBG', getActorLayer('dad'))
     baseXDad = getActorX("dad")
        baseYDad = getActorY("dad")
        baseXBF = getActorX("boyfriend")
        baseYBF = getActorY("boyfriend")
      local shaders = { 
      {"mirror", "BarrelBlurEffect", {zoom = 0.3, angle = 25, x = 0, y = 0, barrel = 0,warp = 0, doChroma = false}},
      {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = false}},
      {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0 , angle2 = 0}},
      {"greyscale", "GreyscaleEffect", {strength = 1}},
       {"bloom", "BloomEffect", {contrast = 1 , brightness = 0.01}},
        {"blur", "AnotherBlur", {amt = 2}},
        {"vignette", "vignette", {strength = 15, size = 0.15}},
     {"ca", "ChromAbEffect", {strength = 0.002}}
      
  }

      for _, shader in ipairs(shaders) do
          local name, effect, properties = shader[1], shader[2], shader[3]
          initShader(name, effect)
          setCameraShader('game', name)
  
          for prop, value in pairs(properties) do
              setShaderProperty(name, prop, value)
          end
      end
      for i, sprite in ipairs(sprites) do
        makePerspectiveSprite(sprite[1], sprite[2], sprite[3], sprite[4], sprite[5])
        setObjectCamera(sprite[1], "game")
        setActorScroll(0, 0, sprite[1])

        local baseY = 90
        local offset = (i % 2 == 1) and 1000 or -1000
        set(sprite[1] .. ".y", baseY + offset)
    end

  
  end

function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShaderProperty('mirror',value2,valor2, speed*0.001*s,ease)
    end
end

local perlinX,perlinY,perlinZ ,time = 0, 0, 0,0
local perlinSpeed,perlinXRange,perlinYRange,perlinZRange = 2, 0.075, 0.075,5
local perlinCa = 0
local perlinCaSpeed = 12.0
local perlinCaRange = 0.0
volando = false
local dadOffX,dadOffY,bfOffX,bfOffY,dadTargetX,dadTargetY,bfTargetX,bfTargetY,randTimer = 0,0,0,0,0,0,0,0,0
function update(elapsed)
    time = time + elapsed
    setShaderProperty('smoker', 'iTime', time)

    if perlinCaRange == 0 then
        setShaderProperty('ca', 'strength', 0.003)
    else
        perlinCa = perlinCa + (elapsed * math.random() * perlinCaSpeed)
        local strength = (-0.5 + perlin(0, perlinCa, 0)) * perlinCaRange
        setShaderProperty('ca', 'strength', strength)
    end

    randTimer = randTimer + elapsed
    if randTimer >= 1.2 then
        randTimer = 0
        dadTargetX = math.random(-350, 350)
        dadTargetY = math.random(-200, 200)
        bfTargetX = math.random(-350, 350)
        bfTargetY = math.random(-200, 200)
    end

    local t = elapsed * 3
    dadOffX = dadOffX + (dadTargetX - dadOffX) * t
    dadOffY = dadOffY + (dadTargetY - dadOffY) * t
    bfOffX = bfOffX + (bfTargetX - bfOffX) * t
    bfOffY = bfOffY + (bfTargetY - bfOffY) * t

    if volando then
        setActorPos(baseXDad + dadOffX, baseYDad + dadOffY, "dad")
        setActorPos(baseXBF + bfOffX, baseYBF + bfOffY, "boyfriend")
        set("dad.angle", math.sin(time) * 15)
        set("boyfriend.angle", math.sin(time) * -15)

    else
        dadOffX,dadOffY,bfOffX,bfOffY,dadTargetX,dadTargetY,bfTargetX,bfTargetY = 0,0,0,0,0,0,0,0
        
        setActorPos(baseXDad, baseYDad, "dad")
        setActorPos(baseXBF, baseYBF, "boyfriend")
        set("dad.angle", 0)
        set("boyfriend.angle", 0)
    end

    zoom = lerp(zoom, 1, elapsed * 6)
    setShaderProperty('bump', 'zoom', zoom)
    x = lerp(x, 0, elapsed * 8)
    y = lerp(y, 0, elapsed * 8)
    angle = lerp(angle,0,elapsed*8)

    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed
    perlinZ = perlinZ + elapsed * math.random() * perlinSpeed

    local px = (-0.5 + perlin(perlinX, 0, 0)) * perlinXRange
    local py = (-0.5 + perlin(0, perlinY, 0)) * perlinYRange
    local pz = (-0.5 + perlin(0, 0, perlinZ)) * perlinZRange

    setShaderProperty('bump', 'x', x + px)
    setShaderProperty('bump', 'y', y + py)
    setShaderProperty('bump', 'angle', angle + pz)
end

function startSong()
      tween("camHUD",{alpha = 1},crochet*0.008)
    mirror(false,true,"","zoom",0,1,16,crochet,"")
    mirror(false,true,"","angle",0,0,16,crochet,"")
      tweenShader('bars','effect',0.07,crochet*0.016) 
       tweenShader('blur','amt',0,crochet*0.032,"cubeIn") 
         tweenShader('greyscale','strength',0,crochet*0.032,"cubeIn")
end
function coloresActor(actor,v1)
   
      setActorRTXProperty(actor,"CFred",0)
      setActorRTXProperty(actor,"CFgreen",0)
      setActorRTXProperty(actor,"CFblue",0)
      setActorRTXProperty(actor,"CFfade",v1)

end
function stepHit()


    if curStep == 120 or curStep == 824 then
         mirror(false,true,"","barrel",0,-1,2,crochet,"cubeIn")
            tweenShader('bloom','contrast',4,crochet*0.002,"cubeIn")
    elseif curStep == 128 or curStep == 832 then
        if curStep == 128 then
         hudTween(1, crochet, 2, "cubeOut")
        end
         mirror(false,true,"","barrel",0,0,2,crochet,"cubeOut")
            tweenShader('bloom','contrast',1,crochet*0.002,"cubeOut")
    elseif curStep == 152 then
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        elseif curStep == 156 or curStep == 296 then
        mirror(false,true,"","zoom",0,1.5,0.5,crochet,"cubeOut")
        elseif curStep == 158 or curStep == 300 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
        elseif curStep == 184 then
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,180,2,crochet,"cubeIn")
     elseif curStep == 188 then
        mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
     elseif curStep == 192 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
          bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","angle",0,360,2,crochet,"cubeOut")  
     elseif curStep == 248 then
         mirror(false,true,"","warp",0,-0.1,1,crochet,"cubeOut")
               tweenShader('blur','amt',3,crochet*0.001,"cubeOut") 
         tweenShader('greyscale','strength',1,crochet*0.01,"cubeOut")
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
         elseif curStep == 252 then
         mirror(false,true,"","warp",0,0,1,crochet,"cubeIn")
               tweenShader('blur','amt',0,crochet*0.001,"cubeIn") 
         tweenShader('greyscale','strength',0,crochet*0.01,"cubeIn")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
         elseif curStep == 256 then
          bloom(4,1,crochet,2,"cubeOut")
         elseif curStep == 280 then
            tweenShader('greyscale','strength',1,crochet*0.001,"cubeOut")
            mirror(true,true,"zoom","zoom",2,1,2,crochet,"cubeInOut")
             mirror(true,true,"warp","warp",-0.2,0,2,crochet,"cubeInOut")
         elseif curStep == 288 then
             bloom(4,1,crochet,2,"cubeOut")
            tweenShader('greyscale','strength',0,crochet*0.001,"cubeOut")
         elseif curStep == 292 then
            mirror(false,true,"","x",0,1,1,crochet,"cubeInOut")
        -- elseif curStep == 296 then

        elseif curStep == 298 then
            mirror(false,true,"","x",0,2,1,crochet,"cubeInOut")
        elseif curStep == 332 then
             mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
         elseif curStep == 348 then
             mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
         elseif curStep == 360 then
             mirror(false,true,"","angle",0,180,2,crochet,"cubeIn")
        elseif curStep == 368 then
             mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
            mirror(false,true,"","barrel",0,-1,4,crochet,"cubeIn")
        elseif curStep == 376 then
                          tweenShader('blur','amt',3,crochet*0.001,"cubeOut") 
         tweenShader('greyscale','strength',1,crochet*0.001,"cubeOut")
          mirror(false,true,"","zoom",0,1.2,1,crochet,"cubeOut")
        elseif curStep == 380 then
          mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        elseif curStep == 384 then
             hudTween(0.5, crochet, 2, "cubeOut")
             bloom(4,1,crochet,2,"cubeOut")
            mirror(false,true,"","barrel",0,0,2,crochet,"cubeOut")
            mirror(true,true,"x","x",0,-0.5,1,crochet,"cubeOut")
              mirror(false,true,"","warp",0,0.5,1,crochet,"cubeOut")
              mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
                tweenShader('bars','effect',0.15,crochet*0.001,"cubeOut")
                          tweenShader('blur','amt',0,crochet*0.001,"cubeIn") 
         tweenShader('greyscale','strength',0,crochet*0.001,"cubeOut")
        elseif curStep == 412 or curStep == 476 then
            mirror(false,true,"","x",0,0,2,crochet,"cubeInOut")
            mirror(false,true,"","warp",0,0,2,crochet,"cubeInOut")
              mirror(false,true,"","zoom",0,1,2,crochet,"cubeInOut")
        elseif curStep == 432 or curStep == 440 or curStep == 496 then
              mirror(false,true,"","zoom",0,1.5,0.5,crochet,"cubeOut")
         elseif curStep == 436 or curStep == 500 then
              mirror(false,true,"","zoom",0,1.25,0.5,crochet,"cubeOut")
         elseif curStep == 438 or curStep == 502 then
              mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
         elseif curStep == 444 then
              mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
              mirror(false,true,"","angle",0,25,1,crochet,"cubeIn")
         elseif curStep == 448 then
              bloom(4,1,crochet,2,"cubeOut")
            mirror(true,true,"x","x",0,0.5,1,crochet,"cubeOut")
              mirror(false,true,"","warp",0,0.5,1,crochet,"cubeOut")
              mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
              mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
         elseif curStep == 504 then
             tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn")
            mirror(false,true,"","zoom",0,3,2,crochet,"cubeIn")
            tweenShader('bars','effect',0,crochet*0.002,"cubeOut")
            tweenShader('blur','amt',3,crochet*0.002,"cubeIn") 
         tweenShader('greyscale','strength',0.8,crochet*0.002,"cubeIn")
         elseif curStep == 512 then
            set("blackBG.alpha",0.5)
             hudTween(1, crochet, 2, "cubeOut")
              tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut")
            mirror(true,true,"zoom","zoom",0.8,1,16,crochet,"cubeInOut")
            tweenShader('bars','effect',0.07,crochet*0.002,"cubeOut")
            tweenShader('blur','amt',0,crochet*0.016) 
         tweenShader('greyscale','strength',0.5,crochet*0.001,"cubeOut")
         elseif curStep == 624 then
             tweenShader('bars','effect',0.25,crochet*0.001,"cubeOut")
              mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
              mirror(false,true,"","angle",0,-90,2,crochet,"cubeIn")
         elseif curStep == 632 then
             hudTween(0, crochet, 2, "cubeIn")
            tweenShader('bars','effect',0,crochet*0.002,"cubeIn")
             mirror(false,true,"","zoom",0,10,2,crochet,"cubeIn")
              tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn")
                mirror(false,true,"","angle",0,-180,2,crochet,"cubeOut")
                  mirror(false,true,"","warp",0,-0.3,1,crochet,"cubeOut")
                  tween("undefinedSprite5",{y = get("undefinedSprite5.y") + 1500},crochet*0.002,"cubeIn")
         elseif curStep == 636 then
              mirror(false,true,"","warp",0,0.55,1,crochet,"cubeIn")
         elseif curStep == 640 then
            setActorColor("dad", 0,0,0)
             setActorColor("boyfriend", 0,0,0)
           -- coloresActor("dad",0)
             setCamOffset(0,1000)
          tweenCamOffset(nil,0,crochet,4,"cubeOut")
               --         coloresActor("boyfriend",0)
             tweenShader('bump','barrel',-1,crochet*0.001,"cubeOut")
            set("blackBG.alpha",1)
             bloom(4,1.5,crochet,2,"cubeOut")
             setShaderProperty("smoker","strength",1)
              mirror(true,true,"zoom","zoom",0.8,1.5,1,crochet,"cubeOut")
               tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut")
                 mirror(true,true,"angle","angle",90,0,2,crochet,"cubeOut")
                 perlinCaRange,volando = 0.015,true
        end
        if curStep == 648 then
            tweenCamOffset(-300,nil,crochet,2,"backInOut")
        elseif curStep == 652 or curStep == 716 then
             mirror(true,true,"y","y",0,1,2,crochet,"cubeInOut")
             --  mirror(false,true,"","zoom",0,0.5,1,crochet,"cubeIn")
        elseif curStep == 656 or curStep == 720 then
             mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
        elseif curStep == 660  then
             tweenCamOffset(700,nil,crochet,1.5,"backInOut")
        elseif curStep == 668 or curStep == 732 then
            mirror(true,true,"x","x",0,1,2,crochet,"cubeInOut") 
                elseif curStep == 672 then
                    setCamOffset(-300,100)
             mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
                elseif curStep == 684 then
            mirror(true,true,"y","y",1,2,2,crochet,"cubeInOut")
             elseif curStep == 700 then
                 mirror(false,true,"","angle",0,180,1,crochet,"cubeIn")
            mirror(true,true,"x","x",1,2,2,crochet,"cubeInOut") 
             elseif curStep == 704 then
                 setCamOffset(700,100)
                 mirror(true,true,"angle","angle",-180,0,2,crochet,"cubeOut")
             elseif curStep == 736 or curStep == 752 then
                tweenCamOffset(0,0,crochet,1,"cubeOut")
              tweenShader('bars','effect',0.35,crochet*0.001,"cubeOut")
                mirror(false,true,"","zoom",0,3,1,crochet,"cubeOut")
             elseif curStep == 744 then
                tweenShader('bars','effect',0.25,crochet*0.001,"cubeOut")
                         elseif curStep == 748 then
                                mirror(true,true,"y","y",1,2,2,crochet,"cubeInOut")
                tweenShader('bars','effect',0,crochet*0.001,"cubeIn")
            elseif curStep == 760 then
                   tweenShader('bars','effect',0,crochet*0.002,"cubeIn")
             mirror(false,true,"","zoom",0,10,2,crochet,"cubeIn")
              tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn")
                mirror(false,true,"","angle",0,-180,2,crochet,"cubeOut")
                  mirror(false,true,"","warp",0,-0.3,1,crochet,"cubeOut")
                  tween("undefinedSprite5",{y = get("undefinedSprite5.y")- 1500},crochet*0.002,"cubeIn")
            elseif curStep == 764 then
              mirror(false,true,"","warp",0,0,1,crochet,"cubeIn")
            elseif curStep == 768 then
                setShaderProperty("mirror","x",0)
                setActorColor("dad", 255,255,255)
             setActorColor("boyfriend", 255,255,255)
                         --   coloresActor("dad",1)
                      --  coloresActor("boyfriend",1)
             tweenShader('bump','barrel',0,crochet*0.001,"cubeOut")
            set("blackBG.alpha",0.2)
             bloom(4,1,crochet,2,"cubeOut")
             setShaderProperty("smoker","strength",0.15)
              mirror(true,true,"zoom","zoom",0.8,1,16,crochet,"cubeOut")
               tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut")
                tweenShader('greyscale','strength',1,crochet*0.032,"cubeIn")
                 mirror(true,true,"angle","angle",25,0,16,crochet,"cubeOut")
                 perlinCaRange,volando = 0,false
            elseif curStep == 896 then
                 bloom(4,1,crochet,2)
            elseif curStep == 904 then
                 bloom(1,0,crochet,2,"cubeIn")
                
        end
        if curStep >= 280 and curStep < 288 then
            setShaderProperty("bloom", "contrast", (curStep % 2 == 1) and 1 or 0)
        end
        if curStep >= 640 and curStep < 760 then
            if curStep % 16 == 0 then
                bloom(4,1.5,crochet,2,"cubeOut")
            elseif curStep % 16 == 8 then
                  mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
            elseif curStep % 16 == 12 then
                  mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
            end

        end
    if curStep >= 128 and curStep < 768 then
        local x = curStep % 32
        if x == 0 or x == 12 or x == 18 or x == 20 then
            zoom = 0.8
        end
        if curStep % 16 == 8 then
            zoom = 1.2
        end
        if curStep % 16 == 0 then
            set("defaultCamZoom", math.random() * 0.25 + 0.52)
        end
    end
    counts(112)
    counts(368)
end
function counts(s)

    if curStep == s then
        tween("uno",{angle = -10, y = 100},crochet*0.0005,"cubeOut")
        tween("uno",{angleY = -90},crochet*0.001,"quadIn")
    end

    if curStep == s + 2 then
        tween("uno",{angle = 10},crochet*0.0005,"quadIn")
    end

    if curStep == s + 4 then
        tween("dos",{angle = 10, y = 100},crochet*0.0005,"cubeOut")
        tween("dos",{angleY = 90},crochet*0.001,"quadIn")
    end

    if curStep == s + 6 then
        tween("uno",{angle = -10},crochet*0.0005,"quadIn")
    end

    if curStep == s + 8 then
        tween("tres",{angle = -10, y = 100},crochet*0.0005,"cubeOut")
        tween("tres",{angleY = -90},crochet*0.001,"quadIn")
    end

    if curStep == s + 10 then
        tween("tres",{angle = 10},crochet*0.0005,"quadIn")
    end

    if curStep == s + 12 then
        tween("cuatro",{angle = 10, y = 100},crochet*0.0005,"cubeOut")
        tween("cuatro",{angleY = 90},crochet*0.001,"quadIn")
    end

    if curStep == s + 14 then
        tween("cuatro",{angle = -10},crochet*0.0005,"quadIn")
    end

    if curStep == s + 16 then
        for _, v in ipairs({"uno","dos","tres","cuatro"}) do
            set(v .. ".angleY", 0)
            set(v .. ".angle", 0)
            set(v .. ".y", (v == "uno" or v == "tres") and 1000 or -1000)
        end
    end
end
