
function hud(s,step,c,ease)
    tween("healthBar",{alpha = s},step*0.001*c,ease)
    tween("healthBarBG",{alpha = s},step*0.001*c,ease)
    tween("iconP1",{alpha = s},step*0.001*c,ease)
    tween("iconP2",{alpha = s},step*0.001*c,ease)
    tween("scoreTxt",{alpha = s},step*0.001*c,ease)
    tween("timeBar",{alpha = s},step*0.001*c,ease)
    tween("ratingText",{alpha = s},step*0.001*c,ease)
end
function createPost()
    hud(0, crochet, 1, 'cubeOut')
    local shaders = {
        {"greyscale", "GreyscaleEffect", {strength = 0.7}},   
        {"mirror", "BarrelBlurEffect", {zoom=0.3, angle=0, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false}},
        {"bars", "bars", {effect = 0}},
        {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0},"both"},
        {"bump", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0}},
        {"scanline", "ScanlineEffect", {strength = 0.1, pixelsBetweenEachLine = 5}},
        {"ca", "ChromAbEffect", {strength=0.003,strengthY = 0.002}},
        {"vignette", "vignette", {size = 0.15,strength = 15}},
        {"bloom", "BloomEffect", {contrast = 0 , brightness = 0}}
        
    }

   for _, s in ipairs(shaders) do
        local name, effect, props, cam = s[1], s[2], s[3], s[4]

        initShader(name, effect)

            setCameraShader("game", name)

        for k, v in pairs(props) do
            setShaderProperty(name, k, v)
        end
    end


      makeSprite('blackBG', '', 0, 0, 1)
        makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), "#000000")
        actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
        setActorAlpha(0, 'blackBG')
        setActorLayer('blackBG', getActorLayer('dad'))

         set("camHUD.alpha", 0)

end

local time = 0


function update(elapsed)




end
function songStart()
    tween("camHUD", {alpha = 1}, crochet * 0.0016, 'cubeOut')
    mirror(false,true,"","zoom",0,1,16,crochet,"cubeInOut")
     tweenShader('bloom','contrast',1,crochet*0.024,"cubeOut")
     tweenShader('greyscale','strength',0,crochet*0.032,"cubeIn")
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
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShaderProperty("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function stepHit()
end