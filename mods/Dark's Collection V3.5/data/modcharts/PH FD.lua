function hud(s, step, c, ease, delay)
    delay = delay or 0 
    tween("healthBar",    {alpha = s}, step * 0.001 * c, ease, delay)
    tween("healthBarBG",  {alpha = s}, step * 0.001 * c, ease, delay)
    tween("iconP1",       {alpha = s}, step * 0.001 * c, ease, delay)
    tween("iconP2",       {alpha = s}, step * 0.001 * c, ease, delay)
    tween("scoreTxt",     {alpha = s}, step * 0.001 * c, ease, delay)
    tween("timeBar",      {alpha = s}, step * 0.001 * c, ease, delay)
    tween("ratingText",   {alpha = s}, step * 0.001 * c, ease, delay)
end

local sprites = {
    {'uno','Songs IMGS/PH/UNO', 320,170,1,"other"},
    {'dos','Songs IMGS/PH/DOS', 300,170,1,"other"},
    {'tres','Songs IMGS/PH/TRES', 300,170,1,"other"},
    {'ph','Songs IMGS/PH/logo', 180,950,0.9,"game"},
    {'punch','Songs IMGS/PH/Punch', 500,220,1.25,"other"},
    {'punch2','Songs IMGS/PH/Punch', 200,220,1,"other"},
    {'punch3','Songs IMGS/PH/Punch2', -90,90,2.27,"game"},
    {'punch4','Songs IMGS/PH/Punch2', 400,90,2.27,"game"},
    {'Shaggy','Songs IMGS/PH/PH Shaggy', 200,150,1.25,"other"},
}
local ENText = {
    {10 , "MAYBE", "FD1", 700,150},
    {16 , "I'M", "FD2", 800,300},
    {22 , "THE", "FD3", 750,450},
    {24 , "NIGHT NOW", "FD4", 400,300},

    {742 , "GET", "FD1", 1200,150},
    {745 , "READY", "FD2", 1200,300},
    {748 , "TO GET", "FD3", 1200,450},
    {752 , "UNMASKED", "FD4", 0,900},

    {1632 , "I DON'T", "FD1", 100,150},
    {1636 , "EVEN", "FD2", 100,300},
    {1639 , "KNOW", "FD3", 100,450},
    {1640 , "WHAT YOU'RE", "FD4", 300,1250},
    {1644 , "SUPPOSED", "FD5", 300,0},
    {1648 , "TO BE", "FD6", 500,300},

    {1660 , "YOU", "FD1", 100,1000},
    {1662 , "LITTLE", "FD2", 400,-500},
    {1664 , "WEIRD", "FD3", 800,1000},
    {1667 , "WHATEVER", "FD4", 400,1000},
}
colores = {
    {832,0.55},
    {840,0.25},
    {848,0.95}, 
    {856,0.25},
    {860,0.1},

    {864,0.55},
    {872,0.25},
    {880,0.95},
    {888,0.1},

    {896,0.55},
    {900,0.25},

    {904,0.95},
    {908,0.1},

    {912,0.55},
    {916,0.25},

    {920,0.95},
    {924,0.1},
    
}
local valores = {}
function setValor(actorName, eje, valor, speed)
    if valores[actorName] == nil then
        valores[actorName] = {}
    end
    valores[actorName][eje] = {
        valor = valor,
        speed = speed or 6 
    }
end
local createdActors = {}
function createPost()

    set("camHUD.alpha",0)
    for _, line in ipairs(ENText) do
        local actor = line[3]
        if not createdActors[actor] then
            makePerspectiveText(actor, "", 0, 300, 80)
            setActorFont(actor, "Martyric.ttf")
            set(actor..".letterSpacing", 3)
            setActorColor(actor, 0, 0, 0)
            setObjectCamera(actor, 'other')
            set(actor..'.alignment', 'center')
            set(actor..'.borderColor', color(255, 255, 255))
            set(actor..'.borderSize', "3")
            set(actor..'.angleX', 90)
            if actor ~= "FD4" then
                set(actor..'.angleY', -35)
            end
            setActorLayer(actor, "top")
            setActorAlpha(actor, 0)

            createdActors[actor] = true
        end
    end


        local shaders = { 
         {"color", "SwapManiaColor", {hueShift = 0,saturationBoost = 0,strength = 5,brightnessBoost= -0.05,blendOverlay = true}},--0.8 cyan --0.25 morado/naranja 0.45 degradado de 
        {"greyscale", "GreyscaleEffect", {strength = 0.75}},
        {"bars", "bars", {effect = 0.13,effect2 = 0, angle1 =-10 , angle2 = 0}},
        {"Sunrays", "Sunrays", {strength = 1,brightness = 1}},
        {"mirror", "BarrelBlurEffect", {zoom = 3, angle = 0, x = 0, y = 0, barrel = 0, dist = 0, doChroma = false}},
        {"bump", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = false}},
        {"mirror2", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, dist = 0}},
        {"bars2", "bars", {effect = 0.55,effect2 = 0,angle1 = 0}},
        {"mirror3", "BarrelBlurEffect", {zoom = 1, angle = 0, x = 0, y = 0, barrel = 0, doChroma = false}},
        {"pixel", "MosaicEffect", {strength = 0}},
        {"jitter", "JitterGlitchDS", {gAmnt = 0, scale = 0.5 , chaos = 0,speed = 1,opacity = 1}},-- 0 , 15 , 0.85
        {"fish", "EyeFishEffect", {power = 0.2}},
        {"blur", "AnotherBlur", {amt = 5}},
        {"Glitchy", "Glitchy", {AMT = 0, SPEED = 0.3}},
        {"ca", "goodchrom", {amount = 1}},
       
       -- {"GlitchWave", "GlitchWave", {greyscale = 1, wave = 15 , glitch = 0.01}},
        {"zoomblur", "zoomblur", {focusPower = 0, posX = -2}},
        {"bloom", "BloomEffect", {contrast = 1, brightness = -0.2}}

    }

    for _, shader in ipairs(shaders) do
        local name, effect, properties = shader[1], shader[2], shader[3]
        initShader(name, effect)
        setCameraShader('game', name)
        
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
    for _, sprite in ipairs(sprites) do
        makePerspectiveSprite(sprite[1], sprite[2], sprite[3], sprite[4], sprite[5])
        setObjectCamera(sprite[1], sprite[6])
        setActorScroll(0,0,sprite[1])
        if sprite[1] == "uno" or sprite[1] == "dos" or sprite[1] == "tres" or sprite[1] == "Shaggy" then
        set(sprite[1] .. ".angleX", 90)
        elseif sprite[1] == "punch" or sprite[1] == "punch2" or sprite[1] == "punch3" or sprite[1] == "punch4" then
            set(sprite[1] .. ".alpha", 0)
        end

    end
    setCameraShader('other', "Sunrays")
    setCameraShader('other', "ca")
    setCameraShader('other', "jitter")
    setCameraShader('other', "fish")
    setCameraShader('other', "mirror3")
end
function punchs(i,actor,alpha,valor,s,ease)
    if i then
        tween(actor, {alpha = alpha}, 0.001)
        tween(actor, {alpha = valor}, crochet*0.001*s,ease)
    else
        tween(actor, {angle = alpha}, 0.001)
        tween(actor, {angle = valor}, crochet*0.001*s,ease)
    end
end
function bloom(contrast,value1,speed,curStep,ease)
	setShaderProperty("bloom","contrast",contrast)
	tweenShader("bloom","contrast",value1,speed*0.001*curStep,ease)
end
function glitch(g,c,s,sp)
    setShaderProperty("jitter","gAmnt",g)
    setShaderProperty("jitter","chaos",c)
    setShaderProperty("jitter","scale",s)
    setShaderProperty("jitter","speed",sp)
end

