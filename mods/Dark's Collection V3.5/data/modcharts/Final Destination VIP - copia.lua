local m, ts, c
lastPunchByID = {} 
local sprites = {
    {'uno', 'Songs IMGS/Final Destination VIP/mortals', 470, 70,0.5,"other"},--250
    {'dos', 'Songs IMGS/Final Destination VIP/untapped', 530, 160,0.5,"other"},--250
   --{'i made it', 'Songs IMGS/Final Destination VIP/i made it', 250, 220,0.6,"other"},--250
    -- {'render', 'Songs IMGS/Final Destination VIP/render', 250, 90,1.2,"other"},
        {'a', 'Songs IMGS/Final Destination VIP/1', 100, 1000,3,"other"},--250--250

        {'puño', 'Songs IMGS/Final Destination VIP/Punch', 450, 2000,1.5,"other"},
        {'blanco', 'Songs IMGS/Final Destination VIP/Punch-alt', 1300, 30,2.5,"game"}
}
local characters = {"dadCharacter0", "dadCharacter1","boyfriend"}
local yPositions = {1500, 1000, 1040}  --1050,1000,1040 -- 150 , 400, 440
local xPositions = {1.5, 13, 9} --5,13,10  -- 16,0 -- 2, 0,16
local originalPositions = {}
function posiciones(context, spacing, targetCharacter)
    spacing = spacing or 50

    for i, character in ipairs(characters) do
        if (not targetCharacter) or (character == targetCharacter) then

            if context == "hud" then
                set(character .. ".x", xPositions[i] * spacing)
                set(character .. ".y", yPositions[i] or 0)

            elseif context == "game" then
                local originalPos = originalPositions[character]
                if originalPos then
                    set(character .. ".x", originalPos.x)
                    set(character .. ".y", originalPos.y)
                end
            end

            setCamera(character, context)
        end
    end
end
function movimiento(nuevasPosiciones, duration, ease, moverDadCharacters, axis)
    axis = axis or "y"
    for i, nuevaPos in ipairs(nuevasPosiciones) do
        local valor = nuevaPos * 50
        local props = {}
        props[axis] = valor
        if moverDadCharacters then
            if i <= 2 then
                tween(characters[i], props, crochet * 0.001 * duration, ease)
            end
        else
            if i > 2 then
                tween(characters[i], props, crochet * 0.001 * duration, ease)
            end
        end
    end
end

function hud(s,step,c,ease)
    tween("healthBar",{alpha = s},step*0.001*c,ease)
    tween("healthBarBG",{alpha = s},step*0.001*c,ease)
    tween("iconP1",{alpha = s},step*0.001*c,ease)
    tween("iconP2",{alpha = s},step*0.001*c,ease)
    tween("scoreTxt",{alpha = s},step*0.001*c,ease)
    tween("timeBar",{alpha = s},step*0.001*c,ease)
    tween("ratingText",{alpha = s},step*0.001*c,ease)
end
lol = false
function createPost()
      for i, character in ipairs(characters) do
        originalPositions[character] = {x = get(character .. ".x"), y = get(character .. ".y")}
    end
    m  = mirror
    ts = tweenShader
    c  = coloresActor
    setProperty('', 'cameraSpeed', 1.5)
    hud(0, crochet, 8, 'cubeOut')
    makeSprite('blackBG', '', 0, 0, 1)
    makeGraphic('blackBG', 1920 / getCamZoom(), 1080 / getCamZoom(), '#000000')
    actorScreenCenter('blackBG')
    setActorScroll(0, 0, 'blackBG')
    setActorAlpha(0.5, 'blackBG')
    setActorLayer('blackBG', getActorLayer('dadCharacter0'))

    for _, s in ipairs(sprites) do
        makePerspectiveSprite(s[1], s[2], s[3], s[4], s[5])
        setObjectCamera(s[1], s[6])
        if s[6] == "game" then
             setActorScroll(0, 0, s[1])
        end

        if s[1] ~= "puño" and s[1] ~= "blanco" then
            set(s[1] .. ".angleY", 90)
        end
    end

    local shaders = {
        --{"fuego", "FireworMania", {opacity=0.5, GlowFix=0.2, strength=1, hue=0.7, sat=1, val=0.5, speed= 2.5}, "camera"},
        {"glowBorder", "glowBorder", {transparency=0.2, transparency2=0.2,money = 0.1}, "camera"},
       -- {"color", "SwapManiaColor", {hueShift=-0.1, strength=0.9,blendOverlay = true}, "camera"},
         {"ImageFloat", "ImageFloat", {strength=0}, "camera"},
        {"greyscale", "GreyscaleEffect", {strength=1}, "camera"},
        {"tvdist", "tvdist", {size = 0,strength = 20, greyscale=0, vertMovementOpt=0, bottomStaticOpt=0, scalinesOpt=0, horzFuzzOpt=0, rgbOffsetOpt=0}, "camera"},
        {"mirror3", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false}, "camera"},
        {"mirror", "BarrelBlurEffect", {zoom=1, angle=15, x=0, y=-0.75, barrel=-1, Xdirection=0, Ydirection=0, doChroma=false}, "camera"},
        {"mirror4", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0, doChroma=false}, "camera"},
        {"bloom", "BloomEffect", {contrast=1, brightness=-1, effect=3, strength=0.2}, "camera"},
        {"blur", "AnotherBlur", {amt=0}, "camera"},
        {"bars", "bars", {effect=0, effect2=0, angle1=0, angle2=0}, "camera"},
        {"mirror2", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=0, Xdirection=0, Ydirection=0}, "camera"},
        {"smoker", "smoker", {strength= 0.2,direction = 0}, "camera"},
        {"bump", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0,barrel=0, doChroma=true}, "both"},
         {"fish", "EyeFishEffect", {power=0}, "camera"},
        {"jitter", "JitterGlitchDS", {gAmnt=0, scale=20, chaos=-0.85, speed=1,opacity = 1}, "camera"},
        {"ca", "ChromAbEffect", {strength=0.003}, "both"},
        --{"vidrio", "BreakGlassMania", {u_pointCount=35, zoom=1, strength=0}, "actor:a"}
    }
    local exclude = {
        greyscale = true,
        mirror = true,
        wiggle = true,
        bars = true,
        bloom = true,
        blur = true,
        glowBorder = true,
        tvdist = true,
    }
    for _, sh in ipairs(shaders) do
        local name, effect, props, target = sh[1], sh[2], sh[3], sh[4] or "camera"
        initShader(name, effect)
        if target == "camera" or target == "both" then
            setCameraShader('game', name)
            if target == "both" and not exclude[name] then
                setCameraShader('other', name)
            end
        elseif string.find(target, "actor:") then
            local actorName = string.sub(target, 7)
            setActorShader(actorName, name)
        end
        for prop, val in pairs(props) do
            setShaderProperty(name, prop, val)
        end
    end
    setStageColorSwap("hue",-0.1)
     setStageColorSwap("brightness",0.3)

    for _, car in ipairs({"dadCharacter0", "dadCharacter1", "boyfriend"}) do
        set(car .. ".alpha", 1)
        if car == "boyfriend" then
            set(car .. ".x", getActorX(car) + 800)
        else
            set(car .. ".y", getActorY(car) - 1250)
        end
    end
end
function setTween(obj, prop, from, to, time, ease)
    if obj:find("Character") then
        setActorRTXProperty(obj, prop, from)
        tweenActorRTXProperty(obj, prop, to, time, ease)
    else
        set(obj.."."..prop, from)
        tween(obj, {[prop]=to}, time, ease)
    end
end



function startSong()
    
   -- coloresActor(false,true,"dadCharacter0",0,0,0,0,crochet,2,"cubeOut")
    tween("dadCharacter0", {y = getActorY("dadCharacter0") + 1250, alpha = 1}, crochet * 0.004, "quadOut")
    mirror(false, true, "", "barrel", 0, 0, 16, crochet, "cubeOut")
    mirror(false, true, "", "angle", 0, 0, 16, crochet, "cubeOut")
    mirror(false, true, "", "y", 0, 0, 16, crochet, "cubeOut")
    tweenShader('greyscale', 'strength', 0.5, crochet * 0.032)
    tweenShader('bloom', 'brightness', -0.1, crochet * 0.008, "cubeOut")
    tweenShader('bars', 'effect', 0.1, crochet * 0.008, "cubeOut")
    tweenShader('bars', 'angle1', 15, crochet * 0.008, "cubeOut")
end
function toggleTVandLuz(state)
    local values = state and {
        greyscale = {strength = 0.8},
        tvdist = {
            size= 1,vertMovementOpt = 0,bottomStaticOpt = 0.5,scalinesOpt = 1,horzFuzzOpt = 1,rgbOffsetOpt = 1.2
        },
        } or {
        greyscale = {strength = 0},
        tvdist = {vertMovementOpt = 0,bottomStaticOpt = 0,scalinesOpt = 0,horzFuzzOpt = 0,rgbOffsetOpt = 0
        },
    }
    for shader, props in pairs(values) do
        for prop, val in pairs(props) do
            setShaderProperty(shader, prop, val)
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
function stage(mode, v1, v2, speed, s, ease)
    if mode == "set" or mode == "bot" then
        setStageColorSwap("hue", v1)
    end
    if mode == "tueen" or mode == "bot" then
    local value = (mode == "bot") and v2 or v1
        tweenStageColorSwap("hue", value, speed * 0.001 * s, ease)
    end
end


bg,luna, sxm, bf, shaggy, matt = false,false, false, false, true, false
local perlinX, perlinY, perlinZ, time,a= 0, 0, 0, 0,0
local perlinSpeed, perlinXRange, perlinYRange, perlinZRange = 2, 0.075, 0.075, 5
perroxd,speed = false,3
function update(elapsed)
    time = time + elapsed

    if (curStep >= 1600 and curStep < 1664) or (curStep >= 1728 and curStep < 1792) then
        set("camFollow.x", 500 + math.sin(time) * 600)
    else
        setProperty('', 'centerCamera', true)
    end

   -- setCustomShaderFloat("color", "iTime", time / 5)
    setCustomShaderFloat("smoker", "iTime", time *2)
    for _, s in pairs({"tvdist", "glowBorder", "jitter","ImageFloat"}) do
        setCustomShaderFloat(s, "iTime", time)
    end

    if shaggy then
        set("camFollow.x", getActorX("dadCharacter0") + 200)
        set("camFollow.y", getActorY("dadCharacter0") + 450)
        set("defaultCamZoom", 0.67)
    elseif matt then
        set("camFollow.x", getActorX("dadCharacter1") + 250)
        set("camFollow.y", getActorY("dadCharacter1") + 150)
        set("defaultCamZoom", 0.8)
    elseif sxm then
        set("camFollow.x", 100)
        set("camFollow.y", 650)
        set("defaultCamZoom", 0.67)
    elseif luna then
        set("camFollow.x", 600)
        set("camFollow.y", 350)
        set("defaultCamZoom", 0.75)
    elseif bg then
        set("camFollow.x", 600)
        set("camFollow.y", 850)
        set("defaultCamZoom", 0.45)
    elseif bf then
        set("camFollow.x", getActorX("boyfriend") + 450)
        set("camFollow.y", getActorY("boyfriend") + 600)
        set("defaultCamZoom", 0.85)
    end

    x = lerp(x,0, elapsed * 6)
    y = lerp(y,0, elapsed * 6)
    angle = lerp(angle, 0, elapsed * 6)

    local r = elapsed*perlinSpeed
    perlinX, perlinY, perlinZ = perlinX + r * math.random(), perlinY +r*math.random(),perlinZ+r*math.random()
    local perlinOffsetX = (-0.5 + perlin(perlinX, 0, 0))          * perlinXRange
    local perlinOffsetY = (-0.5 + perlin(0, perlinY, 0))          * perlinYRange
    local perlinOffsetZ = (-0.5 + perlin(0, 0, perlinZ))          * perlinZRange

    setShaderProperty('bump', 'x',     x     + perlinOffsetX)
    setShaderProperty('bump', 'y',     y     + perlinOffsetY)

      if perroxd then
    a = a + (elapsed / (1 / 120))
    setShaderProperty('bump', 'angle', math.sin(a / 100 * speed) * 5 + angle + perlinOffsetZ)
      else
         setShaderProperty('bump', 'angle', angle + perlinOffsetZ)
    end
