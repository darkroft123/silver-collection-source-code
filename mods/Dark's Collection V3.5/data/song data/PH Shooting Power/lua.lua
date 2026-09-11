

function createPost()
    hudTween(0, crochet, 1, "cubeOut")
     local shaders = {
        {"greyscale", "GreyscaleEffect", {strength = 1}},   
        {"ca", "ChromAbBlueSwapEffect", {strength = 0.001}},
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
           setProperty('', 'centerCamera', true)
   
     
end
function startSong()
     tweenCameraZoom(0.8,crochet*0.000011)
      setCamOffset(0,-300)
     tweenCamOffset(0,0,crochet,16,"cubeIn")
    bloom(0,1,crochet,16,"")
    tweenCameraZoom(0.5,crochet*0.016,"backOut")
    tweenShader("greyscale", "strength", 0, crochet * 0.032, "cubeIn")
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function stepHit()
    if curStep == 128 or curStep == 384 or curStep == 768 then
        bloom(2,1,crochet,1,"")
           hudTween(1, crochet, 2, "cubeOut")
    elseif curStep == 248 or curStep == 632 then
          tweenShader("greyscale", "strength", 1, crochet * 0.002, "cubeIn")
    elseif curStep == 256 or curStep == 640 then
          bloom(2,1,crochet,1,"")
         tweenShader("greyscale", "strength", 0, crochet * 0.001, "backOut")
    end
    if curStep == 384 then
         tweenCamOffset(-50,50,crochet,2,"backInOut")
    elseif curStep == 408 or curStep == 472 then
         tweenCamOffset(50,50,crochet,2,"backInOut")
    elseif curStep == 448 then
         setCamOffset(-50,50)
    elseif curStep == 496 then
          bloom(1,0,crochet,3,"cubeIn")
        tweenCamOffset(0,-400,crochet,4,"cubeIn")
         tweenCameraZoom(0.45,crochet*0.004,"cubeIn")
    elseif curStep == 512 then
         setCamOffset(0,300)
          bloom(2,1,crochet,1,"")
           tweenCameraZoom(0.5,crochet*0.004,"cubeOut")
            tweenCamOffset(0,0,crochet,4,"cubeOut")
       flashCamera("game","",crochet*0.002)
    elseif curStep == 536 then
         tweenCameraZoom(0.6,crochet*0.002,"backOut")
     elseif curStep == 568 then
         tweenCameraZoom(0.7,crochet*0.002,"backOut")
     elseif curStep == 584 or curStep == 728 or curStep == 858 then
            tweenCamOffset(0,200,crochet,4,"cubeInOut")
     elseif curStep == 624 or curStep == 752 or curStep == 880 then
          tweenCameraZoom(0.5,crochet*0.004,"cubeIn")
            tweenCamOffset(0,0,crochet,4,"cubeIn")
     elseif curStep == 656 or curStep == 688 or curStep == 719 or curStep == 784 or curStep == 816 or curStep == 846 then
         tweenCameraZoom(0.6,crochet*0.001,"backOut")
       elseif curStep == 662 or curStep == 694 or curStep == 725 or curStep == 789 or curStep == 822 or curStep == 852 then
         tweenCameraZoom(0.7,crochet*0.001,"backOut")
      elseif curStep == 673 or curStep == 705 or curStep == 801 or curStep == 833 then
         tweenCameraZoom(0.5,crochet*0.001,"backOut")
    end
    if curStep == 896 then
        tweenShader("greyscale", "strength", 1, crochet * 0.012)
             tweenShader("bloom", "brightness", -1, crochet * 0.008)
       bloom(2,1,crochet,1,"")
    end

   if curStep >= 128 and curStep < 256 or curStep >= 384 and curStep < 496 then
    if curStep % 16 == 0 then
          tweenCameraZoom(0.75,crochet*0.002,"cubeIn")
    elseif curStep % 16 == 8 then
        tweenCameraZoom(0.5,crochet*0.001,"backOut")
    end
   end
end