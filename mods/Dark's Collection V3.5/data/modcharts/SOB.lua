function createPost()
       set("camHUD.alpha",0)
    local shaders = {
        {"vcrchroma", "vcrchroma", {strength = 1,speed = 1.2}},
        {"mirror", "BarrelBlurEffect", {zoom=1, angle=90, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false}},
        {"Glitchy", "Glitchy", {AMT = 0.15, SPEED = 0.3}},
        {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0}},
        {"pez", "EyeFishEffect", {power = 0 }},
         {"bloom", "BloomEffect", {contrast = 0 , brightness = 0}}
    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end

        makeAnimatedSprite('catowl', 'Songs IMGS/SOB/catowl', 450,160)
        addActorAnimation('catowl', 'catowl', 'idle', 48, true)
        playActorAnimation('catowl', 'catowl', true)
        setObjectCamera("catowl", 'game')   
        setActorScroll(0, 0, 'catowl')
        setActorScaleXY(3.7, 2.1, "catowl")

end
time = 0

function update(elapsed)
    time = time + elapsed
     setShaderProperty("vcrchroma","iTime",time)
      setShaderProperty("Glitchy","iTime",time)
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
    bloom(0,1,crochet,2,"")
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShaderProperty("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function stepHit()
    if curStep % 16 == 0 then
           tweenShaderProperty("pez","power",0,crochet*0.002,"cubeOut")
         mirror(false,true,"","zoom",0,1.25,2,crochet,"cubeOut")
        tweenShaderProperty("mirror2","dist",-0.5,crochet*0.002,"cubeOut")
    elseif curStep % 16 == 8 then
        -- mirror(false,true,"","zoom",0,1.75,2,crochet,"backOut")
        tweenShaderProperty("pez","power",0.4,crochet*0.004,"backOut")
        tweenShaderProperty("mirror2","dist",0.5,crochet*0.002,"backOut")
    end
    if curStep % 32 == 0 then
            mirror(false,true,"","angle",0,90,3,crochet,"cubeOut")
    elseif curStep % 32 == 12 then
         mirror(false,true,"","zoom",0,1.75,2,crochet,"backOut")
          mirror(false,true,"","angle",0,-45,3,crochet,"cubeOut")
         mirror(true,true,"barrel","barrel",-1,0,2,crochet,"cubeOut")
    elseif curStep % 32 == 24 then
         --mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
    end
end