local perlinX, perlinY, time = 0, 0, 0
local perlinSpeed = 8.25
local targetPerlinSpeed = perlinSpeed
local perlinSpeedLerpRate = 0
local perlinXRange, perlinYRange = 0.05, 0.05
local x, y, angle = 0, 0, 0
zoom = 1
local previousZoom = zoom
camFollowOff = true
cam = false
function update(elapsed)
    if curStep < 15 then
    hud(0, crochet, 1, 'cubeOut',0.1)
    end
    time = time + elapsed
    setShaderProperty("Sunrays","iTime",time)
    setShaderProperty("color","iTime",time/2)
   -- setShaderProperty("Glitchy","iTime",time)
   -- setShaderProperty("GlitchWave","iTime",time/2)
    setShaderProperty("jitter","iTime",time)
    if camFollowOff then
        set("defaultCamZoom", 0.6)
    elseif cam then
        set("defaultCamZoom", 1.1) 
        set("camFollow.x", get("boyfriend.x") + 390)
        set("camFollow.y", get("boyfriend.y") + 350)
    else
        set("defaultCamZoom", 0.67) 
        set("camFollow.x", get("dad.x") + 180)
        set("camFollow.y", get("dad.y") - 410)
    end

    x = lerp(x, 0, elapsed * 6)
    y = lerp(y, 0, elapsed * 6)
    angle = lerp(angle,0,elapsed*6)
    zoom = lerp(zoom, 1, elapsed*6)
    setShaderProperty('bump', 'zoom', zoom)
    if curStep >= 924 and curStep < 952 then
        blooms = lerp(blooms, 1, elapsed*6)
        setShaderProperty('bloom', 'contrast', blooms)
        pixel = lerp(pixel, 0, elapsed*6)
        setShaderProperty('pixel', 'strength', pixel)
    end
    if curStep < 544 or curStep >= 960 then
        if math.abs(zoom - previousZoom) > 0.01 then
            triggerEvent('screen shake', (stepCrochet*0.001)..',0.01')
        end
    end
    previousZoom = zoom

    blur = lerp(blur,0,elapsed*6)
    perlinSpeed = lerp(perlinSpeed, targetPerlinSpeed, elapsed * perlinSpeedLerpRate)

    perlinX = perlinX + elapsed * math.random() * perlinSpeed
    perlinY = perlinY + elapsed * math.random() * perlinSpeed

    local perlinOffsetX = (-0.5 + perlin(perlinX, 0, 0)) * perlinXRange
    local perlinOffsetY = (-0.5 + perlin(0, perlinY, 0)) * perlinYRange
    setShaderProperty('bump', 'zoom', zoom)
    setShaderProperty('bump', 'x', x + perlinOffsetX)
    setShaderProperty('bump', 'y', y + perlinOffsetY)
    setShaderProperty('bump', 'angle', angle)
    setShaderProperty('zoomblur', 'focusPower', blur)
    for actor, ejes in pairs(valores) do
        for eje, datos in pairs(ejes) do
            datos.valor = lerp(datos.valor, 0, elapsed * (datos.speed or 6))
            set(actor .. '.' .. eje, datos.valor)
        end
    end

end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then
        setShaderProperty('mirror',value,valor)
    end
    if tween then
        tweenShader('mirror',value2,valor2, speed*0.001*s,ease)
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
function startSong()
    tween("camHUD",{alpha = 1},crochet*0.007,"cubeIn")
    tweenShader('mirror3','barrel',-2,crochet*0.008,"cubeIn") 