end
function bloomBurst(s, t, ease, useSt)
    if useSt == nil or useSt == true then
        st(true, true, 'blur', 'amt', 'amt', 2, 0, t, stepCrochet, ease)
    end
    setShaderProperty('bloom', 'strength', s)
    tweenShaderProperty('bloom', 'strength', 0.5, stepCrochet * 0.001 * t, ease)
end
function mirror(set,tween,value,value2,valor,valor2,s,speed,ease)
    if set then setShaderProperty('mirror',value,valor) end
    if tween then tweenShaderProperty('mirror',value2,valor2, speed*0.001*s,ease) end
end
function bloomShake(strength, time, ease, cam)
    bloomBurst(strength, strength, ease)
    screenShake(0.07, time, true, cam or "game")
end
function coloresActor(set,tueen,actor,v1,v2,v3,v4,tiempo,s,ease)
    if set then
      setActorRTXProperty(actor,"CFred",v1)
      setActorRTXProperty(actor,"CFgreen",v2)
      setActorRTXProperty(actor,"CFblue",v3)
      setActorRTXProperty(actor,"CFfade",v4)
    end
    if tueen then
         tweenActorRTXProperty(actor,"CFred",v1,tiempo*0.001*s,ease)
        tweenActorRTXProperty(actor,"CFgreen",v2,tiempo*0.001*s,ease)
         tweenActorRTXProperty(actor,"CFblue",v3,tiempo*0.001*s,ease)
        tweenActorRTXProperty(actor,"CFfade",v4,tiempo*0.001*s,ease)
    end
end
function punetes(id, name, props,cam)

  
    makePerspectiveSpriteCopy(id, name)
    setActorScroll(0,0,id)
   if cam == nil then
        setObjectCamera(id, "other")
    else
        setObjectCamera(id, cam)
    end
    if props ~= nil then
        for key, val in pairs(props) do

            if key == "scaleX" then
                set(id .. ".scale.x", val)
            elseif key == "scaleY" then
                set(id .. ".scale.y", val)
            else
                set(id .. "." .. key, val)
            end

        end
    end
end
function flashBlanco(step, tag, xPos, mX)
    if curStep == step then
        punetes(tag, "blanco", {x = xPos, y = 30}, "game")
        setTween(tag, "angleY", -180, 0, crochet*0.002, "cubeOut")
        tween(tag, {alpha = 1}, 0.001)
        tween(tag, {alpha = 0}, crochet*0.002, "cubeIn")

        if mX ~= nil then
            m(false, true, "", "x", 0, mX, 1, crochet, "cubeOut")
        end
    end
end


