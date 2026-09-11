
function createPost()
        set("camHUD.alpha", 0)
    makeStageSprite('blackBG', '', 0, 0, 1) 
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
     actorScreenCenter('blackBG') 
    setActorScroll(0.5, 0.5, 'blackBG') setActorAlpha(0.1, 'blackBG')

    setStageLayer("blackBG",2)
       setStageColorSwap("saturation",0.3)
     setStageColorSwap("brightness",0.4)
    -- setStageColorSwap("hue",0.8)
            initShader("glou", "GlowingBlack")
            setActorShader("blackBG","glou")
             setShaderProperty('glou',"strength",0.3)
              setShaderProperty('glou',"money",1)
                setShaderProperty('glou',"saturation",0.6)
     local shaders = {  
      
    {"ImageFloat", "ImageFloat", {strength=0}},
    {"bloom", "BloomEffect", {contrast = 1.55 , brightness =-0.2,effect = 15,strength = 0}},
    {"mirror", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0}},
    {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = true}},
     {"Sunrays", "Sunrays", {strength = 1,brightness = 1.25}},
    {"bars", "bars", {effect = 0.55,effect2 = 0, angle1 = 0 , angle2 = 0}},
    {"color", "coloreffect", {money = 0}},
    {"ca", "ChromAbEffect", {strength=0.002,strengthY = 0}},
    {"jitter", "JitterGlitchDS", {gAmnt=0, scale=155, chaos=0, speed=2,opacity = 0.7}},
    {"pez", "EyeFishEffect", {power = 0 }}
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
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShaderProperty('mirror',value2,valor2, speed*0.001*s,ease)
    end
end
time,a = 0,0

function update(elapsed)
    time = time + elapsed
     setShaderProperty("color","uTime",time*10)
     setShaderProperty("ImageFloat","iTime",time)
     setShaderProperty("Sunrays","iTime",time)
        setShaderProperty("glou","iTime",time)
        
    setShaderProperty("jitter","iTime",time)
    
end
function startSong()
     tween("camHUD", {alpha = 1}, crochet * 0.002,"cubeIn")
       -- mirror(false,true,"","zoom",0,3,4,crochet,"cubeIn")
  --  mirror(false,true,"","angle",0,0,8,crochet,"cubeOut")
   --tweenShader('bars','effect',0.025,crochet*0.004)

  -- tweenShader('pixel','strength',0,crochet*0.004,'linear')
    
end
function st(set,tween,shader,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty(shader,value,valor)
    end
    if tween then
        tweenShader(shader,value2,valor2, speed*0.001*s,ease)
    end
end
function bump()

    st(true,true,'ImageFloat','strength','strength',
        1.5,0,1.5,crochet,"quadOut")

    st(true,true,'bump','zoom','zoom',
        0.77,1,2,crochet,"quadOut")

    st(true,true,'bump','x','x',
        0.015,0,2,crochet,"quadOut")
end
function stepHit()
    if curStep == 16 then
         flashCamera("hud","",crochet*0.002)
          tweenShader("bars","effect",0.05,crochet*0.004,"cubeOut")
          mirror(true,true,"zoom","zoom",0.5,1,4,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-55,0,4,crochet,"cubeOut")
    end
    if curStep >= 16   then
          local relativeStep = curStep - 16
        local s = relativeStep % 32 
        if s == 0  or s == 12 or s == 20 or s == 26 then
            bump()
        end
    end
end