end
function stepHit()
    if curStep >= 96 and curStep < 768 and curStep >= 960 then
        if curStep % 16 == 0 or curStep % 16 == 10 or curStep % 16 == 14 then
            zoom = 0.9
        end
    end
        for i = 1, #ENText do
            if curStep == ENText[i][1] then
                local actor = ENText[i][3]
                local text = ENText[i][2]
                setActorText(actor, ENText[i][2])
                setActorX(ENText[i][4], actor)
                setActorY(ENText[i][5], actor)
                tween(actor, {angleX = 0}, crochet * 0.001, "cubeOut")
                setActorAlpha(1, actor)

                if text == "GET" then
                    tween("FD1", {x = 860,angleY = -25}, crochet * 0.0005,"")
                elseif text == "READY" then
                    tween("FD2", {x = 800,angleY = -25}, crochet * 0.0005,"")
                elseif text == "TO GET" then
                    tween("FD3", {x = 800,angleY = -25}, crochet * 0.0005,"")
                elseif text == "UNMASKED" then
                    set("FD4.z", -250)set("FD4.angleY", -90)
                    tween("FD4", {z = 0,x = 800}, crochet * 0.008, "")
                    tween("FD4", {angleY = 0,y = 300}, crochet * 0.003, "cubeOut")
                    tween("FD4", {alpha = 0}, crochet * 0.004, "cubeIn")
                    for _, actorName in ipairs({"FD1", "FD2", "FD3"}) do
                        tween(actorName, {alpha = 0 , angleX = 90}, crochet * 0.002, "cubeOut")
                    end
                end
                if text == "I DON'T" then
                    punchs(true, "FD1", 1,0,3,"")
                    set("FD1.z", -250)
                    tween("FD1", {z = 0}, crochet * 0.001,"")
                elseif text == "EVEN" then
                    punchs(true, "FD2", 1,0,3,"")
                    set("FD2.z", -250)
                    tween("FD2", {z = 0}, crochet * 0.001,"")
                elseif text == "KNOW" then
                    punchs(true, "FD3", 1,0,3,"")
                    set("FD3.z", -250)
                    tween("FD3", {z = 0}, crochet * 0.001,"")
                elseif text == "WHAT YOU'RE" then
                     punchs(true, "FD4", 1,0,3,"")
                     set("FD4.z", 250)
                    tween("FD4", {z = 0,y = 350}, crochet * 0.001,"")
                    tween("FD4", {x = 1000}, crochet * 0.003,"")
                elseif text == "SUPPOSED" then
                    setActorScale(0.9, "FD5")
                    punchs(true, "FD5", 1,0,3,"")
                elseif text == "TO BE" then
                    punchs(true, "FD6", 1,0,3,"")
                    set("FD6.z", -250)
                    tween("FD6", {z = 0}, crochet * 0.001,"")
                elseif text == "YOU" then
                    punchs(true, "FD1", 1,0,4,"")
                    set("FD1.angleX", -90)
                    tween("FD1", {angleX = 0 , y =300}, crochet * 0.001,"cubeOut")
                elseif text == "LITTLE" then
                    punchs(true, "FD2", 1,0,4,"")
                    set("FD2.angleX", -90)
                    tween("FD2", {angleX = 0 , y =300}, crochet * 0.001,"cubeOut")
                elseif text == "WEIRD" then
                    punchs(true, "FD3", 1,0,4,"")
                    set("FD3.angleX", -90)
                    tween("FD3", {angleX = 0 , y =300}, crochet * 0.001,"cubeOut")
                elseif text == "WHATEVER" then
                    punchs(true, "FD4", 1,0,4,"")
                    set("FD4.angleX", -90)
                    tween("FD4", {angleX = 0 , y = 500}, crochet * 0.001,"cubeOut")
                end
            end

        end

        for i = 1, #colores do
        if curStep == colores[i][1] then
            setShaderProperty("color","hueShift",colores[i][2])
        end
    end
    if curStep >= 1642 and curStep < 1648 then
        if curStep % 2 == 0 then
            set("FD5.y",150)
        elseif curStep % 2 == 1 then
            set("FD5.y",500)
        end
    end

    if curStep == 8 then
        tween("Shaggy",{angleX = 0},crochet*0.002,"quadOut")
    end
    if curStep == 24 then
        tween("FD1",{alpha = 0},crochet*0.001,"quadOut")
        tween("FD2",{alpha = 0},crochet*0.001,"quadOut")
        tween("FD3",{alpha = 0},crochet*0.001,"quadOut")
        tween("Shaggy",{angleX = 0 , angleY = 90},crochet*0.001,"quadOut")
        tween("FD4",{z = -550,x = 50},crochet*0.008,"cubeOut")
        tween("FD4",{alpha = 0},crochet*0.0025,"cubeIn")
    elseif curStep == 32 then
        tweenShader('mirror3','barrel',0,crochet*0.002,"cubeOut") 
        targetPerlinSpeed = 2.25
        perlinSpeedLerpRate = 1.15
        flashCamera("hud","",crochet*0.002)
        tweenShader('bloom','brightness',0,crochet*0.003) 
        tweenShader('bars2','effect',0.35,crochet*0.002,"cubeOut") 
        tweenShader('blur','amt',0,crochet*0.004,"cubeOut") 
    elseif curStep == 76 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 80 then
       angle = -15
        tween("uno",{angleX = 0},crochet*0.0005,"quadOut")
        tweenShader('blur','amt',5,crochet*0.002,"cubeOut") 
    elseif curStep == 82 then
        tween("uno",{angleX = -90},crochet*0.0005,"quadIn")
    elseif curStep == 84 then
        angle = 15
        tween("dos",{angleX = 0},crochet*0.0005,"quadOut")
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
    elseif curStep == 86 then
        tween("dos",{angleX = -90},crochet*0.0005,"quadIn")
    elseif curStep == 88 then
        angle = -15
        tween("tres",{angleX = 0},crochet*0.0005,"quadOut")
         mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        tweenShader('bars2','effect',0,crochet*0.002,"cubeIn") 
    elseif curStep == 90 then
        tween("tres",{angleX = -90},crochet*0.0005,"quadIn")
    elseif curStep == 92 then
        tweenShader('bump','barrel',-2,crochet*0.001,"cubeIn") 
        mirror(false,true,"","zoom",0,4,1,crochet,"cubeIn")
        mirror(false,true,"","angle",0,100,1,crochet,"cubeIn")
        tweenShader('bloom','brightness',0.9,crochet*0.001,"cubeIn")
         tweenShader('greyscale','strength',0,crochet*0.001,"cubeIn")
         tweenShader('blur','amt',9,crochet*0.001,"cubeIn") 
    elseif curStep == 96 then
        setShaderProperty("ca","amount",0.3)
        tweenShader('blur','amt',0,crochet*0.002,"cubeOut") 
        tweenShader('fish','power',0,crochet*0.002,"cubeOut") 
        flashCamera("hud","",crochet*0.002)
         tweenShader('bump','barrel',0,crochet*0.002,"cubeOut") 
         mirror(true,true,"zoom","zoom",0.5,1,2,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-60,0,2,crochet,"cubeOut")
        tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut") 
        hud(1, crochet, 4, 'cubeOut')
    end
     if curStep == 1284 or curStep == 1300 then
        blur = 3
        setActorFlipX(1, "punch4")
        setActorFlipX(1, "punch3")
        set("punch3.x",-100)
        setValor('punch3',"angleY", 180)
        punchs(true, "punch3", 1,0,1.5,"")
    elseif curStep == 1288 or curStep == 1303 then
        blur = 3
        set("punch4.x",400)
        punchs(true, "punch4", 1,0,1.5,"")
        setValor('punch4',"angleY", 180)
    elseif curStep == 1290 or curStep == 1305 then
        blur = 3
        punchs(true, "punch3", 1,0,1.5,"")
        set("punch3.x",1050)
        setValor('punch3',"angleY", 180)
    end
    if curStep == 420 or curStep == 436 or curStep == 548 then
        blur = 3
        set("punch3.x",-100)
        setValor('punch3',"angleY", -180)
        punchs(true, "punch3", 1,0,1.5,"")
    elseif curStep == 423 or curStep == 439 then
        blur = 3
        punchs(true, "punch4", 1,0,1.5,"")
        setValor('punch4',"angleY", -180)
    elseif curStep == 426 or curStep == 442 then
        blur = 3
        punchs(true, "punch3", 1,0,1.5,"")
        set("punch3.x",1050)
        setValor('punch3',"angleY", -180)
    elseif curStep == 550 then
        punchs(true, "punch4", 1,0,1.5,"")
        set("punch4.x",1050)
        setValor('punch4',"angleY", -180)
    elseif curStep == 556 then
        punchs(true, "punch3", 1,0,1.5,"")
        set("punch3.x",400)
        setValor('punch3',"angleY", -180)
    elseif curStep == 568 then
        set("punch3.x",-100)
        setValor('punch3',"angleY", -180)
        punchs(true, "punch3", 1,0,1.5,"")
        mirror(true,true,"y","y",0.5,0,1,crochet,"cubeOut")
    elseif curStep == 572 then
         punchs(true, "punch4", 1,0,1.5,"")
        set("punch4.x",1050)
        setValor('punch4',"angleY", -180)
        mirror(true,true,"y","y",-0.5,0,1,crochet,"cubeOut")
    elseif curStep == 600 then
        tweenShader('greyscale','strength',1,crochet*0.002,"cubeIn") 
    elseif curStep == 576+32 or curStep == 1472 then
        tweenShader('greyscale','strength',0,crochet*0.001,"cubeOut")
        st(true,true,'fish','power','power',0.35,0,1,crochet,"cubeIn")
        glitch(0.08, 4, 0.5, 500)
        mirror(true,true,"zoom","zoom",3,2,1,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-60,0,1,crochet,"cubeOut")
        flashCamera("hud","",crochet*0.002)
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
    end
    if curStep == 676 or curStep == 1540 then
        setActorFlipX(0, "punch")
        setActorFlipX(0, "punch2")
        set("punch.x", 750)
        set("punch.angleY", -180)
        punchs(true, "punch", 1, 0, 1, "cubeIn")
        punchs(false, "punch", -180,0, 1, "cubeOut")
    elseif curStep == 679 or curStep == 1543 then
        set("punch2.x", 200)
        set("punch2.angleY", -180)
        punchs(true, "punch2", 1, 0, 1, "cubeIn")
        punchs(false, "punch2",-180,0, 1, "cubeOut")
        tween("punch", {angleY = -90 }, crochet * 0.0005, "cubeOut")
    elseif curStep == 681 or curStep == 1545 then
        tween("punch2", {angleY = -90 }, crochet * 0.0005, "cubeOut")
    elseif curStep == 682 or curStep == 1546 then
         tweenShader('blur','amt',5,crochet*0.0005,"cubeOut") 
        tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
        set("punch.x", 200)
        set("punch.alpha", 1)
        tween("punch", {x = -300}, crochet * 0.0005, "cubeIn")
    elseif curStep == 684 or curStep == 1548 then
        set("punch2.x", 500)
        setValor('punch2',"angleY", -90)
        punchs(true, "punch2", 1, 0, 1, "cubeIn")
        tweenShader('blur','amt',0,crochet*0.0005,"cubeOut")
        tweenShader('bars2','effect',0,crochet*0.001,"cubeIn") 
    elseif curStep == 692 or curStep == 1556 then
        set("punch2.x", 200)
        set("punch2.angleY", -180)
        punchs(true, "punch2", 1, 0, 1, "cubeIn")
        punchs(false, "punch2",0,180, 1, "cubeOut")
        tweenShader('blur','amt',5,crochet*0.0005,"cubeOut")
        tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
    elseif curStep == 695 or curStep == 1559 then
        set("punch.x", 750)
        set("punch.angleY", -180)
        punchs(true, "punch", 1, 0, 0.75, "cubeIn")
        punchs(false, "punch", 180,0, 1, "cubeOut")
        tweenShader('blur','amt',0,crochet*0.0005,"cubeOut")
        tweenShader('bars2','effect',0,crochet*0.0005,"cubeOut") 
    elseif curStep == 698 or curStep == 1562 then
        punchs(true, "punch", 1, 1, 0.1, "cubeOut")
        punchs(false, "punch", 0,-180, 1, "cubeOut")
        tween("punch", {x = 100}, crochet * 0.0005, "cubeIn")
    elseif curStep == 700 or curStep == 1564 then
        punchs(true, "punch", 1, 0, 1, "")
         tweenShader('blur','amt',5,crochet*0.0005,"cubeOut") 
        tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
    elseif curStep == 702 or curStep == 1566 then
        tweenShader('blur','amt',0,crochet*0.0005,"cubeIn") 
        tweenShader('bars2','effect',0,crochet*0.0005,"cubeIn")
    elseif curStep == 736  then
        tweenShader('mirror3','barrel',1,crochet*0.006,"cubeIn") 
        tweenShader('greyscale','strength',1,crochet*0.001,"cubeOut") 
     elseif curStep == 1600 then
        tweenShader('mirror3','barrel',1,crochet*0.008,"cubeIn") 
        tweenShader('greyscale','strength',1,crochet*0.001,"cubeOut") 
    end
    if curStep == 760 then
          tweenShader('mirror3','barrel',0,crochet*0.001,"cubeOut") 
            mirror(false,true,"","zoom",0,0,2,crochet,"cubeIn")
            tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn")
            tweenShader('greyscale','strength',0,crochet*0.002,"cubeIn")
    elseif curStep == 768 then
        hud(0, crochet, 4, '')
            mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
            tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut")
    elseif curStep == 792 then
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        mirror(true,true,"y","y",0.5,0,1,crochet,"cubeOut")
        st(true,true,'mirror3','barrel','barrel',-1,0,1,crochet,"cubeOut")
        tweenShader('fish','power',0.2,crochet*0.0005,"cubeOut") 
        tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
    elseif curStep == 794 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
         tweenShader('fish','power',0,crochet*0.0005,"cubeIn") 
        tweenShader('bars2','effect',0,crochet*0.0005,"cubeIn") 
    elseif curStep == 796 then
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        mirror(true,true,"y","y",-0.5,0,1,crochet,"cubeOut")
        st(true,true,'mirror3','barrel','barrel',-1,0,1,crochet,"cubeOut")
        tweenShader('fish','power',0.2,crochet*0.0005,"cubeOut") 
    elseif curStep == 798 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
        tweenShader('fish','power',0,crochet*0.0005,"cubeIn")
    elseif curStep == 800 then
        tweenShader('fish','power',0.1,crochet*0.001,"")
    elseif curStep == 808 then
        y,angle = 0.2,15
        st(true,true,'color','hueShift','hueShift',0.8,1,1,crochet,"linear")
    elseif curStep == 812 then
        y,angle =-0.2,-15
        st(true,true,'color','hueShift','hueShift',0.25,0,1,crochet,"linear")
         mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
    elseif curStep == 814 then
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeIn")
    elseif curStep == 816 then
        bloom(2,1,crochet,2,"cubeOut")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
    elseif curStep == 824 then
        tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn")
    elseif curStep == 828 then
        mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
        tweenShader('greyscale','strength',1,crochet*0.001,"cubeIn")
        tweenShader('mirror3','barrel',-0.5,crochet*0.001,"cubeIn")
    elseif curStep == 832 then
        camFollowOff = false
        cam = false
         setProperty('', 'cameraSpeed', 3.5)
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut")
    end
    if curStep == 416 or curStep == 472 or curStep == 1280 or curStep == 1344 then
        camFollowOff = false
        cam = false
         setProperty('', 'cameraSpeed', 3.5)
    elseif curStep == 448 or curStep == 480 or curStep == 1312 or curStep == 1408 then
        camFollowOff = true
         setProperty('', 'cameraSpeed', 1)
    elseif curStep == 476 or curStep == 848 or curStep == 860 or curStep == 872 or curStep == 888 or curStep == 904 or curStep == 920 or curStep == 944 or curStep == 1376 then
         cam = true
    elseif curStep == 856 or curStep == 864 or curStep == 880 or curStep == 896 or curStep == 912 or curStep == 928 then
        cam = false
    end
    if curStep == 856 then
        y = 0.25
        glitch(0.08, 4, 0.5, 500)
        bloom(2,1,crochet,1,"cubeOut")
        tweenShader('mirror3','barrel',0,crochet*0.0005,"cubeOut")
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.0005,"cubeOut")
        mirror(true,true,"angle","angle",-15,0,1,crochet,"cubeOut")
    elseif curStep == 858 or curStep == 862 then
        tweenShader('greyscale','strength',1,crochet*0.0005,"cubeIn")
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeIn")
    elseif curStep == 860 then
        y = -0.25
        bloom(2,1,crochet,1,"cubeOut")
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.0005,"cubeOut")
        mirror(true,true,"angle","angle",15,0,1,crochet,"cubeOut")
    elseif curStep == 864 then
         st(true,true,'mirror2','x','x',0,1,1,crochet,"cubeOut")
    elseif curStep == 896 or curStep == 912 then
        y = 0.3
        setShaderProperty("jitter","gAmnt",0.075)
        bloom(2,1,crochet,1,"cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.001,"cubeOut")
    elseif curStep == 900 or curStep == 908 or curStep == 916 then
        y = -0.3
        bloom(2,1,crochet,1,"cubeOut")
        tweenShader('greyscale','strength',1,crochet*0.001,"cubeIn")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 904 then
        y = 0.3
         st(true,true,'mirror2','dist','dist',-0.35,0,2,crochet,"")
        bloom(2,1,crochet,1,"cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
    elseif curStep == 920 then
        y = 0.3
         st(true,true,'mirror2','dist','dist',-0.3,-0.3,2,crochet,"")
        bloom(2,1,crochet,1,"cubeOut")
        tweenShader('greyscale','strength',0,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
    elseif curStep == 924 then
         y = -0.3
         tweenShader('bloom','brightness',1,crochet*0.001,"cubeIN")
        bloom(2,1,crochet,1,"cubeOut")
    elseif curStep == 928 then
       tweenShader('greyscale','strength',0.5,crochet*0.001,"cubeOut")
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut")
    elseif curStep == 934 or curStep == 938 then
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeIn")
    elseif curStep == 936 or curStep == 940 then
        mirror(false,true,"","zoom",0,1.5,0.5,crochet,"cubeOut")
    end
    if curStep == 936 or curStep == 948 then
        tweenShader('jitter','gAmnt',1,crochet*0.0005,"cubeOut")
        tweenShader('jitter','chaos',-4,crochet*0.0005,"cubeOut")
        tweenShader('jitter','scale',15,crochet*0.0005,"cubeOut")
    elseif curStep == 940 then
        setShaderProperty("jitter","gAmnt",0.075)
        setShaderProperty("jitter","chaos",1)
        setShaderProperty("jitter","scale",10)
    elseif curStep == 944 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 952 then
        tweenShader('jitter','gAmnt',0.4,crochet*0.001,"cubeOut")
        tweenShader('jitter','scale',10,crochet*0.001,"cubeOut")
        tweenShader('jitter','chaos',0,crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,180,1,crochet,"cubeOut")
    elseif curStep == 956 then
        tweenShader('jitter','chaos',-4,crochet*0.0007,"cubeIn")
        tweenShader('jitter','gAmnt',1,crochet*0.0007,"cubeIn")
        tweenShader('jitter','scale',15,crochet*0.0007,"cubeIn")
    elseif curStep == 960 then
        camFollowOff = true
        
         setProperty('', 'cameraSpeed', 1)
        setShaderProperty("mirror2","dist",0)
        glitch(0, 1, 10, 1)
       -- removeCameraShader('game', "jitter")
        setShaderProperty('pixel', 'strength', 0)
        --removeCameraShader('game', "pixel")
        tweenShader('greyscale','strength',0,crochet*0.002,"cubeOut") 
        tweenShader('fish','power',0,crochet*0.002,"cubeOut") 
        flashCamera("hud","",crochet*0.002)
        tweenShader('bump','barrel',0,crochet*0.002,"cubeOut") 
        mirror(true,true,"zoom","zoom",0.5,1,2,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-60,0,2,crochet,"cubeOut")
        hud(1, crochet, 4, 'cubeOut')
        setShaderProperty("color","hueShift",0.25)
    elseif curStep == 1217 then
        setShaderProperty("color","hueShift",0.25)
    elseif curStep == 1344 then
        setShaderProperty("color","hueShift",1.1)
    elseif curStep == 1352 or curStep == 1355 or curStep == 1370 then
        y = -0.5
    elseif curStep == 1356 or curStep == 1368 or curStep == 1372  then
        y = 0.5
    elseif curStep == 1428 or curStep == 1436 then
        mirror(true,true,"y","y",-0.5,0,1,crochet,"cubeOut")
    elseif  curStep == 1424 or curStep == 1432 then
        mirror(true,true,"y","y",0.5,0,1,crochet,"cubeOut")
    elseif curStep == 1472 then
         setShaderProperty("pixel","strength",0)
          setShaderProperty("bars2","effect",0)
          setShaderProperty("mirror3","y",0)
    end
    if curStep == 1632 then
        tweenShader('mirror3','barrel',0,crochet*0.001,"cubeOut")
    elseif curStep == 1640 then
        setShaderProperty("jitter","gAmnt",0.075)
        setShaderProperty("jitter","chaos",-4)
        setShaderProperty("jitter","scale",20)
    elseif curStep == 1640 then
        tweenShader('pixel','strength',10,crochet*0.001,"cubeIn")
    elseif curStep == 1648 then
         tweenShader('pixel','strength',0,crochet*0.001,"cubeOut")
    elseif curStep == 1650 then
        tweenShader('jitter','gAmnt',1,crochet*0.0005,"cubeOut")
        tweenShader('jitter','scale',15,crochet*0.0005,"cubeOut")
    elseif curStep == 1652 then
        setShaderProperty("mirror2","zoom",2)
    elseif curStep == 1656 then
        y = 0.5
        setShaderProperty("mirror2","zoom",1)
        st(true,true,'mirror3','barrel','barrel',-1,0,1,crochet,"cubeOut")
        glitch(0, 0.5,10, 500)
    elseif curStep == 1660 then
        y = -0.2
        st(true,true,'mirror3','barrel','barrel',-1,0,1,crochet,"cubeOut")
    elseif curStep == 1680 then
        bloom(4,1,crochet,2,"cubeOut")
    elseif curStep == 1688 then
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
    elseif curStep == 1692 then
        mirror(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
    elseif curStep == 1696 then
        angle = 15
        glitch(0.08, 4, 0.5, 500)
        triggerEvent('screen shake', (stepCrochet*0.008)..',0.02')
        bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
   
    elseif curStep == 1700 then
        tweenShader('fish','power',5,crochet*0.0015,"cubeIn") 
        mirror(false,true,"","zoom",0,2,1.5,crochet,"cubeIn")
        tweenShader('bloom','brightness',-1,crochet*0.001,"cubeIn") 
    end
    if curStep >= 1616 and curStep < 1681 then
        if curStep % 16 == 0 then
            mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        elseif curStep % 16 == 12 then
            mirror(false,true,"","zoom",0,0.6,1,crochet,"cubeIn")
        end

    end
    if curStep >= 832 and curStep < 856 or curStep >= 864 and curStep < 897 then --920
            if curStep % 8 == 0 then
            bloom(2,1,crochet,1,"cubeOut")
            tweenShader('mirror3','barrel',0,crochet*0.0005,"cubeOut")
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
            tweenShader('greyscale','strength',0,crochet*0.0005,"cubeOut")
        elseif curStep % 8 == 4 then
            mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
            tweenShader('greyscale','strength',1,crochet*0.001,"cubeIn")
            tweenShader('mirror3','barrel',-0.5,crochet*0.001,"cubeIn")
        end
        if curStep % 16 == 0 then
            mirror(true,true,"angle","angle",15,0,1,crochet,"cubeOut")
        elseif curStep % 16 == 4 or curStep % 16 == 12 then
            triggerEvent('screen shake', (stepCrochet*0.001)..',0.005')
        elseif curStep % 16 == 8 then
            mirror(true,true,"angle","angle",-15,0,1,crochet,"cubeOut")
        end
    end
    if curStep >= 864 and curStep < 920 then
        if curStep % 16 == 4 then
            st(true,true,'mirror2','x','x',1,2,1,crochet,"cubeIn")
        elseif curStep % 16 == 12 then
            st(true,true,'mirror2','x','x',2,3,1,crochet,"cubeIn")
        end
    end
    if curStep >= 928 and curStep < 952 then
        if curStep % 2 == 0 then
            zoom,pixel,blooms = 0.75, 25,2
        end

    end
     if curStep >= 952 and curStep < 960 or curStep >= 1640 and curStep < 1648 then
        if curStep % 2 == 0 then
            setShaderProperty("bloom","contrast",0)
        elseif curStep % 2 == 1 then
            setShaderProperty("bloom","contrast",1)
        end

    end
    parte1(96,true)
    parte1(960,false)
    parte2(160,true)
    parte2(1024,false)
    parte3punchs(160+64,true,true)
    parte3punchs(1088,true,true)
    parte3punchs(288,false,true)
    parte3punchs(1152,false,true)
    parte4(352)
    parte4(352+32)
    parte4(1216)
    parte4(1248)
    punchsblancos(352+64,true)
    punchsblancos(1280,false)
    parte5(352+64+64)
    parte5(352+64+64+32)
    parte5(1344)
    parte5(1376)
    parte6(544,true,true)
    parte6(576,true,true)
    parte6(1408,false,true)
    parte6(1440,false,false)
    parte3punchs(576+32,true,false)
    parte3punchs(576+32+64,false,false)


    parte3punchs(1472,true,false)
    parte3punchs(1536,false,false)
end
function parte1(s,q)
    if curStep == s+8 then
        glitch(0.08, 4, 0.5, 500)
        tweenActorColor('dadCharacter0',255,255,255,0,0,0,crochet*0.001, 'cubeOut')
        tweenActorColor('dadCharacter1',255,255,255,0,0,0,crochet*0.001, 'cubeOut')
        tweenActorColor('boyfriend',255,255,255,0,0,0,crochet*0.001, 'cubeOut')
         mirror(true,true,"zoom","zoom",0.2,1.25,1,crochet,"cubeOut")
        y,angle = 0.3,15 bloom(4,1,crochet,2,"cubeOut")
        st(true,true,'mirror2','dist','dist',0,-0.3,1,crochet,"cubeOut")
        if q then
            st(true,true,'color','hueShift','hueShift',0.8,1,1,crochet,"linear")
        else
            st(true,true,'color','hueShift','hueShift',-0.1,0.25,1,crochet,"linear")
        end
    elseif curStep == s+12 then
        mirror(true,true,"zoom","zoom",0.2,1.25,0.5,crochet,"cubeOut")
        y,angle = -0.3,-15 bloom(4,1,crochet,2,"cubeOut")
        st(true,true,'mirror2','dist','dist',0,-0.3,1,crochet,"cubeOut")
        if q then
            st(true,true,'color','hueShift','hueShift',0.25,0,1,crochet,"linear")
        else
            st(true,true,'color','hueShift','hueShift',0.5,0.25,1,crochet,"linear")
        end
    elseif curStep == s+14 then
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")
    elseif curStep == s+16 then
        glitch(0, 1, 10, 1)
        tweenActorColor('dadCharacter0',0,0,0,255,255,255,crochet*0.001, 'cubeOut')
        tweenActorColor('dadCharacter1',0,0,0,255,255,255,crochet*0.001, 'cubeOut')
        tweenActorColor('boyfriend',0,0,0,255,255,255,crochet*0.001, 'cubeOut')
        tweenShader('mirror2','dist',0,crochet*0.001,"cubeOut") 
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    elseif curStep == s+24 then
        angle,blur = 15,2.5
         setShaderProperty("mirror2","x",0)
         tweenShader('fish','power',0.2,crochet*0.001,"cubeOut") 
          tweenShader('mirror2','x',1,crochet*0.001,"cubeOut") 
        mirror(false,true,"","zoom",0,2.5,1,crochet,"cubeOut")
    elseif curStep == s+28 then
        angle,blur = -15,2.5
        tweenShader('mirror2','x',2,crochet*0.001,"cubeOut") 
        mirror(false,true,"","zoom",0,3,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,-25,1,crochet,"cubeIn")
        bloom(1,0,crochet,1,"cubeIn")
        tweenShader('blur','amt',9,crochet*0.001,"cubeIn") 
        if q then
        st(true,true,'color','hueShift','hueShift',0.25,0,1,crochet,"cubeIn")
        else
            st(true,true,'color','hueShift','hueShift',0.5,0.25,1,crochet,"cubeIn")
        end
    elseif curStep == s+30 then
        tweenShader('bump','barrel',-2,crochet*0.0005,"cubeIn") 
    elseif curStep == s+32 then
        tweenShader('blur','amt',0,crochet*0.001,"cubeOut") 
        if q then
        tweenShader('color','hueShift',0,crochet*0.001,"cubeOut")
        end 
        bloom(4,1,crochet,2,"cubeOut")
         tweenShader('bump','barrel',0,crochet*0.002,"cubeOut") 
        tweenShader('fish','power',0,crochet*0.002,"cubeOut") 
         mirror(true,true,"zoom","zoom",0.5,1,2,crochet,"cubeOut")
        mirror(true,true,"angle","angle",60,0,2,crochet,"cubeOut")
    elseif curStep == s+40 then
        setShaderProperty("mirror2","x",0)
        st(true,true,'mirror2','dist','dist',0,-0.3,1,crochet,"cubeOut")
        glitch(0.08, 4, 0.5, 500)
        mirror(true,true,"zoom","zoom",0.2,1.25,1,crochet,"cubeOut")
        y,angle = -0.3,-15 bloom(4,1,crochet,2,"cubeOut")
        if q then
            st(true,true,'color','hueShift','hueShift',0.8,1,1,crochet,"linear")
        else
            st(true,true,'color','hueShift','hueShift',-0.1,0.25,1,crochet,"linear")
        end
    elseif curStep == s+44 then
        mirror(true,true,"zoom","zoom",0.2,1.25,0.5,crochet,"cubeOut")
        y,angle = 0.3,15 bloom(4,1,crochet,2,"cubeOut")
        st(true,true,'mirror2','dist','dist',0,-0.3,1,crochet,"cubeOut")
        if q then
            st(true,true,'color','hueShift','hueShift',0.25,0,1,crochet,"linear")
        else
            st(true,true,'color','hueShift','hueShift',0.5,0.25,1,crochet,"linear")
        end
    elseif curStep == s+46 then
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")
    elseif curStep == s+48 then
        glitch(0, 0, 10, 1)
        tweenShader('mirror2','dist',0,crochet*0.001,"cubeOut") 
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    elseif curStep == s+56 then
        angle,blur = -15,2.5
        tweenShader('fish','power',0.2,crochet*0.001,"cubeOut") 
        mirror(false,true,"","zoom",0,2.5,1,crochet,"cubeOut")
    elseif curStep == s+60 then
        angle,blur = 15,2.5 
        tweenShader('blur','amt',9,crochet*0.001,"cubeIn") 
        if q then
        st(true,true,'color','hueShift','hueShift',0.25,0,1,crochet,"cubeIn")
        else
            st(true,true,'color','hueShift','hueShift',0.5,0.25,1,crochet,"cubeIn")
        end
        tweenShader('bump','barrel',-2,crochet*0.001,"cubeIn") 
        mirror(false,true,"","zoom",0,10,1,crochet,"cubeIn")
        mirror(false,true,"","angle",0,-100,1,crochet,"cubeIn")
    elseif curStep == s+64 then
        tweenShader('blur','amt',0,crochet*0.002,"cubeOut") 
        tweenShader('bump','barrel',0,crochet*0.002,"cubeOut") 
        if q then
        tweenShader('color','hueShift',0,crochet*0.001,"cubeOut") 
        end
        tweenShader('fish','power',0,crochet*0.002,"cubeOut") 
        mirror(true,true,"zoom","zoom",0.5,1,1,crochet,"cubeOut")
        mirror(true,true,"angle","angle",60,0,1,crochet,"cubeOut")
        bloom(4,1,crochet,2,"cubeOut")
    end
end
function parte2(s,q)
    if curStep == s+4 then
        set("ph.angleX",0)
        set("ph.y",950)
        tween("ph",{y = 120},crochet*0.001,"cubeIn")
        tweenShader('bump','barrel',-1,crochet*0.001,"cubeIn") 
        mirror(false,true,"","zoom",0,0.4,1,crochet,"cubeIn")
    elseif curStep == s+8 then
        setValor('ph',"angleY", 65)
        tweenShader('bump','barrel',0,crochet*0.001,"cubeOut")
    elseif curStep == s+10 then 
        setValor('ph',"angleY", -65)
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
    elseif curStep == s+12 then
        set("ph.angle",-180)
        tween("ph",{angle = 0},crochet*0.001,"cubeOut")
        tween("ph",{z = 200},crochet*0.0005,"cubeOut")
        tweenShader('mirror2','dist',-0.3,crochet*0.0005,"cubeOut")
        st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1.5,0.5,crochet,"cubeOut")
        mirror(true,true,"angle","angle",180,0,1,crochet,"cubeOut")
    elseif curStep == s+14 then 
        tween("ph",{z = 0},crochet*0.0005,"cubeIn")
        --tween("ph",{angle = 0},crochet*0.0005,"cubeIn")
        tweenShader('mirror2','dist',0,crochet*0.0005,"cubeIn")
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")
    elseif curStep == s+16 then
        tween("ph",{angleX = 90},crochet*0.001,"cubeOut")
        mirror(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        bloom(4,1,crochet,2,"cubeOut")
    elseif curStep == s+24 then
        if q then
        st(true,true,'color','hueShift','hueShift',0.7,1,1,crochet,"linear")
        else
            st(true,true,'color','hueShift','hueShift',0,0.25,1,crochet,"linear")
        end
         tweenActorColor('dadCharacter0',255,255,255,0,0,0,crochet*0.001, 'cubeOut')
        tweenActorColor('dadCharacter1',255,255,255,0,0,0,crochet*0.001, 'cubeOut')
        tweenActorColor('boyfriend',255,255,255,0,0,0,crochet*0.001, 'cubeOut')
        tweenShader('bars2','effect',0.2,crochet*0.001,"cubeOut") 
        tweenShader('fish','power',0.2,crochet*0.001,"cubeOut") 
        mirror(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,15,1,crochet,"cubeOut")
        tweenShader('blur','amt',3,crochet*0.001,"cubeOut") 
    elseif curStep == s+28 then
        if q then
        st(true,true,'color','hueShift','hueShift',0.2,0,1,crochet,"cubeIn")
        else
            st(true,true,'color','hueShift','hueShift',0.5,0.25,1,crochet,"cubeIn")
        end
         tweenShader('blur','amt',9,crochet*0.001,"cubeIn") 
        tweenShader('fish','power',0.35,crochet*0.0005,"cubeOut") 
        tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        mirror(false,true,"","angle",0,-15,0.5,crochet,"cubeOut")
        tweenActorColor('dadCharacter0',0,0,0,255,255,255,crochet*0.001, 'cubeIn')
        tweenActorColor('dadCharacter1',0,0,0,255,255,255,crochet*0.001, 'cubeIn')
        tweenActorColor('boyfriend',0,0,0,255,255,255,crochet*0.001, 'cubeIn')
    elseif curStep == s+30 then
        tweenShader('bloom','brightness',0.9,crochet*0.0005,"cubeIn") 
        tweenShader('bars2','effect',0,crochet*0.0005,"cubeIn") 
        tweenShader('fish','power',0,crochet*0.0005,"cubeIn") 
        mirror(false,true,"","angle",0,120,0.5,crochet,"cubeIn")
    elseif curStep == s+32 then
        tweenShader('blur','amt',0,crochet*0.002,"cubeOut") 
        tweenShader('bloom','brightness',0,crochet*0.002,"cubeOut") 
        mirror(true,true,"zoom","zoom",0.5,1,2,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-60,0,2,crochet,"cubeOut")
        bloom(4,1,crochet,2,"cubeOut")
    elseif curStep == s+44 then
        tweenShader('greyscale','strength',1,crochet*0.001,"quadIn") 
        tweenShader('fish','power',0.35,crochet*0.001,"quadIn") 
        mirror(false,true,"","zoom",0,2,1,crochet,"quadIn")
    elseif curStep == s+56 then
        tweenShader('bloom','brightness',0.9,crochet*0.002,"cubeIn") 
        tweenShader('greyscale','strength',0,crochet*0.002,"cubeIn") 
        tweenShader('fish','power',0.7,crochet*0.002,"cubeIn") 
        mirror(false,true,"","zoom",0,6,2,crochet,"cubeIn")
        mirror(false,true,"","angle",0,120,2,crochet,"cubeIn")
    elseif curStep == s+64 then
        st(true,true,'fish','power','power',0.35,0,1,crochet,"cubeIn")
        glitch(0.08, 4, 0.5, 500)
        mirror(true,true,"zoom","zoom",3,2,1,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-60,0,1,crochet,"cubeOut")
        flashCamera("hud","",crochet*0.002)
        setShaderProperty("color","hueShift",1.1)
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
    end
end
lol = 1
function parte3punchs(s,qso,punch)
    if qso then
        if curStep == s then 
            setProperty('', 'cameraSpeed', 3.5)
            camFollowOff = false
            cam = false
            hud(0, crochet, 1, 'cubeOut')
            mirror(false,true,"","zoom",0,0.5,1,crochet,"cubeIn")
            mirror(true,true,"y","y",0,2,1,crochet,"cubeIn")
        elseif curStep == s+4  then
            bloom(4,1,crochet,1,"cubeOut")
            st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
            if punch then
                tweenShader('blur','amt',5,crochet*0.0005,"cubeOut")
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            end
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
        elseif curStep == s+6 then
            tweenShader('fish','power',0.2,crochet*0.001,"cubeOut") 
            tweenShader('blur','amt',0,crochet*0.0005,"cubeOut")
            tweenShader('bars2','effect',0,crochet*0.001,"cubeOut") 
            mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        elseif curStep == s+8 then
            flashCamera("other","",crochet*0.001)
        elseif curStep == s+24 then
            tweenShader('bloom','brightness',0.9,crochet*0.002,"quadIn") 
        end
    else
        if curStep == s then 
            camFollowOff = false
            setProperty('', 'cameraSpeed', 3.5)
            cam = false
            set("punch.x",500)
            setActorFlipX(1,"punch")
            tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
            mirror(true,true,"zoom","zoom",1.5,2,1,crochet,"cubeOut")
            mirror(true,true,"angle","angle",-65,0,1,crochet,"cubeOut")
            tweenShader('greyscale','strength',1,crochet*0.001,"cubeOut") 
            tweenShader('bars2','effect',0.25,crochet*0.001,"cubeOut") 
        elseif curStep == s+8  then
            flashCamera("other","",crochet*0.001)
            setShaderProperty("greyscale","strength",0)
            setShaderProperty("bars2","effect",0)
        end
    end
    if curStep == s+20 then
            bloom(4,1,crochet,1,"cubeOut")
            st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
            if punch then
                 tweenShader('blur','amt',5,crochet*0.0005,"cubeOut")
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            end
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        elseif curStep == s+22 then
             tweenShader('blur','amt',0,crochet*0.0005,"cubeOut")
            tweenShader('fish','power',0.2,crochet*0.001,"cubeOut") 
            tweenShader('bars2','effect',0,crochet*0.001,"cubeOut") 
            mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        elseif curStep == s+40 then
            flashCamera("other","",crochet*0.001)
        elseif curStep == s+54 then
            tweenShader('bloom','brightness',0.9,crochet*0.002,"quadIn") 
    end
    if curStep == s+10  then
        tweenShader('fish','power',0,crochet*0.0005,"cubeIn") 
        mirror(true,true,"x","x",0,1,0.45,crochet,"cubeIn")
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")
    elseif curStep == s+26 then
        tweenShader('fish','power',0,crochet*0.0005,"cubeIn") 
        if qso then
            mirror(true,true,"x","x",0,-1,0.45,crochet,"cubeIn")
        else
            mirror(true,true,"x","x",0,1,0.45,crochet,"cubeIn")
        end
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")

    elseif curStep == s+12 or curStep == s+28 then
        angle = 15
        mirror(true,true,"x","x",0,0,0.01,crochet,"cubeOut")
        st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
           if punch then
             tweenShader('blur','amt',5,crochet*0.0005,"cubeOut")
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            end
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
    elseif curStep == s+14 then
        tweenShader('bloom','brightness',0.9,crochet*0.0005,"cubeIn") 
        tweenShader('fish','power',0.35,crochet*0.0005,"cubeIn")  
    elseif curStep == s+16 then
         tweenShader('blur','amt',0,crochet*0.0005,"cubeOut")
        setShaderProperty("bars2","effect",0)
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
        flashCamera("other","",crochet*0.001)
        mirror(false,true,"","zoom",0,2,0.5,crochet,"quadOut")
        if qso then
            mirror(true,true,"angle","angle",-90,-180,0.75,crochet,"quadOut")
        else
            mirror(true,true,"angle","angle",-90,0,0.75,crochet,"quadOut")
        end
        tweenShader('fish','power',0,crochet*0.001,"cubeIn") 
    elseif curStep == s+18 or curStep == s+50 then
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")
        mirror(true,true,"y","y",0,2,0.5,crochet,"cubeIn")
    elseif curStep == s+30 then
        mirror(false,true,"","zoom",0,3,0.5,crochet,"cubeIn")
        mirror(false,true,"","angle",0,45,0.5,crochet,"cubeIn")
        tweenShader('fish','power',0.5,crochet*0.0005,"cubeIn")  
    elseif curStep == s+32 then
        cam = true
        mirror(true,true,"y","y",0,2,1,crochet,"cubeIn")
        st(true,true,'fish','power','power',0.35,0,1,crochet,"cubeIn")
        mirror(true,true,"zoom","zoom",2,0.5,1,crochet,"cubeIn")
        mirror(true,true,"angle","angle",-65,0,1,crochet,"cubeOut")
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
        flashCamera("other","",crochet*0.001)
        tweenShader('bars2','effect',0,crochet*0.0005,"cubeOut") 
         tweenShader('blur','amt',0,crochet*0.0005,"cubeOut")
    elseif curStep == s+36 or curStep == s+52 then
        st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
    elseif curStep == s+38 then
        tweenShader('fish','power',0.2,crochet*0.0005,"quadIn") 
        mirror(false,true,"","zoom",0,2,1,crochet,"quadIn")
    elseif curStep == s+42 or curStep == s+58 then
        tweenShader('fish','power',0,crochet*0.0005,"cubeIn")  
        mirror(true,true,"x","x",0,1,0.45,crochet,"cubeIn")
        mirror(false,true,"","zoom",0,0.5,0.5,crochet,"cubeIn")
    elseif curStep == s+44 then
        angle = 15
        mirror(true,true,"x","x",0,0,0.01,crochet,"cubeOut")
        st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1,0.9,crochet,"cubeOut")
    elseif curStep == s+46 then
        tweenShader('fish','power',0.5,crochet*0.00045,"cubeIn")  
    elseif curStep == s+48 then
        mirror(true,true,"angle","angle",-90,0,0.75,crochet,"cubeOut")
        st(true,true,'fish','power','power',0.35,0,1,crochet,"cubeIn")
        setShaderProperty("mirror","zoom",2)
        flashCamera("other","",crochet*0.001)
    end
    if curStep == s+56 then
        tweenShader('fish','power',0.2,crochet*0.0005,"cubeOut") 
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
    elseif curStep == s+60 then
        angle = 15
        tweenShader('fish','power',0.2,crochet*0.001,"cubeIn") 
        mirror(true,true,"x","x",0,0,0.01,crochet,"cubeOut")
        st(true,true,'mirror3','barrel','barrel',-2,0,1,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,6,1,crochet,"cubeIn")
        mirror(false,true,"","angle",0,120,1,crochet,"cubeIn")
    elseif curStep == s+64 then
         camFollowOff = true
         setProperty('', 'cameraSpeed', 1)
        if qso == false then
        hud(1, crochet, 4, 'cubeOut')
        glitch(0, 1, 10, 1)
        setShaderProperty("color","hueShift",0)
        tweenShader('fish','power',0,crochet*0.002,"cubeOut") 
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
        flashCamera("hud","",crochet*0.001)
        mirror(true,true,"zoom","zoom",0.2,1,2,crochet,"cubeOut")
        mirror(true,true,"angle","angle",-90,0,2,crochet,"cubeOut")
        end
    end
    if punch then
        local dir = qso and 1 or -1 

        if curStep == s+4 then 
            set("punch.angleY", -180 * dir)
            punchs(true, "punch", 1, 0, 1, "cubeIn")
            punchs(false, "punch", -180 * dir, 0, 1, "cubeOut")
        elseif curStep == s+6 then
          tween("punch", {angleY = -90* dir}, crochet * 0.0005, "cubeOut")
        elseif curStep == s+12 then
            setActorFlipX(1, "punch")
            setActorFlipX(1, "punch2")
            set("punch.x", 750)
            set("punch.angleY", -180 * dir)
            punchs(true, "punch", 1, 0, 1, "cubeIn")
            punchs(false, "punch", 180 * dir, 0, 1, "cubeOut")
        elseif curStep == s+14 then
            set("punch2.angleY", -180 * dir)
            punchs(true, "punch2", 1, 0, 1, "cubeIn")
            punchs(false, "punch2", 180 * dir, 0, 1, "cubeOut")
          tween("punch", {angleY = -90* dir}, crochet * 0.0005, "cubeOut")
        elseif curStep == s+16 then
            tween("punch2", {angleY = -90 * dir}, crochet * 0.0005, "cubeOut")
        elseif curStep == s+22 then
            tween("punch", {angleY = 90 * dir}, crochet * 0.0005, "cubeOut")
        elseif curStep == s+20 then
            set("punch.x", 500)
            set("punch.angleY", 180 * dir)
            punchs(true, "punch", 1, 0, 1, "cubeIn")
            punchs(false, "punch", 0, -180 * dir, 1, "cubeOut")
        elseif curStep == s+28 then
            setActorFlipX(0, "punch")
            setActorFlipX(0, "punch2")
            set("punch.x", 750)
            set("punch.angleY", -180 * dir)
            punchs(true, "punch", 1, 0, 1, "cubeIn")
            punchs(false, "punch", 0, 180 * dir, 1, "cubeOut")
        elseif curStep == s+30 then
            set("punch2.angleY", -180 * dir)
            punchs(true, "punch2", 1, 0, 1, "cubeIn")
            punchs(false, "punch2", 0, 180 * dir, 1, "cubeOut")
          tween("punch", {angleY = -90* dir}, crochet * 0.0005, "cubeOut")
        elseif curStep == s+32 then
            tween("punch2", {angleY = -90 * dir}, crochet * 0.0005, "cubeOut")
        end
    end


end
function parte4(s)
    if curStep == s then
       
    elseif curStep == s+4 then
        tweenShader('mirror3','barrel',-1.5,crochet*0.001,"cubeIn") 
    elseif curStep == s+8 then
        tweenShader('mirror3','barrel',0,crochet*0.001,"cubeOut") 
    elseif curStep == s+12 then
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeIn")
        tweenShader('fish','power',0.2,crochet*0.001,"cubeIn") 
    elseif curStep == s+20 then
        mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
        tweenShader('fish','power',0,crochet*0.001,"cubeIn") 
    elseif curStep == s+24 then
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
    elseif curStep == s+28 then
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
    elseif curStep == s+30 then
        mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeIn")
    elseif curStep == s+32 then
        bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
    end
end
function punchsblancos(s,q)
    if q then
        if curStep == s+4 or curStep == s+20 then
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,-0.2,0.5,crochet,"cubeOut")
        elseif curStep == s+7 or curStep == s+23 then
            tweenShader('bars2','effect',0,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,0,0.5,crochet,"cubeOut")
        elseif curStep == s+10 or curStep == s+26 then
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,0.3,0.5,crochet,"cubeOut")
        elseif curStep == s+14 or curStep == s+30 then
            blur = 3
            tweenShader('bloom','brightness',0.9,crochet*0.0005,"cubeIn") 
            tweenShader('bars2','effect',0,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,0,0.5,crochet,"cubeOut")
        elseif curStep == s+16 then
            flashCamera("hud","",crochet*0.001)
            tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        tweenShader('mirror2','x',1,crochet*0.001,"cubeOut") 
        elseif curStep == s+32 then
            flashCamera("hud","",crochet*0.001)
            tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
            tweenShader('mirror2','x',0,crochet*0.001,"cubeOut") 
        elseif curStep == s+40 then
            bloom(4,1,crochet,2,"cubeOut")
            blur = 3
            mirror(false,true,"","zoom",0,2,2,crochet,"cubeOut")
            mirror(false,true,"","angle",0,15,2,crochet,"cubeOut")
            tweenShader('fish','power',0.1,crochet*0.002,"cubeOut") 
        end
    else
        if curStep == s+4 or curStep == s+20 then
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,-0.2,0.5,crochet,"cubeOut")
            elseif curStep == s+8 or curStep == s+22 then
            tweenShader('bars2','effect',0,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,0,0.5,crochet,"cubeOut")
        elseif curStep == s+10 or curStep == s+24 then
            tweenShader('bars2','effect',0.25,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,0.3,0.5,crochet,"cubeOut")
        elseif curStep == s+12 or curStep == s+26 then
            tweenShader('bars2','effect',0,crochet*0.0005,"cubeOut") 
            mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
            mirror(false,true,"","x",0,0,0.5,crochet,"cubeOut")
        elseif curStep == s+14 then
            mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeOut")
        elseif curStep == s+16 then
            flashCamera("hud","",crochet*0.001)
            tweenShader('mirror2','x',1,crochet*0.001,"cubeOut") 
        elseif curStep == s+28 then
            tweenShader('mirror2','x',0,crochet*0.001,"cubeOut") 
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        elseif curStep == s+32 then
            flashCamera("hud","",crochet*0.001)
        end
    end


    if curStep == s+48 then
        bloom(4,1,crochet,2,"cubeOut")
        blur = 3
        mirror(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
        mirror(false,true,"","angle",0,-15,2,crochet,"cubeOut")
    elseif curStep == s+56 then
        mirror(true,true,"x","x",0,1,1,crochet,"cubeOut")
        tweenShader('fish','power',0.2,crochet*0.001,"cubeOut") 
        tweenShader('bars2','effect',0.25,crochet*0.001,"cubeOut") 
        flashCamera("hud","",crochet*0.001)
        mirror(false,true,"","angle",0,0,1,crochet,"cubeOut")
        angle = -15
        if q then
            glitch(0.08, 4, 0.5, 500)
        setShaderProperty("color","hueShift",1.1)
        end
    elseif curStep == s+60 then
        angle = 15
        tweenShader('mirror3','barrel',-1,crochet*0.001,"cubeIn") 
        flashCamera("other","",crochet*0.001)
        mirror(false,true,"","x",0,2,1,crochet,"cubeOut")
        tweenShader('fish','power',0,crochet*0.001,"cubeIn") 
        tweenShader('bars2','effect',0,crochet*0.001,"cubeIn") 
    end
    if curStep == s+56 or curStep == s+60 then
        mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
    elseif curStep == s+58 or curStep == s+62 then
        mirror(false,true,"","zoom",0,1,0.5,crochet,"cubeIn")
    end
end
function parte5(s)
    if curStep == s then
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
        tweenShader('mirror3','barrel',0,crochet*0.001,"cubeOut") 
        flashCamera("hud","",crochet*0.002)
        glitch(0, 1, 10, 1)
        tweenShader('fish','power',0,crochet*0.001,"cubeOut") 
        mirror(true,true,"zoom","zoom",0,1,1,crochet,"cubeOut")
        mirror(true,true,"angle","angle",0,5,1,crochet,"cubeOut")
    elseif curStep == s+4 then
        mirror(true,true,"y","y",0,2,2,crochet,"expoInOut")
        mirror(false,true,"","angle",0,0,1,crochet,"cubeIn")
    elseif curStep == s+8 then
       -- mirror(true,true,"y","y",0,2,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,-15,1,crochet,"cubeOut")
        mirror(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
    elseif curStep == s+12 then
        setShaderProperty("mirror2","x",0)
        tweenShader('mirror2','x',2,crochet*0.002,"expoInOut") 
        mirror(false,true,"","angle",0,0,1,crochet,"cubeIn")
        mirror(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == s+16 then
        tweenShader('fish','power',0.2,crochet*0.002,"cubeIn") 
        bloom(4,1,crochet,2,"cubeOut")
        mirror(false,true,"","angle",0,5,1,crochet,"cubeOut")
    elseif curStep == s+20 then
        mirror(false,true,"","angle",0,-180,1,crochet,"cubeIn")
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeIn")
    elseif curStep == s+24 then
        mirror(true,true,"angle","angle",180,0,1,crochet,"cubeOut")
    elseif curStep == s+28 then
        tweenShader('fish','power',0.5,crochet*0.001,"cubeIn") 
        tweenShader('bloom','brightness',0.9,crochet*0.001,"cubeIn") 
        mirror(false,true,"","zoom",0,0.5,1,crochet,"cubeIn")
        mirror(false,true,"","angle",0,10,1,crochet,"cubeIn")
        
        
    end
end
function parte6(s,q,lol)
    if curStep == s then
        glitch(0, 1, 10, 1)
        tweenShader('mirror3','barrel',0,crochet*0.001,"cubeOut") 
        tweenShader('bloom','brightness',0,crochet*0.001,"cubeOut") 
        flashCamera("hud","",crochet*0.001)
        tweenShader('fish','power',0,crochet*0.001,"cubeOut") 
        mirror(true,true,"zoom","zoom",0,1,1,crochet,"cubeOut")
        mirror(false,true,"","angle",5,0,1,crochet,"cubeOut")
    end
    if q then
        if curStep == s+6 then
            mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
        elseif curStep == s+10 then
            mirror(false,true,"","zoom",0,0.8,0.5,crochet,"cubeIn")
        elseif curStep == s+12 then
            mirror(false,true,"","zoom",0,1,1,crochet,"cubeOut")
        end
    else
        if curStep == s+8 then
            mirror(false,true,"","zoom",0,2,0.5,crochet,"cubeOut")
            triggerEvent('screen shake', (stepCrochet*0.008)..',0.02')
        elseif curStep == s+12 then
            mirror(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
        end
    end
    if curStep == s+16 then
        glitch(0.08, 4, 0.5, 500)
        tweenShader('bars2','effect',0.25,crochet*0.001,"cubeOut") 
        tweenShader('fish','power',0.35,crochet*0.002,"cubeOut") 
        tweenShader('mirror3','barrel',-1,crochet*0.004,"cubeIn") 
        mirror(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        mirror(false,true,"","angle",0,10,1,crochet,"cubeOut")
        triggerEvent('screen shake', (stepCrochet*0.016)..',0.02')
    end
    if lol then
        if curStep == s+24 then
            tweenShader('bloom','brightness',1,crochet*0.002,"cubeIn") 
        elseif curStep == s+28 then
            tweenShader('bars2','effect',0,crochet*0.001,"cubeIn") 
            tweenShader('fish','power',0,crochet*0.001,"cubeIn") 
            mirror(false,true,"","zoom",0,0.5,1,crochet,"cubeIn")
            mirror(false,true,"","angle",0,120,1,crochet,"cubeIn")
        end
    else
        if curStep == s+24 then
            tweenShader('pixel','strength',50,crochet*0.001,"cubeIn") 
        elseif curStep == s+28 then
            mirror(false,true,"","zoom",0,0.5,1,crochet,"cubeIn")
            mirror(false,true,"","angle",0,120,1,crochet,"cubeIn")
            tweenShader('bars2','effect',0.5,crochet*0.0005,"cubeOut") 
            tweenShader('mirror3','y',0.5,crochet*0.0005,"cubeOut") 
        end
    end
end