function stepHit()

    if curStep == 608 then
        local sprites = {
            {"gato", {x=450,y=650,angle=-90,alpha=0,angleY=-90}, {alpha=1,y=300,angle=0}, {angleY=0, time=crochet*0.003}},
            {"gato2", {x=300,y=100,angle=-27,z=200,alpha=0}, {alpha=1,z=0,y=0,x=150}},
            {"gato3", {x=600,y=100,angle=37,z=200,alpha=0}, {alpha=1,z=0,y=0,x=750}}
        }
        for _, s in ipairs(sprites) do
            punetes(s[1], "puño", s[2])
            tween(s[1], s[3], crochet*0.001, "quadOut")
            if s[4] then
                for k,v in pairs(s[4]) do
                    if k ~= "time" then
                        tween(s[1], {[k]=v}, s[4].time or crochet*0.003, "quadOut")
                    end
                end
            end
        end

    elseif curStep == 612 then
        local sprites = {
            {"gato", {}, {alpha=0,y=600,angle=90}},
            {"gato2", {}, {z=500,x=300,y=200,alpha=0,angle=180}},
            {"gato3", {}, {z=500,x=700,y=200,alpha=0,angle=-180}}
        }
        for _, s in ipairs(sprites) do
            if next(s[2]) then punetes(s[1], "puño", s[2]) end
            tween(s[1], s[3], crochet*0.0015, "quadIn")
        end
    elseif curStep == 624 then
        local sprites = {
            {"gato", {x=100,y=400,angle=0,alpha=0}, {y=310,x=200,alpha=1,angle=45}},
            {"gato2", {x=100,y=-110,angle=180,alpha=0}, {y=-10,x=200,alpha=1,angle=130}},
            {"gato3", {x=900,y=-10,angle=-180,alpha=0}, {y=-10,x=700,alpha=1,angle=-130}},
            {"gato4", {x=900,y=310,angle=0,alpha=0}, {y=310,x=700,alpha=1,angle=-45}}
        }
        for _, s in ipairs(sprites) do
            punetes(s[1], "puño", s[2])
            tween(s[1], s[3], crochet*0.001, "quadOut")
        end

    elseif curStep == 628 then
        local sprites = {
            {"gato", {}, {y=-10,x=1200,alpha=0,angle=180}},
            {"gato2", {}, {y=310,x=1200,alpha=0,angle=350}},
            {"gato3", {}, {y=310,x=1200,alpha=0,angle=-350}},
            {"gato4", {}, {y=-10,x=1200,alpha=0,angle=-180}}
        }
        for _, s in ipairs(sprites) do
            tween(s[1], s[3], crochet*0.002, "quadIn")
        end
    elseif curStep == 640 then
        local toDestroy = {"gato","gato2","gato3","gato4","xd","nose","nose2","xd2","xd3","xd4"}
        for _, s in ipairs(toDestroy) do
            destroySprite(s)
        end
    end
    if curStep == 400 or curStep == 576 or curStep == 1184 then
        local sprites = {
            {"xd", {x=450,y=800,angle=0,angleY=-90}, {y=160}, {angleY=0, time=crochet*0.003}}
        }
        for _, s in ipairs(sprites) do
            punetes(s[1],"puño",s[2])
            tween(s[1], s[3], crochet*0.001, "quadOut")
            if s[4] then
                for k,v in pairs(s[4]) do
                    if k ~= "time" then
                        tween(s[1], {[k]=v}, s[4].time or crochet*0.003, "quadOut")
                    end
                end
            end
        end
    elseif curStep == 404 or curStep == 580 or curStep == 1188 then
        tween("xd",{angle=-180,y=800},crochet*0.00175,"cubeIn")
    elseif curStep == 408 or curStep == 592 then
        local sprites = {
            {"nose",{x=650,y=800,angle=90,angleY=90},{y=160,angle=20},{angleY=0,time=crochet*0.002}},
            {"nose2",{x=250,y=-800,angle=-90,angleY=-90},{y=160,angle=-20},{angleY=0,time=crochet*0.003}}
        }
        for _, s in ipairs(sprites) do
            punetes(s[1],"puño",s[2])
            tween(s[1], s[3], crochet*0.001,"quadOut")
            if s[4] then
                for k,v in pairs(s[4]) do
                    if k ~= "time" then
                        tween(s[1], {[k]=v}, s[4].time, "quadOut")
                    end
                end
            end
        end
    elseif curStep == 412 or curStep == 596 then
        tween("nose",{y=800,angle=180},crochet*0.00175,"cubeIn")
        tween("nose2",{y=800,angle=-180},crochet*0.00175,"cubeIn")
    elseif curStep == 416 or curStep == 1164 then
        local sprites = {
            {"xd3",{x=250,y=180,angle=-25,alpha=0,z=800},nil},
            {"xd2",{x=650,y=180,angle=25,alpha=0,z=800},{alpha=1},{z=0,time=crochet*0.0025}}
        }
        for _, s in ipairs(sprites) do
            punetes(s[1],"puño",s[2])
            if s[3] then tween(s[1], s[3], crochet*0.001,"quadOut") end
            if s[4] then
                for k,v in pairs(s[4]) do
                    if k ~= "time" then
                        tween(s[1], {[k]=v}, s[4].time, "quadOut")
                    end
                end
            end
        end
    elseif curStep == 420 or curStep == 1168 then
        tween("xd2",{x=900,angle=180,alpha=0},crochet*0.00175,"cubeIn")
        if curStep == 1168 then
             tween("xd3",{z=0},crochet*0.0025,"quadOut")
        tween("xd3",{alpha=1},crochet*0.001,"cubeOut")
        end
    elseif curStep == 422 then
        tween("xd3",{z=0},crochet*0.0025,"quadOut")
        tween("xd3",{alpha=1},crochet*0.001,"cubeOut")
    elseif curStep == 426 or curStep == 1172 then
        tween("xd3",{x=-600,angle=-180,alpha=0},crochet*0.00175,"cubeIn")
    elseif curStep == 428 then
        local sprites = {
            {"xd4",{x=450,y=-500,angle=-90,angleY=-90},{y=180,angle=0},{angleY=0,time=crochet*0.003}}
        }
        for _, s in ipairs(sprites) do
            punetes(s[1],"puño",s[2])
            tween(s[1], s[3], crochet*0.001,"quadOut")
            if s[4] then
                for k,v in pairs(s[4]) do
                    if k ~= "time" then
                        tween(s[1], {[k]=v}, s[4].time,"quadOut")
                    end
                end
            end
        end
    elseif curStep == 432 then
        tween("xd4",{y=600,angle=180,alpha=0},crochet*0.00175,"cubeIn")
    end

    if curStep == 1192 then
        sprites = {
            {"puño1",{x=100,y=700,angle=-90,scaleY=4}},
            {"puño2",{x=450,y=700,angle=90,scaleY=4}},
            {"puño3",{x=800,y=700,angle=180}},
            {"puño4",{x=100,y=-700,angle=-180,scaleY=4}},
            {"puño5",{x=450,y=-700,angle=-90,scaleY=4}},
            {"puño6",{x=800,y=-700,angle=90}},
        }
        for _,v in ipairs(sprites) do
            punetes(v[1],"puño",v[2])
        end
        tween("puño1",{["scale.y"]=1.5,y=180,angle=0},crochet*0.001,"quadOut")
    elseif curStep == 1196 then
        tween("puño1",{["scale.y"]=4.5,y=1200},crochet*0.0015,"cubeIn")
        tween("puño2",{["scale.y"]=1.5,y=180,angle=0},crochet*0.001,"quadOut")

    elseif curStep == 1200 then
        tween("puño2",{["scale.y"]=4.5,y=1200},crochet*0.0015,"cubeIn")
        tween("puño3",{["scale.y"]=1.5,y=180},crochet*0.001,"quadOut")

    elseif curStep == 1204 then
        tween("puño3",{["scale.y"]=4.5,y=1200},crochet*0.0015,"cubeIn")
        tween("puño4",{["scale.y"]=1.5,y=180,angle=0},crochet*0.001,"quadOut")

    elseif curStep == 1208 then
        tween("puño4",{["scale.y"]=4.5,y=-900},crochet*0.0015,"cubeIn")
        tween("puño5",{["scale.y"]=1.5,y=180,angle=0},crochet*0.001,"quadOut")

    elseif curStep == 1212 then
        tween("puño5",{["scale.y"]=4.5,y=-900},crochet*0.0015,"cubeIn")
        tween("puño6",{["scale.y"]=1.5,y=180},crochet*0.001,"quadOut")

    elseif curStep == 1216 then
        tween("puño6",{["scale.y"]=4.5,y=-900},crochet*0.0015,"cubeIn")
    end

    if curStep == 1292 then
        punetes("puño7","puño",{x=250,y=1200,angle=-90})
        tween("puño7",{angle=-180,y=180},crochet*0.001,"cubeOut")

    elseif curStep == 1296 then
        tween("puño7",{["scale.y"]=4.5,y=1200,angle=-360},crochet*0.0015,"cubeIn")
        punetes("puño8","puño",{x=650,y=-1000,angle=90})
        tween("puño8",{angle=180,y=180},crochet*0.001,"cubeOut")
    elseif curStep == 1300 then
        tween("puño8",{["scale.y"]=4.5,y=-1000,angle=360},crochet*0.0015,"cubeIn")
    end
    sprites = {
        [1312]={"puño1",{x=600,y=-300,angle=90,scaleX=1.1,scaleY=1.1},{angle=180,y=-50}},
        [1314]={"puño2",{x=300,y=-300,angle=90,scaleX=1.1,scaleY=1.1},{angle=180,y=-50}},
        [1316]={"puño3",{x=-300,y=100,angle=90,scaleX=1.1,scaleY=1.1},{x=-50}},
        [1318]={"puño4",{x=-300,y=300,angle=90,scaleX=1.1,scaleY=1.1},{x=-50}},
        [1320]={"puño5",{x=300,y=500,angle=-90,scaleX=1.1,scaleY=1.1},{angle=0,y=390}},
        [1322]={"puño6",{x=600,y=500,angle=-90,scaleX=1.1,scaleY=1.1},{angle=0,y=390}},
        [1324]={"puño7",{x=1100,y=300,angle=-90,scaleX=1.1,scaleY=1.1},{x=930}},
        [1326]={"puño8",{x=1100,y=100,angle=-90,scaleX=1.1,scaleY=1.1},{x=930}},
    }
    if sprites[curStep] then
        local id,spawnData,tweenData = unpack(sprites[curStep])
        punetes(id,"puño",spawnData)
        tween(id,tweenData,crochet*0.001,"cubeOut")
    end
    sprites = {
        [1316]={"puño1",{angle=0,y=-750}},
        [1318]={"puño2",{angle=0,y=-750}},
        [1320]={"puño3",{x=-700,angle=270}},
        [1322]={"puño4",{x=-700,angle=-90}},
        [1324]={"puño5",{angle=-180,y=1000}},
        [1326]={"puño6",{angle=180,y=1000}},
        [1328]={"puño7",{x=1600,angle=90}},
        [1330]={"puño8",{x=1600,angle=-270}},
    }
    if sprites[curStep] then
        local id,data = unpack(sprites[curStep])
        data["scale.y"] = 3.5
        tween(id,data,crochet*0.0012,"cubeIn")
    end
    if curStep == 1340 then
        for i = 1,8 do
            destroySprite("puño"..i)
        end
    end
    if curStep == 24 then
        tween("boyfriend",{x = getActorX("boyfriend")-1000, alpha = 1},crochet*0.002,"quadIn")
        tween("dadCharacter0",{x = getActorX("dadCharacter0")+200},crochet*0.002,"quadIn")

    elseif curStep == 32 then
        shaggy = false
        setProperty('', 'centerCamera', true)
        set("defaultCamZoom", 0.7)
        ts('mirror2','zoom',0.7,crochet*0.008,"quadIn")
        ts('bars','effect',0.2,crochet*0.008,"quadIn")
        ts('bars','angle1',25,crochet*0.008,"quadIn")

    elseif curStep == 48 then
        ts('mirror2','dist',-0.3,crochet*0.004,"cubeIn")

    elseif curStep == 56 then
        m(false,true,"","zoom",0,3,1,crochet,"cubeOut")

    elseif curStep == 60 then
        ts('mirror2','y',2,crochet*0.004,"quadInOut")
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")

    elseif curStep == 64 then
         tween("dadCharacter0",{x = getActorX("dadCharacter0")-200},crochet*0.004,"quadOut")
        tween("boyfriend",{x = getActorX("boyfriend")+200},crochet*0.004,"quadOut")
        ts('bars','effect',0.05,crochet*0.008,"cubeOut")
        ts('bars','angle1',0,crochet*0.008,"cubeOut")
        ts('mirror2','zoom',1,crochet*0.004,"cubeOut")
        set("defaultCamZoom", 0.55)
        ts('mirror2','dist',0,crochet*0.004,"cubeOut")
        bloomBurst(8,8,"quadOut",false)

    elseif curStep == 96 then
        m(false,true,"","zoom",0,0.8,4,crochet,"cubeOut")

    elseif curStep == 112 then
        ts('bars','effect',0.55,crochet*0.004,"cubeIn")
        ts('bloom','brightness',1,crochet*0.004,"cubeIn")
        m(false,true,"","zoom",0,8,4,crochet,"cubeIn")

    elseif curStep == 120 then
        ts('mirror2','dist',0.5,crochet*0.002,"cubeIn")
        m(false,true,"","angle",0,-90,2,crochet,"cubeIn")

    elseif curStep == 128 then
        tween("dadCharacter1",{y = getActorY("dadCharacter1")+1250, alpha = 1},crochet*0.006,"quadOut")
        ts('bars','angle1',0,crochet*0.008,"cubeOut")
        matt = true
        st(true,true,'mirror2','dist','dist',-0.5,0,16,crochet,"cubeOut")
        ts('bars','effect',0,crochet*0.004,"quadOut")
        bloomBurst(8,8,"quadOut",false)
        st(true,true,'bloom','brightness','brightness',1,0,4,crochet,"cubeOut")
        m(true,true,"zoom","zoom",0.25,1,8,crochet,"cubeOut")
        m(true,true,"angle","angle",90,0,8,crochet,"cubeOut")
        ts('greyscale','strength',0,crochet*0.064,"cubeIn")

    elseif curStep == 256 then
        bf, shaggy = false, true
        m(false,true,"","x",0,-0.5,4,crochet,"cubeOut")
        m(false,true,"","Xdirection",0,1.25,4,crochet,"cubeOut")

    elseif curStep == 272 or curStep == 336 then
        for _, v in pairs({"x","angle","Xdirection"}) do
            m(false,true,"",v,0,0,4,crochet,"quadIn")
        end
        ts('bump','barrel',0,crochet*0.004,"cubeIn")

    elseif curStep == 288 or curStep == 352 then
        bloomBurst(8,16,"cubeOut",false)
        ts('bars','effect',0.15,crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,0.9,3,crochet,"cubeOut")
        m(true,true,"angle","angle",25,0,4,crochet,"cubeOut")

    elseif curStep == 300 or curStep == 364 then
        m(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
        ts('bars','effect',0.1,crochet*0.001,"cubeIn")

    elseif curStep == 304 then
        c(false,true,"dadCharacter0",255,25,0,0,crochet,4,"cubeIn")
        tween("blackBG",{alpha = 1},crochet*0.004,"cubeIn")
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        m(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")

    elseif curStep == 308 or curStep == 316 then
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")

    elseif curStep == 312 then
        m(false,true,"","zoom",0,2.5,1,crochet,"cubeOut")
        m(true,true,"angle","angle",25,0,2,crochet,"cubeOut")

    elseif curStep == 320 then
        lol = false
        c(false,true,"dadCharacter0",255,25,0,1,crochet,2,"cubeOut")
        tween("blackBG",{alpha = 0.45},crochet*0.002,"cubeOut")
        bf, shaggy = true, false
        ts('bump','barrel',-1,crochet*0.004,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        m(true,true,"angle","angle",0,-15,4,crochet,"cubeOut")
        m(false,true,"","x",0,0.5,4,crochet,"cubeOut")
        m(false,true,"","Xdirection",0,-1.25,4,crochet,"cubeOut")

    elseif curStep == 368 then
        ts('bump','barrel',-2,crochet*0.004,"cubeIn")
        m(false,true,"","angle",0,90,4,crochet,"cubeIn")
        fadeCamera("other","#FFFFFF",crochet*0.004,false,false)
        m(false,true,"","zoom",0,13,4,crochet,"cubeIn")

    elseif curStep == 376 then
        ts('bloom','brightness',-1,crochet*0.002,"cubeIn")

    elseif curStep == 384 then
        bf = false
        set("defaultCamZoom", 0.55)
        m(false,true,"","angle",0,0,4,crochet,"cubeOut")
        ts('bloom','brightness',0,crochet*0.002,"cubeOut")
        ts('bump','barrel',0,crochet*0.004,"cubeOut")
        m(true,true,"zoom","zoom",0.25,1,8,crochet,"cubeOut")
        ts('bars','effect',0.05,crochet*0.0001,"cubeOut")
        m(true,true,"y","y",1,0,6,crochet,"cubeOut")
        fadeCamera("other","#FFFFFF",crochet*0.002,true,true)
        hud(0,crochet,4,'cubeOut')
        ts('bars','effect',0.17,crochet*0.004,"quadOut")
        ts('bars','angle1',10,crochet*0.004,"quadOut")
        ts('fish','power',0.15,crochet*0.002,"cubeOut")

    elseif curStep == 448 then
        ts('bars','angle1',-10,crochet*0.002,"quadOut")

    elseif curStep == 496 then
        ts('bars','angle1',10,crochet*0.004,"cubeIn")

    elseif curStep == 512 then
        ts('bars','angle1',0,crochet*0.002,"quadOut")
    end

    parte1(384,true)
    parte1(448,false)

    local cycle = (curStep >= 240) and 1 or 0
    local dir = (cycle == 1) and -1 or 1

    if curStep == 176 or curStep == 240 then
        ts('fish','power',0.5,crochet*0.004,"cubeIn")
        tween("blackBG",{alpha = 1},crochet*0.004,"cubeIn")
        c(false,true,"dadCharacter1",25,112,255,0,crochet,3,"cubeIn")
        c(false,true,"boyfriend",238,92,164,0,crochet,3,"cubeIn")
        ts('mirror2','zoom',1.5,crochet*0.001,"quadOut")
        ts('mirror2','angle',15 * dir,crochet*0.001,"quadOut")

    elseif curStep == 182 or curStep == 246 then
        ts('mirror2','zoom',1.75,crochet*0.001,"quadOut")
        ts('mirror2','angle',-15 * dir,crochet*0.001,"quadOut")

    elseif curStep == 186 or curStep == 250 then
        ts('bump','barrel',-2,crochet*0.0015,"quadIn")
        ts('mirror2','angle',90 * dir,crochet*0.0015,"quadIn")
        ts('mirror2','zoom',2.25,crochet*0.0015,"quadIn")

    elseif curStep == 192 or curStep == 256 then
        ts('fish','power',0,crochet*0.004,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,1,crochet,4,"cubeOut")
        c(false,true,"boyfriend",238,92,164,1,crochet,4,"cubeOut")
        tween("blackBG",{alpha = 0.45},crochet*0.002,"cubeOut")
        if curStep == 192 then matt, bf = false, true end
        ts('bump','barrel',0,crochet*0.004,"cubeOut")
        st(true,true,'mirror2','dist','dist',-0.35,0,8,crochet,"cubeOut")
        st(true,true,'mirror2','zoom','zoom',0.25,1,8,crochet,"cubeOut")
        st(true,true,'mirror2','angle','angle',-90 * dir,0,8,crochet,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
    end
    if curStep == 524 then
        ts('mirror3','x',1,crochet*0.003,"quadInOut")
    elseif curStep == 528 then
        shaggy = true
    elseif curStep == 532 then
        m(false,true,"","zoom",0,0.7,1,crochet,"backIn")
    elseif curStep == 536 then
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        angle = 15
    elseif curStep == 544 then
        ts('bars','angle1',0,crochet*0.004,"cubeOut")
        ts('bump','barrel',-1,crochet*0.008,"cubeIn")
        m(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
    elseif curStep == 548 then
        ts('mirror3','x',2,crochet*0.003,"quadInOut")
    elseif curStep == 556 then
        m(false,true,"","zoom",0,2.5,1,crochet,"cubeIn")
    elseif curStep == 560 then
        ts('bloom','brightness',1,crochet*0.004,"cubeIn")
        m(false,true,"","angle",0,180,4,crochet,"cubeIn")
        m(false,true,"","zoom",0,3,2,crochet,"cubeOut")
    elseif curStep == 568 then
        m(false,true,"","zoom",0,0.25,2,crochet,"cubeIn")
        ts('mirror3','y',4,crochet*0.004,"cubeInOut")
        ts('bars','effect',0.55,crochet*0.002,"cubeIn")
    elseif curStep == 572 then
      --  ts('color','hueShift',0.2,crochet*0.001,"cubeIn")
    elseif curStep == 576 then
        angle, x = 15, 0.1
        bloomBurst(4,8,"quadOut",false)
        shaggy,bf = false,true
        setProperty('','cameraSpeed',3)
         st(true,true,'bump','barrel','barrel',0,-3,16,crochet,"cubeIn")
        ts('bars','effect',0.1,crochet*0.002,"cubeOut")
        ts('bloom','brightness',0,crochet*0.002,"cubeIn")
        m(true,true,"angle","angle",-90,0,2,crochet,"cubeOut")
        m(false,true,"","zoom",0,1,3,crochet,"cubeOut")
    elseif curStep == 584 then
        ts('mirror3','x',3,crochet*0.003,"quadInOut")
    elseif curStep == 588 then
       -- ts('color','hueShift',0.4,crochet*0.001,"cubeIn")
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeIn")
        m(false,true,"","x",0,0.3,1,crochet,"cubeIn")
        m(false,true,"","angle",0,-25,1,crochet,"cubeIn")
        ts('bars','effect',0.15,crochet*0.001,"cubeIn")
    elseif curStep == 592 or curStep == 608 then
        m(false,true,"","x",0,0,1,crochet,"cubeOut")
        m(false,true,"","angle",0,0,1,crochet,"cubeOut")
        angle, x = -15, -0.1
        bloomBurst(4,8,"quadOut",false)
        if curStep == 592 then
            shaggy,bf = true,false
        else 
            shaggy,bf = false,true
        end
    elseif curStep == 600 then
        ts('mirror3','x',4,crochet*0.003,"quadInOut")
    elseif curStep == 604 then
        stage("tueen",0.6,nil,crochet,1,"cubeIn")
       -- ts('color','hueShift',0.6,crochet*0.001,"cubeIn")
        m(false,true,"","zoom",0,2.5,1,crochet,"cubeIn")
        m(false,true,"","x",0,-0.3,1,crochet,"cubeIn")
        m(false,true,"","angle",0,25,1,crochet,"cubeIn")
        ts('bars','effect',0.25,crochet*0.001,"cubeIn")
    elseif curStep == 616 then
        angle = 15,-0.1
    elseif curStep == 620 then
         stage("tueen",1,nil,crochet,5,"cubeInOut")
      --  ts('color','hueShift',1,crochet*0.005,"cubeInOut")
        luna,bf = true,false
        setProperty('','cameraSpeed',1)
        m(false,true,"","zoom",0,0.7,5,crochet,"cubeInOut")
    elseif curStep == 624 then
         ts('smoker','strength',2.5,crochet*0.004,"cubeOut")
          ts('smoker','direction',-90,crochet*0.004,"cubeOut")
        ts('bloom','brightness',1,crochet*0.004,"cubeIn")
        ts('mirror3','zoom',1,crochet*0.001,"quadOut")
        m(true,true,"y","y",0,-2,4,crochet,"quadIn")
    elseif curStep == 632 then
        ts('fish','power',0,crochet*0.002,"cubeIn")
        ts('bars','effect',0.55,crochet*0.002,"cubeIn")
    elseif curStep == 640 then
        ts('fish','power',0.15,crochet*0.004,"cubeOut")
        luna = false
        set("defaultCamZoom", 0.55)
         ts('smoker','strength',0,crochet*0.002,"cubeOut")
        hud(1,crochet,8,'cubeOut')
        m(true,true,"y","y",1,0,4,crochet,"cubeOut")
        ts('bloom','brightness',0,crochet*0.002,"cubeOut")
        ts('bars','effect',0.07,crochet*0.004,"cubeOut")
        ts('bump','barrel',0,crochet*0.004,"cubeOut")
        m(true,true,"zoom","zoom",0,1,6,crochet,"cubeOut")
     end
    
        
    if curStep >= 640 and curStep < 1153 then
        local s8  = curStep % 8
        local s16 = curStep % 16
        local s64 = curStep % 64
        local alt = (math.sin(curStep / 4) > 0) and 1 or -1  

        if curStep < 896 then
            if s8 == 0 then
                st(true,true,'ImageFloat','strength','strength',1.5,0,1,crochet,"quadOut")

                st(true,true,'mirror3','zoom','zoom',0.825,1,2,crochet,"quadOut")
                st(true,true,'mirror3','barrel','barrel',-0.5,0,2,crochet,"quadOut")

                st(true,true,'mirror4','x','x',0.015,0,2,crochet,"backOut")
                st(true,true,'mirror4','y','y',-0.025,0,2,crochet,"backOut")
            end
        else
            if s8 == 4 then
                tweenShader("mirror3", "zoom", 0.87, crochet * 0.001, "cubeIn")
                tweenShader("mirror4", "x", 0.1 * alt, crochet * 0.001, "cubeIn")
                tweenShader("mirror4", "y", -0.03, crochet * 0.001, "cubeIn")
                
            elseif s8 == 0 then 
               
                st(true,true,'ImageFloat','strength','strength',1.15,0,1,crochet,"quadOut")

                tweenShader("mirror3", "zoom", 1.1, crochet * 0.001, "expoOut")
                tweenShader("mirror4", "x", 0, crochet * 0.001, "backOut")
                tweenShader("mirror4", "y", 0, crochet * 0.001, "backInOut")
            end

            if s16 == 0 then
                m(false,true,"","Xdirection",0,alt,2,crochet,"cubeIn")
            elseif s16 == 4 then
                tweenShader("bars", "effect", 0.3, crochet * 0.001, "cubeIn")
            elseif s16 == 8 then
                    angle = 15 * ((curStep / 16) % 2 == 0 and 1 or -1)
                 tweenShader("bars", "effect", 0.15, crochet * 0.002, "backOut")
                 bloomBurst(3,8,"quadOut",false)
                m(false,true,"","Xdirection",0,0,2,crochet,"backOut")
            end

            if s64 == 0 then
                bf = false
                shaggy = true

            elseif s64 == 24 then
                local cycle = math.floor(curStep / 64) % 2
                local a = (cycle == 0) and 0 or 1
                local b = (cycle == 0) and 1 or 2
                st(true,true,'mirror3','x','x',a,b,4,crochet,"cubeInOut")

            elseif s64 == 32 then
                bf = true
                shaggy = false
            end

        end
    end



    if curStep == 648 then
            angle = 15 
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")  
    elseif curStep == 652 then
         m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == 656 then 
        m(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
        angle = -15 
    elseif curStep == 660 then
        st(true,true,'mirror3','x','x',-2,0,4,crochet,"cubeInOut")
    elseif curStep == 664 then
        m(false,true,"","zoom",0,0.6,2,crochet,"cubeIn")
    elseif curStep == 668 then
        --st(true,true,'mirror3','y','y',0,2,3,crochet,"cubeInOut")

         m(false,true,"","angle",0,-15,1,crochet,"cubeIn")
         m(false,true,"","x",0,0.1,1,crochet,"cubeIn")
    elseif curStep == 672 then
          ts('bars','effect',0.2,crochet*0.002,"backOut")
          bloomBurst(4,8,"quadOut",false)
          y = 0.2
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        ts('fish','power',0.25,crochet*0.001,"cubeOut")
        m(false,true,"","angle",0,0,1,crochet,"cubeOut")
         m(false,true,"","x",0,0,1,crochet,"cubeOut")
     elseif curStep == 676 then
         m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
        m(false,true,"","angle",0,15,1,crochet,"cubeIn")
         m(false,true,"","x",0,-0.1,1,crochet,"cubeIn")
        ts('fish','power',0.15,crochet*0.001,"cubeIn")
       -- st(true,true,'mirror3','y','y',-2,0,3,crochet,"cubeInOut")
    elseif curStep == 680 then
        y = -0.2
        ts('fish','power',0.25,crochet*0.001,"cubeOut")
          bloomBurst(4,8,"quadOut",false)
          ts('bars','effect',0.25,crochet*0.002,"backOut")
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        m(false,true,"","angle",0,0,2,crochet,"cubeOut")
         m(false,true,"","x",0,0,2,crochet,"cubeOut")
    elseif curStep == 684 then
         m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
        ts('fish','power',0.15,crochet*0.001,"cubeIn")
    elseif curStep == 688 then
        st(true,true,'mirror2','dist','dist',-0.35,0,8,crochet,"cubeOut")
        ts('bars','effect',0.35,crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,3,2,crochet,"cubeOut")
        m(true,true,"angle","angle",25,0,3,crochet,"cubeOut")
    elseif curStep == 692 then
        ts('mirror3','zoom',2,crochet*0.003,"cubeIn")
    elseif curStep == 696 then
        bloomBurst(4,8,"quadOut",false)
         ts('bars','effect',0.55,crochet*0.002,"cubeIn")
        m(false,true,"","angle",0,90,2,crochet,"cubeIn")
        st(true,true,'mirror2','x','x',0,2,4,crochet,"cubeInOut")
         m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
    elseif curStep == 704 then
        bf = true
        ts('mirror3','zoom',1,crochet*0.001,"cubeOut")
          ts('bars','effect',0.1,crochet*0.002,"cubeOut")
        m(true,true,"angle","angle",-90,0,4,crochet,"cubeOut")
         bloomBurst(4,8,"quadOut",false)
        m(true,true,"zoom","zoom",0,1,6,crochet,"cubeOut")
         m(true,true,"y","y",1,0,4,crochet,"cubeOut")
    elseif curStep == 716 or curStep == 724 or curStep == 732 then
         m(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
    elseif curStep == 720 then
         m(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
         m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
    elseif curStep == 728 then
        st(true,true,'mirror2','x','x',-2,0,4,crochet,"cubeInOut")
         m(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
         m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
    elseif curStep == 736 then
         m(false,true,"","zoom",0,1,3,crochet,"cubeOut")
        bloomBurst(4,8,"quadOut",false)
    elseif curStep == 744 then
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
    elseif curStep == 748 then
        m(false,true,"","zoom",0,0.85,1,crochet,"cubeIn")
    elseif curStep == 752 then
        ts('bloom','brightness',-0.2,crochet*0.004,"cubeIn")
        stage("bot",0,1,crochet,4,"cubeIn")
         -- st(true,true,'color','hueShift','hueShift',0,1,4,crochet,"cubeIn")
          ts('mirror2','dist',-0.5,crochet*0.002,"cubeOut")
        screenShake(0.008,16,true,"game")
         ts('bump','barrel',-2,crochet*0.004,"cubeIn")
         bloomBurst(8,8,"quadOut",false)
        ts('mirror2','angle',15,crochet*0.001,"cubeOut")
         ts('mirror2','x',-0.5,crochet*0.001,"cubeOut")
        m(false,true,"","zoom",0,3,1,crochet,"cubeOut")
        m(true,true,"Xdirection","Xdirection",1,0,2,crochet,"cubeOut")
        shaggy,bf,y = true,false,0.2
    elseif curStep == 756 or curStep == 764 then
        ts('mirror2','angle',0,crochet*0.001,"cubeIn")
        m(false,true,"","zoom",0,0.6,1,crochet,"cubeIn")
         ts('mirror2','x',0,crochet*0.001,"cubeIn")
     elseif curStep == 760 then
        ts('mirror2','dist',0,crochet*0.002,"cubeIn")
         m(true,true,"Xdirection","Xdirection",-1,0,2,crochet,"cubeOut")
        shaggy,bf,y = false,true,-0.2
         ts('mirror2','x',0.5,crochet*0.001,"cubeOut")
          ts('bars','effect',0.55,crochet*0.002,"cubeIn")
         --   ts('bars','angle1',-90,crochet*0.002,"cubeIn")
          ts('mirror2','angle',-15,crochet*0.001,"cubeOut")
         bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,3,1,crochet,"cubeOut")
     elseif curStep == 768 then
        ts('bloom','brightness',0,crochet*0.004,"cubeOut")
         m(true,true,"zoom","zoom",1,1.5,1,crochet,"cubeOut")
         ts('bars','angle1',-90,crochet*0.003,"cubeOut")
          ts('bars','effect',0,crochet*0.004,"cubeOut")
         bloomBurst(8,8,"quadOut",false)
       ts('bump','barrel',0,crochet*0.003,"cubeOut")
    elseif curStep == 772 or curStep == 788 or curStep == 836 or curStep == 852 then
        local ang = (curStep == 772 or curStep == 836) and 25 or -25

        m(false,true,"","zoom",0,2,1,crochet,"cubeIn")
        m(false,true,"","angle",0,ang,1,crochet,"cubeIn")

   elseif curStep == 776 or curStep == 792 or curStep == 840 or curStep == 856 then
        local x1, x2 = 0, 1  
        if curStep == 792 then
            x1, x2 = 1, 2   
        elseif curStep == 840 then
            x1, x2 = 0, -1 
        elseif curStep == 856 then
            x1, x2 = -1, -2 
        end
        st(true, true, 'mirror3', 'x', 'x', x1, x2, 3, crochet, "cubeInOut")
        m(false, true, "", "angle", 0, 0, 2, crochet, "cubeOut")
        m(false, true, "", "zoom", 0, 3, 1, crochet, "cubeOut")

     elseif curStep == 780 or curStep == 796 or curStep == 844 or curStep == 860 then
         m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
     elseif curStep == 784 or curStep == 848 then
         m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
     elseif curStep == 800 or curStep == 816 then
        if curStep == 800 then
             ts('bloom','brightness',-0.2,crochet*0.008,"cubeIn")
        end
        m(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")
        m(false,true,"","angle",0,-15,2,crochet,"cubeOut")
        bf,shaggy = false,true
         setProperty('', 'cameraSpeed', 3)
     elseif curStep == 808 then
          bf,shaggy = true,false
        m(false,true,"","zoom",0,2,2,crochet,"cubeOut")
        m(false,true,"","angle",0,15,2,crochet,"cubeOut")
     elseif curStep == 824 then
        bf,shaggy = true,false
        st(true, true, 'mirror3', 'y', 'y', 0, 2, 4, crochet, "cubeInOut")
         m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
        m(false,true,"","angle",0,0,2,crochet,"cubeOut")
     elseif curStep == 832 then
        bf,shaggy = false,true
         ts('bloom','brightness',0,crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
     elseif curStep == 864 then
        m(false,true,"","zoom",0,2,2,crochet,"cubeOut")
        m(true,true,"angle","angle",25,0,2,crochet,"cubeOut")
     elseif curStep == 872 then
          m(false,true,"","zoom",0,3,1,crochet,"cubeOut")
        m(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")
     elseif curStep == 876 then
        m(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
     elseif curStep == 880 then
         tween("blackBG", {alpha = 0.45}, crochet * 0.004, "quadOut")
         ts("fish","power",0.25,crochet*0.002,"cubeOut")
        ts('bump','barrel',-2,crochet*0.004,"cubeIn")
         ts('bloom','brightness',1,crochet*0.004,"cubeIn")
        ts('bars','angle1',0,crochet*0.004,"cubeIn")
          ts('bars','effect',0.55,crochet*0.004,"cubeIn")
         m(false,true,"","zoom",0,5,8,crochet,"cubeOut")
     elseif curStep == 888 then
      --  m(false,true,"","zoom",0,10,2,crochet,"cubeIn")
        m(false,true,"","angle",0,90,2,crochet,"cubeIn")
         ts("fish","power",0.15,crochet*0.002,"cubeIn")
     elseif curStep == 896 then
        ts('mirror2','dist',-0.1,crochet*0.006,"cubeOut")
        perlinSpeed,shaggy,perroxd = 3,false,true
        m(true,true,"angle","angle",-90,0,2,crochet,"cubeOut")
        m(true,true,"y","y",1,0,6,crochet,"cubeOut")
        flashCamera("game","",crochet*0.002)
        ts('bump','barrel',0,crochet*0.002,"cubeOut")
         ts('bloom','brightness',-0.15,crochet*0.002,"cubeOut")
          ts('bars','effect',0.15,crochet*0.004,"cubeOut")
         m(true,true,"zoom","zoom",0,1,6,crochet,"cubeOut")
          setProperty('','cameraSpeed',1)
        setShaderProperty("jitter","gAmnt",0.003)
    end
 
   if curStep >= 768 and curStep < 880 then 
        local s8  = curStep % 8
        local s16 = curStep % 16

        if s16 == 0 then
            bloomBurst(4, 8, "quadOut", false)
            tween("blackBG", {alpha = 0.45}, crochet * 0.001, "quadOut")

        elseif s16 == 4 then
            tween("blackBG", {alpha = 1}, crochet * 0.003, "cubeIn")
        end
           if s8 == 0 then
            ts("fish","power",0.35,crochet*0.001,"cubeOut")
        elseif s8 == 4 then
            ts("fish","power",0.1,crochet*0.001,"cubeIn")
        end
    end
    if curStep >= 768 and curStep < 880 and curStep % 8 == 0 then
                y = ((curStep / 8) % 2 == 0) and 0.2 or -0.2
            end
        if curStep >= 696 and curStep < 704 and curStep % 2 == 0 then
            local dir = (curStep % 4 == 0) and 0.2 or -0.2
            st(true, true, 'mirror3', 'x', 'x', dir, 0, 1, crochet, "cubeOut")
        end
        if curStep >= 384 and curStep < 624 then
            local m8 = curStep % 8
            if m8 == 0 or m8 == 4 then
                ts('mirror3','zoom', m8 == 0 and 1 or 0.8, crochet*0.001, m8 == 0 and "quadOut" or "cubeIn")
            end
        end
        if curStep >= 128 and curStep < 288 then
            local m32 = curStep % 32
            if m32 == 0 then
                lol = false
            elseif m32 == 20 then
                local sign = (math.floor(curStep / 32) % 2 == 0) and 1 or -1
                m(false,true,"","zoom",0,0.7,1,crochet,"quadIn")
                m(false,true,"","angle",0,15 * sign,1,crochet,"quadIn")
            elseif m32 == 24 then
                lol = true
                m(false,true,"","angle",0,0,2,crochet,"quadOut")
                m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
            end
        end

        if curStep == 944 then
            ts('bump','barrel',-1,crochet*0.004,"cubeIn")
           angle = 15
           ts('bars','effect',0.55,crochet*0.004,"cubeIn")
            m(false,true,"","zoom",0,2,2,crochet,"cubeOut")
        elseif curStep == 952 then
            angle = -15
            m(false,true,"","zoom",0,3,1,crochet,"cubeOut")
        elseif curStep == 956 then
            m(false,true,"","zoom",0,0.7,1,crochet,"cubeIn")
        elseif curStep == 960 then
            ts('bump','barrel',0,crochet*0.004,"cubeOut")
            ts('bars','effect',0.15,crochet*0.004,"cubeOut")
            m(false,true,"","zoom",0,1,6,crochet,"cubeOut")
        elseif curStep == 1008 then
            ts('mirror2','dist',-0.5,crochet*0.004,"cubeIn")
            ts('fish','power',0.45,crochet*0.004,"cubeIn")
            m(false,true,"","zoom",0,2,2,crochet,"cubeOut")
            m(false,true,"","angle",0,90,4,crochet,"cubeIn")
        elseif curStep == 1016 then
             tween("blackBG", {alpha = 1}, crochet * 0.002, "cubeIn")
            m(false,true,"","zoom",0,6,4,crochet,"cubeOut")
        elseif curStep == 1024 then
             m(true,true,"angle","angle",-90,0,4,crochet,"cubeOut")
            ts('fish','power',0.1,crochet*0.002,"cubeOut")
              ts('mirror2','dist',-0.15,crochet*0.006,"cubeOut")
             tween("blackBG", {alpha = 0}, crochet * 0.002, "cubeOut")
            m(true,true,"zoom","zoom",0,1,6,crochet,"cubeOut")
        elseif curStep == 1056 then
             tweenShader("mirror4", "zoom", 3, crochet * 0.004, "cubeOut")
             ts('mirror2','dist',-0.5,crochet*0.004,"cubeOut")
            ts('blur','amt',2,crochet*0.004,"cubeOut")
            m(false,true,"","zoom",0,0.8,4,crochet,"cubeIn")
            ts('bump','barrel',-2,crochet*0.008,"cubeIn")
        elseif curStep == 1072 then
            tweenShader("mirror4", "zoom", 1, crochet * 0.004, "cubeIn")
              ts('mirror2','dist',-0.15,crochet*0.004,"cubeIn")
            ts('blur','amt',0,crochet*0.004,"cubeIn")
            ts('bars','effect',0.25,crochet*0.002,"cubeOut")
             m(false,true,"","zoom",0,3,2,crochet,"cubeout")
             m(true,true,"angle","angle",-25,0,4,crochet,"cubeOut")
        elseif curStep == 1080 then
            ts('bars','effect',0.1,crochet*0.002,"cubeIn")
             m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
        elseif curStep == 1088 then
               m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
             ts('bump','barrel',0,crochet*0.004,"cubeOut")
        elseif curStep == 1116 then
            m(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
        elseif curStep == 1120 then
            ts('bars','effect',0.3,crochet*0.004,"cubeOut")
            ts('bump','barrel',-3,crochet*0.008,"cubeIn")
            ts('blur','amt',3,crochet*0.006,"cubeIn")
             m(false,true,"","zoom",0,2.5,4,crochet,"cubeOut")
             m(false,true,"","angle",0,180,4,crochet,"cubeOut")
              ts('smoker','strength',2,crochet*0.008,"cubeIn")
              
        elseif curStep == 1136 then
              ts('fish','power',0.5,crochet*0.004,"cubeIn")
              
               ts('bars','effect',0.55,crochet*0.004,"cubeIn")
            -- ts("bloom","brightness",1,crochet*0.004,"cubeIn")
             m(false,true,"","zoom",0,10,4,crochet,"cubeIn")
             m(false,true,"","angle",0,360,4,crochet,"cubeIn")
        elseif curStep == 1152 then
             m(false,true,"","Xdirection",0,0,2,crochet,"backOut")
                       ts('smoker','strength',0,crochet*0.004,"backOut")
             
              perroxd = false
        end
        if curStep >= 1060 and curStep < 1088 then
            if curStep % 4 == 0 then
                local dir = (math.floor(curStep / 4) % 2 == 0) and 0.2 or -0.2
                st(true, true, 'mirror4', 'x', 'x', dir, 0, 0.5, crochet, "cubeOut")
            end
        end
    drop(1152)
    mitadtext(1408)
end

function parte1(s, q)
    if curStep == s+16 then
        ts('fish','power',0.25,crochet*0.001,"cubeOut")
         ts('bump','barrel',-2,crochet*0.001,"cubeOut")
        c(false,true,"dadCharacter0",255,25,0,0,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,0,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,0,crochet,1,"cubeOut")
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        y, angle = 0.3, 25
        bloomBurst(4,8,"quadOut",false)
        m(true,true,"Ydirection","Ydirection",1.5,0,2,crochet,"cubeOut")
        st(true,true,'mirror2','dist','dist',0,-0.2,1,crochet,"cubeOut")
        if q then
            stage("bot",0.8,1,crochet,2,"")
        --    st(true,true,'color','hueShift','hueShift',0.8,1,2,crochet,"linear")
        else
             stage("bot",-0.1,0.25,crochet,2,"")
        --    st(true,true,'color','hueShift','hueShift',-0.1,0.25,2,crochet,"linear")
        end
    elseif curStep == s+20 or curStep == s+28 then
        ts('bump','barrel',0,crochet*0.001,"cubeIn")
        ts('fish','power',0,crochet*0.001,"cubeIn")
        c(false,true,"dadCharacter0",255,25,0,1,crochet,1,"cubeIn")
        c(false,true,"dadCharacter1",25,112,255,1,crochet,1,"cubeIn")
        c(false,true,"boyfriend",238,92,164,1,crochet,1,"cubeIn")
        ts('mirror2','dist',0,crochet*0.001,"cubeIn")
        m(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
    elseif curStep == s+24 then
         ts('bump','barrel',-2,crochet*0.001,"cubeOut")
        ts('fish','power',0.25,crochet*0.001,"cubeOut")
        c(false,true,"dadCharacter0",255,25,0,0,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,0,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,0,crochet,1,"cubeOut")
        m(true,true,"Ydirection","Ydirection",-1.5,0,2,crochet,"cubeOut")
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        y, angle = -0.3, -25
        bloomBurst(4,8,"quadOut",false)
        st(true,true,'mirror2','dist','dist',0,-0.2,1,crochet,"cubeOut")
        if q then
              stage("bot",0.25,0,crochet,2,"")
        --    st(true,true,'color','hueShift','hueShift',0.25,0,2,crochet,"linear")
        else
             stage("bot",0.5,0,crochet,2,"")
         --   st(true,true,'color','hueShift','hueShift',0.5,0,2,crochet,"linear")
        end
    elseif curStep == s+32 then
        if q then
             ts('bump','barrel',-1,crochet*0.004,"cubeIn")
            matt = true
            angle, x = 15, 0.1
            m(false,true,"","Xdirection",0,1.5,1,crochet,"quadOut")
            m(false,true,"","y",0,1,2,crochet,"quadOut")
            m(false,true,"","x",0,-0.3,3,stepCrochet,"quadOut")
        else
            m(false,true,"","angle",0,15,4,stepCrochet,"quadOut")
            m(false,true,"","x",0,-0.5,4,stepCrochet,"quadOut")
        end
        ts('mirror2','dist',0,crochet*0.002,"quadOut")
        m(false,true,"","zoom",0,1,2,crochet,"quadOut")
    elseif (curStep == s+35 or curStep == s+41) and q then
        m(false,true,"","zoom",0,1,2,crochet,"quadOut")
        m(false,true,"","x",0,0,3,stepCrochet,"cubeIn")
    elseif (curStep == s+36 or curStep == s+44) and not q then
        m(false,true,"","angle",0,0,4,stepCrochet,"cubeIn")
        m(false,true,"","x",0,0,4,stepCrochet,"cubeIn")
    elseif curStep == s+38 and q then
        angle, x = -15, -0.1
        m(false,true,"","Xdirection",0,-1.5,1,crochet,"quadOut")
        m(false,true,"","x",0,0.3,3,stepCrochet,"quadOut")
    elseif curStep == s+40 and not q then
        m(false,true,"","angle",0,-15,4,stepCrochet,"quadOut")
        m(false,true,"","x",0,0.5,4,stepCrochet,"quadOut")
    elseif curStep == s+44 and q then
        m(false,true,"","Xdirection",0,0,2,crochet,"quadOut")
        m(false,true,"","x",0,-2,2,crochet,"quadOut")
        angle, x = 15, 0.1
        m(false,true,"","y",0,2,3,crochet,"quadOut")
    elseif curStep == s+48 then
        ts('fish','power',0.25,crochet*0.004,"cubeIn")
         ts('bump','barrel',0,crochet*0.002,"cubeOut")
        if q then
            ts('mirror2','zoom',2.5,crochet*0.002,"cubeOut")
            m(true,true,"barrel","barrel",-1,0,2,crochet,"cubeOut")
        else
            m(false,true,"","zoom",0,3,2,crochet,"cubeOut")
            m(false,true,"","angle",0,180,4,crochet,"quadInOut")
            ts('bump','barrel',-1,crochet*0.004,"cubeIn")
            st(true,true,'mirror2','x','x',-2,0,4,crochet,"cubeIn")
        end
    elseif curStep == s+56 then
        if q then
            setShaderProperty("jitter","gAmnt",0.15)
            ts('bump','barrel',-1,crochet*0.002,"cubeIn")
            ts('mirror2','zoom',0.8,crochet*0.002,"cubeIn")
            ts('mirror2','angle',-25,crochet*0.002,"cubeIn")
        else
            m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
        end
    elseif curStep == s+60 and not q then
        ts('blur','amt',2,crochet*0.001,"cubeIn")
    elseif curStep == s+64 then
        ts('fish','power',0.15,crochet*0.002,"quadOut")
        bloomBurst(8,8,"quadOut",false)
        if q then
            matt, bf = false, true
            setShaderProperty("jitter","gAmnt",0)
            ts('bump','barrel',0,crochet*0.002,"quadOut")
            ts('mirror2','zoom',1,crochet*0.002,"quadOut")
            ts('mirror2','angle',0,crochet*0.002,"quadOut")
        else
            bf = false
            ts('bump','barrel',0,crochet*0.002,"cubeOut")
            m(false,true,"","zoom",0,1,4,crochet,"cubeOut")
            ts('blur','amt',0,crochet*0.002,"cubeOut")
            m(false,true,"","angle",0,360,3,crochet,"cubeOut")
        end
    end
    if q and curStep >= s+56 and curStep < s+64 and curStep % 2 == 0 then
        local sign = (math.floor(curStep / 2) % 2 == 0) and 0.15 or -0.15
        m(true,true,"x","x",sign,0,0.5,crochet,"quadOut")
    end
end

function drop(s)
    if curStep >= s and curStep < s+256 then
        local m16 = curStep % 16

        if m16 == 0 or m16 == 8 then
            ts('greyscale','strength', m16==0 and 0 or 1, crochet*0.002, m16==0 and "cubeOut" or "cubeIn")
            y = (m16 == 0 and 0.15 or -0.16)
            
        end
        local m8 = curStep % 8
        if m8 == 0 or m8 == 4 then
            ts('mirror3','zoom', m8==0 and 1 or 0.87, crochet*0.001, m8==0 and "quadOut" or "cubeIn")
        end
       
    end
    if curStep >= s+48 and curStep < s+64 then
        local m8 = curStep % 8
        if m8 == 0 or m8 == 4 then
            st(true,true,'mirror3','y','y', m8==0 and -0.2 or 0.2,0,1,crochet,"cubeOut")
        end
    end
    if (curStep >= s+160 and curStep < s+176) or (curStep >= s+224 and curStep < s+240) then
        local m4 = curStep % 4
        if m4 == 0 or m4 == 2 then angle = (m4==0 and 10 or -10) end
    end
    if curStep == s then
        ts('blur','amt',0,crochet*0.004,"cubeOut")
      --   ts("bloom","brightness",0,crochet*0.002,"cubeOut")
        setProperty('', 'cameraSpeed', 3)
        hud(0,crochet,4,'cubeOut')
        lol = true
        setShaderProperty("jitter","gAmnt",0.05)
        flashCamera("game","",crochet*0.002)
        -- stage("set",1.1)
     --   setShaderProperty('color','hueShift',1.1)
        shaggy = true
        ts('fish','power',0.2,crochet*0.003,"cubeOut")
        screenShake(0.008,256,false,"game")
        ts('bars','effect',0.1,crochet*0.004,"cubeOut")
        ts('bump','barrel',-1,crochet*0.004,"cubeIn")
        m(false,true,"","zoom",0,2.5,2,crochet,"cubeOut")
        m(true,true,"angle","angle",0,25,2,crochet,"cubeOut")
        st(true,true,'mirror3','y','y',-4,0,4,crochet,"cubeOut")
    elseif curStep == s+8 or curStep == s+72 then
        m(false,true,"","zoom",0,0.8,2,crochet,"cubeIn")
        m(false,true,"","angle",0,-25,2,crochet,"cubeIn")
    elseif curStep == s+16 then
        tween("blackBG",{alpha=1},crochet*0.004,"cubeIn")
        ts('bump','barrel',0,crochet*0.002,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        m(false,true,"","angle",0,0,2,crochet,"cubeOut")
        angle, x = 15,0.1
    elseif curStep == s+20 or curStep == s+28 then
        m(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
    elseif curStep == s+24 then
        angle, x = -15,-0.1
        ts('mirror2','x',2,crochet*0.004,"cubeInOut")
        m(false,true,"","angle",0,180,2,crochet,"cubeIn")
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        ts('tvdist','size',0.25,crochet*0.002,"cubeIn")
    elseif curStep == s+32 then
        angle, y = 15,0.1
        m(true,true,"Ydirection","Ydirection",1.5,0,2,crochet,"cubeOut")
        m(false,true,"","angle",0,360,3,crochet,"cubeOut")
        c(false,true,"dadCharacter0",255,25,0,0,crochet,4,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,0,crochet,4,"cubeOut")
        c(false,true,"boyfriend",238,92,164,0,crochet,4,"cubeOut")
        ts('mirror2','dist',-0.25,crochet*0.004,"cubeIn")
        tween("blackBG",{alpha=0.45},crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,1.5,3,crochet,"cubeOut")
        ts('bars','effect',0.2,crochet*0.003,"cubeOut")
    elseif curStep == s+40 then
        angle, y = -15,-0.1
        m(true,true,"Ydirection","Ydirection",-1.5,0,2,crochet,"cubeOut")
        tween("blackBG",{alpha=0.9},crochet*0.002,"cubeIn")
    elseif curStep == s+44 then
        ts('bars','effect',0.3,crochet*0.001,"cubeIn")
        ts('bump','barrel',-1,crochet*0.001,"cubeIn")
        m(true,true,"angle","angle",0,-45,1,crochet,"cubeIn")
        m(false,true,"","zoom",0,2.5,1,crochet,"cubeIn")
    elseif curStep == s+48 then
        m(false,true,"","Ydirection",0,1,4,crochet,"cubeIn")
        angle = 15
        m(false,true,"","zoom",0,3,1,crochet,"cubeIn")
        m(false,true,"","angle",0,-90,1,crochet,"cubeIn")
    elseif curStep == s+52 then
        angle = -15
        m(false,true,"","zoom",0,3.5,1,crochet,"cubeIn")
        m(false,true,"","angle",0,-135,1,crochet,"cubeIn")
    elseif curStep == s+56 then
        angle = 15
        ts("bloom","brightness",1,crochet*0.002,"cubeIn")
        ts("jitter","gAmnt",0.1,crochet*0.0017,"cubeIn")
        m(false,true,"","zoom",0,4,1,crochet,"cubeIn")
        ts('bars','angle1',-90,crochet*0.002,"cubeIn")
        ts('bars','effect',0.55,crochet*0.002,"cubeIn")
        ts('mirror2','x',2,crochet*0.004,"cubeInOut")
        m(false,true,"","angle",0,-180,1,crochet,"cubeIn")
        ts('bump','barrel',0,crochet*0.002,"cubeIn")
        ts('tvdist','size',0,crochet*0.002,"cubeIn")
    elseif curStep == s+60 then
        angle = -15
        m(false,true,"","zoom",0,8,1,crochet,"cubeIn")
        m(false,true,"","angle",0,-360,1,crochet,"cubeIn")
    elseif curStep == s+64 then
        shaggy, bf = false, true
        m(false,true,"","Ydirection",0,0,2,crochet,"cubeOut")
        ts("bloom","brightness",0,crochet*0.001,"cubeOut")
        setShaderProperty("jitter","gAmnt",0.05)
        c(false,true,"dadCharacter0",255,25,0,1,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,1,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,1,crochet,1,"cubeOut")
        tween("blackBG",{alpha=0.45},crochet*0.004,"cubeIn")
        ts('mirror2','dist',0,crochet*0.002,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        ts('bump','barrel',-2,crochet*0.004,"cubeIn")
        m(true,true,"zoom","zoom",1,2.5,2,crochet,"cubeOut")
        m(false,true,"","angle",0,25,2,crochet,"cubeOut")
        st(true,true,'mirror3','y','y',4,0,4,crochet,"cubeOut")
        ts('bars','effect',0.1,crochet*0.004,"cubeOut")
    elseif curStep == s+80 then
        ts('bars','effect',0.25,crochet*0.004,"cubeIn")
        tween("blackBG",{alpha=1},crochet*0.004,"cubeIn")
        st(true,true,'mirror3','x','x',0,1,2,crochet,"cubeOut")
        ts('bump','barrel',0,crochet*0.002,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        m(false,true,"","angle",0,0,2,crochet,"cubeOut")
        angle, x = 15,0.1
    elseif curStep == s+84 then
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == s+88 then
        angle, x = -15,-0.1
        bloomBurst(8,8,"quadOut",false)
        ts('mirror3','x',2,crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        ts('tvdist','size',0.25,crochet*0.002,"cubeIn")
    elseif curStep == s+92 then
        m(false,true,"","zoom",0,10,1,crochet,"cubeIn")
        m(false,true,"","angle",0,90,1,crochet,"cubeIn")
    elseif curStep == s+96 then
        m(false,true,"","Xdirection",0,-1,2,crochet,"cubeOut")
        ts('bars','angle1',0,crochet*0.003,"cubeOut")
        c(false,true,"boyfriend",238,92,164,0,crochet,1,"cubeOut")
        ts('bump','barrel',-1,crochet*0.002,"cubeOut")
        m(true,true,"zoom","zoom",0.25,1.5,4,crochet,"cubeOut")
        m(true,true,"angle","angle",-90,0,4,crochet,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
    elseif curStep == s+104 then
        m(false,true,"","Xdirection",0,0,2,crochet,"cubeIn")
    elseif curStep == s+108 then
        angle = 15
        st(true,true,'mirror3','y','y',-2,0,3,crochet,"cubeInOut")
    elseif curStep == s+112 then
        angle = -15
        m(false,true,"","Xdirection",0,1,2,crochet,"cubeOut")
        c(false,true,"boyfriend",238,92,164,1,crochet,4,"cubeIn")
        tween("blackBG",{alpha=0.45},crochet*0.004,"cubeIn")
        ts('mirror2','dist',-0.35,crochet*0.004,"cubeIn")
        m(false,true,"","zoom",0,2.5,2,crochet,"cubeOut")
    elseif curStep == s+120 then
        angle = 15
        m(false,true,"","Xdirection",0,0,2,crochet,"cubeIn")
        ts('smoker','strength',2,crochet*0.002,"cubeIn")
        ts("jitter","gAmnt",0.1,crochet*0.0017,"cubeIn")
        ts("bars","effect",0.55,crochet*0.002,"cubeIn")
        m(false,true,"","angle",0,90,2,crochet,"cubeIn")
        m(false,true,"","zoom",0,3,1,crochet,"cubeOut")
        ts('tvdist','size',0,crochet*0.002,"cubeIn")
    elseif curStep == s+124 then
        m(false,true,"","zoom",0,5,1,crochet,"cubeIn")
    elseif curStep == s+128 then
        ts('smoker','strength',0,crochet*0.002,"cubeOut")
        bf, shaggy = false, true
        setShaderProperty("jitter","gAmnt",0.05)
        ts('mirror2','dist',0,crochet*0.002,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        ts('bump','barrel',0,crochet*0.002,"cubeOut")
        m(true,true,"zoom","zoom",1,2,1,crochet,"cubeOut")
        m(false,true,"","angle",0,0,4,crochet,"cubeOut")
        ts('bars','effect',0.1,crochet*0.004,"cubeOut")
        st(true,true,'mirror3','x','x',0,1,2,crochet,"cubeOut")
    elseif curStep == s+132 then
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")
    elseif curStep == s+136 then
        st(true,true,'mirror3','x','x',1,2,2,crochet,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
    elseif curStep == s+140 then
        angle = 15
        m(false,true,"","zoom",0,0.5,1,crochet,"cubeIn")
    elseif curStep == s+144 then
        m(false,true,"","angle",0,-180,4,crochet,"cubeIn")
        ts("bars","effect",0.35,crochet*0.004,"cubeIn")
        m(false,true,"","zoom",0,3,2,crochet,"cubeOut")
        tween("blackBG",{alpha=1},crochet*0.004,"cubeIn")
        ts('mirror2','dist',-0.3,crochet*0.004,"cubeIn")
        ts('fish','power',0.35,crochet*0.004,"cubeIn")
    elseif curStep == s+152 then
        angle = -15
        m(false,true,"","zoom",0,0.6,2,crochet,"cubeIn")
        st(true,true,'mirror3','y','y',0,4,4,crochet,"cubeInOut")
        ts('tvdist','size',0.25,crochet*0.002,"cubeIn")
    elseif curStep == s+160 then
        ts("bars","effect",0.15,crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,2,2,crochet,"cubeOut")
        m(true,true,"angle","angle",90,0,4,crochet,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        setShaderProperty("jitter","gAmnt",0.05)
        c(false,true,"dadCharacter0",255,25,0,0,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,0,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,0,crochet,1,"cubeOut")
    elseif curStep == s+168 then
        m(false,true,"","zoom",0,5,2,crochet,"cubeIn")
        tween("blackBG",{alpha=0.45},crochet*0.002,"cubeIn")
        ts('fish','power',0.15,crochet*0.002,"cubeIn")
    elseif curStep == s+176 then
        ts('tvdist','size',0,crochet*0.002,"cubeOut")
        ts('bars','angle1',90,crochet*0.004,"cubeOut")
        ts('bump','barrel',-1,crochet*0.004,"cubeIn")
        m(true,true,"zoom","zoom",0.25,2.5,4,crochet,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","angle",0,15,2,crochet,"cubeOut")
        c(false,true,"dadCharacter0",255,25,0,1,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,1,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,1,crochet,1,"cubeOut")
    elseif curStep == s+184 then
        ts('bars','effect',0.55,crochet*0.002,"cubeIn")
        m(false,true,"","zoom",0,1,2,crochet,"cubeIn")
        ts('mirror2','dist',0,crochet*0.002,"cubeIn")
        m(false,true,"","angle",0,-15,2,crochet,"cubeIn")
    elseif curStep == s+188 then
    elseif curStep == s+192 then
        bloomBurst(8,8,"quadOut",false)
        bf, shaggy = true,false
        setShaderProperty("jitter","gAmnt",0.05)
        ts('bump','barrel',0,crochet*0.002,"cubeOut")
        ts('bars','effect',0.2,crochet*0.002,"cubeOut")
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        st(true,true,'mirror3','y','y',0,1,2,crochet,"cubeOut")
        m(true,true,"angle","angle",90,0,4,crochet,"cubeOut")

    elseif curStep == s+196 or curStep == s+204 then
        if curStep == s+204 then angle = -15 end
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")

    elseif curStep == s+200 then
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,2,1,crochet,"cubeOut")
        st(true,true,'mirror3','y','y',1,2,2,crochet,"cubeOut")

    elseif curStep == s+208 then
        angle = 15
        tween("blackBG",{alpha=1},crochet*0.004,"cubeIn")
        m(false,true,"","zoom",0,3,2,crochet,"cubeOut")
        ts('mirror2','dist',-0.4,crochet*0.002,"cubeOut")

    elseif curStep == s+212 then
        angle = -15
        st(true,true,'mirror3','x','x',0,1,3,crochet,"cubeInOut")

    elseif curStep == s+216 then
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,10,2,crochet,"cubeIn")
        ts('bars','angle1',0,crochet*0.002,"cubeIn")
        m(false,true,"","angle",0,-90,2,crochet,"cubeIn")
        ts('tvdist','size',0.25,crochet*0.002,"cubeIn")
    elseif curStep == s+224 then
        ts("bump","barrel",-1,crochet*0.008,"cubeIn")
        ts("bars","effect",0.15,crochet*0.002,"cubeOut")
        m(true,true,"zoom","zoom",0.25,2,2,crochet,"cubeOut")
        m(true,true,"angle","angle",90,0,4,crochet,"cubeOut")
        bloomBurst(8,8,"quadOut",false)
        setShaderProperty("jitter","gAmnt",0.05)
        c(false,true,"dadCharacter0",255,25,0,0,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,0,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,0,crochet,1,"cubeOut")
    elseif curStep == s+232 then
        st(true,true,'mirror3','x','x',1,2,3,crochet,"cubeInOut")
    elseif curStep == s+240 then
        angle = 15
        bloomBurst(8,8,"quadOut",false)
        m(false,true,"","zoom",0,3,2,crochet,"cubeOut")
        tween("blackBG",{alpha=0.45},crochet*0.004,"cubeIn")
    elseif curStep == s+248 then
        angle = -15
        bloomBurst(8,8,"quadOut",false)
        ts("blur","amt",2,crochet*0.002,"cubeIn")
        ts("bloom","brightness",1,crochet*0.002,"cubeIn")
        ts("bars","effect",0.55,crochet*0.002,"cubeIn")
        ts('mirror2','dist',0,crochet*0.002,"cubeIn")
        m(false,true,"","zoom",0,10,2,crochet,"cubeIn")
        ts('fish','power',0,crochet*0.002,"cubeIn")
    elseif curStep == s+256 then
        bf = false
        ts('bars','effect',0.07,crochet*0.003,"cubeOut")
        ts('mirror3','zoom',1,crochet*0.001,"quadOut")
        c(false,true,"dadCharacter0",255,25,0,1,crochet,1,"cubeOut")
        c(false,true,"dadCharacter1",25,112,255,1,crochet,1,"cubeOut")
        c(false,true,"boyfriend",238,92,164,1,crochet,1,"cubeOut")
        m(true,true,"zoom","zoom",0,1,4,crochet,"cubeOut")
        ts("bloom","brightness",0,crochet*0.001,"cubeOut")
    end
end
function mitadtext(s)

    
   if curStep == s then 
  
        ts('tvdist','size',0,crochet*0.016,"cubeIn")
        ts("bump","barrel",0,crochet*0.016,"cubeIn")
        set("defaultCamZoom",0.55)
        set("dadCharacter1.alpha",0)
          stage("set",0)
        set("boyfriend.alpha",0)
        lol=false
        posiciones("hud",50,"dadCharacter0")
        c(false,true,"dadCharacter0",0,0,0,0,crochet,2,"cubeOut")
        setTween("dadCharacter0","angleX",-90,0,crochet*0.004,"cubeOut")
        tween("dadCharacter0",{y=getActorY("dadCharacter0")-1500,alpha=1},crochet*0.005,"cubeOut")
        bloomShake(4,16,"cubeOut")
        ts('blur','amt',4,crochet*0.002,"cubeOut")
        ts('greyscale','strength',1,crochet*0.002,"cubeOut")
        setTween("uno","angleY",-90,0,crochet*0.0055,"quadOut")
    elseif curStep == s+16 then
        setTween("dadCharacter0","angleY",-86,0,crochet*0.004,"cubeOut")
    elseif curStep == s+20 then
        setTween("uno","angleY",90,90,crochet*0.006,"cubeIn") 
    elseif curStep == s+32 then
        ts('bars','effect',0,crochet*0.008,"cubeIn")
    elseif curStep == s+40 then
        tween("uno",{alpha=0,y=200},crochet*0.002,"cubeIn")
        setTween("dadCharacter0","angleY",86,0,crochet*0.0017,"cubeOut")
    elseif curStep == s+44 then
        tween("dadCharacter0",{y=getActorY("dadCharacter0")+1500},crochet*0.005,"cubeIn")
    elseif curStep == s+48 then
        ts('bars','effect2',0.1,crochet*0.002,"cubeOut")
        setTween("dadCharacter0","angleY",-86,0,crochet*0.0017,"cubeOut")
        m(false,true,"","zoom",0,2.5,2,crochet,"cubeOut")
        setTween("dos","angleY",-90,0,crochet*0.002,"cubeOut")
    elseif curStep == s+56 then
        ts('bars','effect2',0.55,crochet*0.002,"cubeIn")
        ts('blur','amt',0,crochet*0.002,"cubeIn")
        ts('greyscale','strength',0,crochet*0.002,"cubeIn")
        m(false,true,"","zoom",0,13,2,crochet,"cubeIn")
        setTween("dos","angleY",0,90,crochet*0.002,"cubeIn") 
    elseif curStep == s+60 then
        tween("dos",{alpha=0},crochet*0.002)
    elseif curStep == s+64 then
        bg=true
        posiciones("game")
        m(true,true,"y","y",1,0,4,crochet,"cubeOut")
        c(false,true,"dadCharacter0",0,0,0,1,crochet,2,"cubeOut")
        setProperty('','cameraSpeed',3)
        ts('bars','angle2',90,crochet*0.004,"quadOut")
        ts('bars','effect2',0.1,crochet*0.004,"quadOut")
        bloomShake(4,16,"cubeOut")
        st(true,true,'bloom','brightness','brightness',1,0,4,crochet,"cubeOut")
        stage("set",1.1) 
        m(true,true,"zoom","zoom",0,0.8,4,crochet,"cubeOut")
        set("dadCharacter0.alpha",0)
           set("dadCharacter0.y",getActorY("dadCharacter0")-1000)
       tween("dadCharacter0",{y=getActorY("dadCharacter0")+1000,alpha=1},crochet*0.003,"cubeOut")
    elseif curStep == s+96 then
       bloomBurst(8,8,"quadOut",false)
        set("boyfriend.y",getActorY("boyfriend")-1000)
        tween("boyfriend",{y=getActorY("boyfriend")+1000,alpha=1},crochet*0.003,"cubeOut")
    elseif curStep == s+104 then
        st(true,true,'blur','amt','amt',3,0,2,crochet,"cubeOut")
        screenShake(0.07,8,true,"game")
    elseif curStep == s+120 then
        bloomShake(4,8,"cubeOut")
        m(false,true,"","zoom",0,3,1,crochet,"cubeOut")
    elseif curStep == s+124 then
        m(false,true,"","zoom",0,0.8,1,crochet,"cubeIn")
    elseif curStep == s+128 then
         m(false,true,"","zoom",0,0.8,3,crochet,"cubeOut")
        set("dadCharacter1.y",getActorY("dadCharacter1")-1000)
        tween("dadCharacter1",{y=getActorY("dadCharacter1")+1000,alpha=1},crochet*0.006,"cubeOut")
        m(true,true,"barrel","barrel",0.25,0,3,crochet,"cubeOut")
        bloomShake(4,10,"cubeOut")
    elseif curStep == s+152 or curStep == s+344 then
        m(false,true,"","zoom",0,0.7,2,crochet,"cubeIn")
    elseif curStep == s+160 then
        bloomShake(4,10,"cubeOut")
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")
    elseif curStep == s+176 then
        m(false,true,"","zoom",0,2,2,crochet,"cubeOut")
    elseif curStep == s+184 then
        m(false,true,"","zoom",0,10,2,crochet,"cubeIn")
        tween("blackBG",{alpha=1},crochet*0.002,"cubeIn")
        ts('bars','effect2',0,crochet*0.002,"cubeIn")
        m(false,true,"","Ydirection",0,1,2,crochet,"cubeIn")
        ts('bloom','brightness',-1,crochet*0.002,"cubeIn")
    elseif curStep == s+192 then
        m(true,true,"Ydirection","Ydirection",-1,0,4,crochet,"cubeOut")
        ts('bars','angle2',0,crochet*0.002,"cubeOut")
        st(true,true,'bloom','brightness','brightness',1,0,4,crochet,"cubeOut")
       --set("defaultCamZoom",0.55)
       toggleTVandLuz(true)
        bloomShake(4,16,"cubeOut")
        tween("blackBG",{alpha=0.2},crochet*0.002,"cubeOut")
            stage("set",0.1)
        m(false,true,"","x",0,-0.3,4,crochet,"cubeOut")
        m(false,true,"","angle",0,15,4,crochet,"cubeOut")
        m(true,true,"zoom","zoom",0.25,1,4,crochet,"cubeOut")
        m(false,true,"","Xdirection",0,1.25,4,crochet,"cubeOut")
    elseif curStep == s+208 or curStep == s+240 or curStep == s+336 or curStep == s+368 then
        for _,v in pairs({"x","angle","Xdirection"}) do
            m(false,true,"",v,0,0,4,crochet,"cubeIn")
        end
    elseif curStep == s+216 then
        ts('bloom','brightness',1,crochet*0.002,"cubeIn")
    elseif curStep == s+224 or curStep == s+352 then
        m(false,true,"","Xdirection",0,-1.25,4,crochet,"cubeOut")
        m(false,true,"","x",0,0.25,4,crochet,"cubeOut")
        m(false,true,"","angle",0,-15,4,crochet,"cubeOut")
        ts('bloom','brightness',0,crochet*0.004,"cubeOut")

    elseif curStep == s+232 or curStep == s+200 then
        bloomShake(4,10,"cubeOut")

    elseif curStep == s+288 then
        m(true,true,"angle","angle",25,0,2,crochet,"cubeOut")

    elseif curStep == s+296 then
        bloomShake(8,10,"cubeOut")
        m(true,true,"angle","angle",-25,0,2,crochet,"cubeOut")

    elseif curStep == s+304 then
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        m(true,true,"angle","angle",25,0,2,crochet,"cubeOut")

    elseif curStep == s+308 or curStep == s+316 then
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")

    elseif curStep == s+312 then
        m(false,true,"","zoom",0,2.5,1,crochet,"cubeOut")
        m(true,true,"angle","angle",25,0,2,crochet,"cubeOut")

    elseif curStep == s+320 then
        m(false,true,"","zoom",0,1,2,crochet,"cubeOut")

    elseif curStep == s+328 then
        tween("a",{y=-200,angle=180},crochet*0.004,"cubeOut")
        m(false,true,"","zoom",0,1.5,2,crochet,"cubeOut")

    elseif curStep == s+332 then
        tween("i made it",{angleY=0},crochet*0.002,"cubeOut")

    elseif curStep == s+334 then
        ts('vidrio','strength',1,crochet*0.0015,"cubeOut")

    elseif curStep == s+336 then
        tween("blackBG",{alpha=1},crochet*0.002,"cubeOut")
        tween("camOther",{zoom=1.55},crochet*0.002,"cubeOut")
        ts('blur','amt',3,crochet*0.002,"cubeOut")
        ts('ca','strength',0.03,crochet*0.001,"cubeOut")
        screenShake(0.07,8,true,"game")
        screenShake(0.07,8,true,"other")

    elseif curStep == s+340 then
        ts('bloom','brightness',-1,crochet*0.001,"cubeIn")
       --ts('vidrio','zoom',3,crochet*0.001,"cubeIn")
       -- ts('vidrio','strength',1.5,crochet*0.001,"cubeIn")
        tween("i made it",{angleY=90,y=200},crochet*0.001,"cubeIn")
        tween("i made it",{alpha=0},crochet*0.002)
        m(false,true,"","zoom",0,1,1,crochet,"cubeIn")

    elseif curStep == s+344 then
        m(false,true,"","zoom",0,1.25,1,crochet,"cubeOut")
        bloomBurst(8,2,"cubeOut",false)
        screenShake(0.02,64,false,"game")
        tween("blackBG",{alpha=0},crochet*0.001,"cubeOut")
        ts('bars','effect',0.1,crochet*0.002,"cubeOut")
        ts('ca','strength',0,crochet*0.0001,"cubeOut")
        ts('blur','amt',3,crochet*0.012,"cubeIn")
        ts('Glitchy','AMT',0,crochet*0.0001,"cubeOut")
        st(true,true,'bloom','brightness','brightness',1,0,4,crochet,"cubeOut")
        m(true,true,"angle","angle",180,15,1,crochet,"cubeOut")

    elseif curStep == s+348 then
        m(false,true,"","angle",0,0,1,crochet,"cubeIn")

    elseif curStep == s+352 then
        bloomBurst(8,2,"cubeOut",false)
        m(false,true,"","zoom",0,1.5,1,crochet,"cubeOut")
        m(false,true,"","angle",0,-15,1,crochet,"cubeOut")
        ts('bars','effect2',0.1,crochet*0.002,"cubeOut")

    elseif curStep == s+356 then
        m(false,true,"","angle",0,-75,1,crochet,"cubeIn")

    elseif curStep == s+360 then
        bloomBurst(8,2,"cubeOut",false)
        ts('bars','effect',0.2,crochet*0.002,"cubeOut")
        m(false,true,"","y",0,1,2,crochet,"cubeOut")
        m(false,true,"","angle",0,0,1,crochet,"cubeOut")

    elseif curStep == s+364 then
        m(false,true,"","angle",0,15,1,crochet,"cubeIn")

    elseif curStep == s+368 then
        m(false,true,"","y",0,2,2,crochet,"cubeOut")
        m(false,true,"","zoom",0,2.5,1,crochet,"cubeOut")
        ts('bars','effect2',0.2,crochet*0.002,"cubeOut")
        bloomBurst(8,2,"cubeOut",false)
        m(false,true,"","angle",0,0,1,crochet,"cubeOut")
    end

    flashBlanco(s+70, "blanco", 1300, 0)
    flashBlanco(s+76, "blanco2", 1300, 0.35)
    flashBlanco(s+84, "blanco3", 600, 0.7)
    flashBlanco(s+88, "blanco4", 0, 1)

end

function playerTwoSing(data, time, type)
    if lol  then 
        FDGODTrail('dadCharacter0', data)
        FDGODTrail('dadCharacter1', data)
    end
end

local trailCount = 0
local trailLimit = 10
local zigzagDir = 1
local angleShift = 5

function FDGODTrail(character, data)
    local name = 'trail' .. trailCount
    destroySprite(name)
    makeSpriteCopy(name, character)
    set(name .. ".alpha", 1)

    if character == 'dadCharacter0' then
        setActorColor(name, 255, 120, 0)
    elseif character == 'dadCharacter1' then
        setActorColor(name, 0, 220, 255)
    else
        setActorColor(name, 255, 255, 255)
    end

    tween(name, { alpha = 0 }, stepCrochet * 0.001 * 24,"cubeInOut")
    tweenScaleX(name, 2, stepCrochet * 0.001 * 16, 'cubeIn', 'trailFinish')
    tweenScaleY(name, 2, stepCrochet * 0.001 * 16, 'cubeIn')

    local angle = data * (math.pi / 2)
    local shift = math.rad(angleShift) * zigzagDir

    local offsetX = 350 * math.sin(angle + shift)
    local offsetY = 50 * math.cos(angle + shift)
    tweenActorProperty(name, 'x', offsetX, stepCrochet * 0.001 * 16,"quadIn")
    tweenActorProperty(name, 'y', offsetY, stepCrochet * 0.001 * 16,"quadIn")

    setActorLayer(name, getActorLayer(character) + 1)
    setBlendMode(name, "ADD")

    zigzagDir = -zigzagDir
    trailCount = (trailCount + 1) % trailLimit
end
