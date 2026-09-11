

function createPost()
    hudTween(0, crochet, 1, "cubeOut")
     local shaders = {
        {"greyscale", "GreyscaleEffect", {strength = 1}},   
        {"ca", "ChromAbBlueSwapEffect", {strength = 0.001}},
        {"mirror", "BarrelBlurEffect", {zoom=1.5, angle=90, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false},"game"},
        {"bars", "bars", {effect = 0},"game"},
        {"bloom", "BloomEffect", {contrast = 0 , brightness = -0.04,strength = 0.2}}
     }
    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
          -- setProperty('', 'centerCamera', true)
    
         set("camHUD.alpha", 0)
      tweenCameraZoom(1,crochet*0.000011)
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
     tween("camHUD", {alpha = 1}, crochet * 0.0016)
      setCamOffset(0,-400)
       mirror(false,true,"","zoom",0,1,32,crochet,"cubeOut")
        mirror(false,true,"","angle",0,0,32,crochet,"cubeOut")
     tweenCamOffset(0,0,crochet,24,"cubeInOut")
    bloom(0,1,crochet,16,"")
    tweenCameraZoom(0.6,crochet*0.016,"cubeInOut")
    tweenShader("greyscale", "strength", 0.5, crochet * 0.032, "cubeIn")
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function stepHit()
    if curStep == 128 or curStep == 384 or curStep == 768 then
            tweenShader("bars", "effect", 0.1, crochet * 0.002, "cubeOut")
         bloom(2,1,crochet,1,"")
    elseif curStep == 132 or curStep == 152 or curStep == 200 or curStep == 232 then
         tweenCameraZoom(0.8,crochet*0.001,"cubeIn")
    elseif curStep == 144 or curStep == 160 or curStep == 208 or curStep == 240 then
        tweenCameraZoom(0.6,crochet*0.001,"cubeOut")
    end
    if curStep == 176 or curStep == 240 then
        mirror(false,true,"","zoom",0,1.2,0.5,crochet,"cubeOut")
     elseif curStep == 179 or curStep == 244 then
        mirror(false,true,"","zoom",0,1.4,0.5,crochet,"cubeOut")
     elseif curStep == 182 or curStep == 246 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
     end
    if curStep == 240 or curStep == 632 then
          tweenShader("greyscale", "strength", 0, crochet * 0.004, "cubeIn")
          tweenShader("bloom", "contrast", 2, crochet * 0.004, "cubeIn")  
    elseif curStep == 252 or curStep == 636 then
        mirror(false,true,"","angle",0,180,1,crochet,"cubeIn")
    elseif curStep == 256 then
        hudTween(1, crochet, 2, "cubeOut")
         tweenShader("bars", "effect", 0.07, crochet * 0.002, "cubeOut")
        mirror(false,true,"","angle",0,360,2,crochet,"cubeOut")
         tweenShader("bloom", "contrast", 1, crochet * 0.002, "cubeOut")  
    elseif curStep == 496 or curStep == 880 then
         tweenShader("bloom", "contrast",0, crochet * 0.004, "cubeIn")
             tweenCamOffset(nil,-500,crochet,4,"cubeIn")
             tweenShader("greyscale", "strength", 1, crochet * 0.004, "cubeIn")
    elseif curStep == 512 or curStep == 896 then
        bloom(0,1,crochet,4,"cubeOut")
         hudTween(0, crochet, 2, "cubeOut")
         setCamOffset(nil,200)
         if curStep == 896 then
             mirror(false,true,"","zoom",0,2,32,crochet,"cubeIn")
               tweenShader("bars", "effect", 0.55, crochet * 0.032, "cubeIn")
          tweenCamOffset(nil,0,crochet,4,"cubeInOut")
         end
        tweenShader("greyscale", "strength", 0.5, crochet * 0.002, "cubeOut")
    end
    if curStep == 512 or curStep == 544 or curStep == 584 or curStep == 600 then
       tweenCamOffset(180,0,crochet,1,"cubeOut")
        tweenCameraZoom(0.8,crochet*0.002,"cubeOut")
    elseif curStep == 520 or curStep == 552 or curStep == 592 then
        tweenCamOffset(-180,nil,crochet,1,"cubeOut")
    elseif curStep == 528 or curStep == 560 or curStep == 616 then
        setCamOffset(180,nil)
    elseif curStep == 536 or curStep == 568 or curStep == 608 then
        setCamOffset(-180,nil)
    elseif curStep == 624 then
         tweenCamOffset(0,0,crochet,2,"cubeOut")
        tweenCameraZoom(0.6,crochet*0.002,"cubeOut")
     elseif curStep == 640 then
        hudTween(1, crochet, 2, "cubeOut")
         tweenShader("bars", "effect", 0.07, crochet * 0.002, "cubeOut")
        mirror(false,true,"","angle",0,0,2,crochet,"cubeOut")
         tweenShader("bloom", "contrast", 1, crochet * 0.002, "cubeOut")  
    end
    if curStep >= 256 and curStep < 512 or curStep >= 640 and curStep < 896 then
        if curStep % 32 == 0 or curStep % 32 == 12 or curStep % 32 == 20 then
            tweenCameraZoom(0.6,crochet*0.00045,"cubeOut")
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
        elseif curStep % 32 == 10 or curStep % 32 == 18 or curStep % 32 == 30 then
            tweenCameraZoom(0.8,crochet*0.00045,"cubeIn")
            mirror(false,true,"","zoom",0,0.93,0.5,crochet,"cubeIn")
        end
    end
end