local posicionesTexto = {}
local sprites = {
    {'1', '', 0, 0,85,"other"},--250
    {'2', '', 0, 0,85,"other"},--250
    {'3', '', 0, 0,85,"other"},--250
    {'4', '', 0, 0,85,"other"},--250
    {'5', '', 0, 0,85,"other"}
}
function createPost()
       hudTween(0, crochet, 1, "quadOut")
       set("camHUD.alpha", 0)
    for _, s in ipairs(sprites) do
            makePerspectiveText(s[1], s[2], s[3], s[4], s[5])
            setObjectCamera(s[1], s[6])
             setActorFont(s[1], "Contb___.ttf")
            if s[6] == "game" then
                setActorScroll(0, 0, s[1])
            end

        end

           local shaders = {

        -- {"LensBlur", "atest(Copy 2)", {strength = 1, animate = 1, angleZ = -75},"camera"},
        {"greyscale", "GreyscaleEffect", {strength = 1}},
        {"bars", "bars", {effect=0, effect2=0, angle1=0, angle2=0}, "camera"},
        {"Sunrays", "Sunrays", {strength= 1.5}, "both"},
        {"mirror", "BarrelBlurEffect", {zoom=1, angle=0, x=0, y=0, dist=-0.07, Xdirection=0, Ydirection=0, repeatNormal=false}, "both"},
       -- {"jitter", "JitterGlitchDS", {gAmnt=0, scale=20, chaos=-0.85, speed=1,opacity = 1}, "camera"},
        {"ca", "ChromAbEffect", {strength=0.003}, "both"},
        {"blur", "zoomblur", {focusPower = 0, posX = -3,posY = 0}, "camera"},
        
        
        {"vignette", "vignette", {strength = 15, size = 0.15}},
        {"bloom", "BloomEffect", {contrast = 1 , brightness = -0.1,effect = 1, strength = 0}},
        {"vidrio", "BreakGlassMania", {u_pointCount=35, zoom=1, strength=0}, "camera"}
    }
 
    for _, sh in ipairs(shaders) do
        local name, effect, props, target = sh[1], sh[2], sh[3], sh[4] or "camera"
        initShader(name, effect)
        if target == "camera" or target == "both" then
            setCameraShader('game', name)
            if target == "both" then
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
end

function startSong()
    
end
local ovalSpeed = 3
local radiusX = 0.045
local radiusY = 0.045
local caRadiusX = 0.0075
local caRadiusY = 0.0075
time = 0
function update(elapsed)
    time = time + elapsed
    for _, s in pairs({"Sunrays"}) do
        setCustomShaderFloat(s, "iTime", time)
    end

        local t = time * ovalSpeed

    local ovalX = math.cos(t) * radiusX
    local ovalY = math.sin(t) * radiusY


    setShaderProperty("ca", "strength", math.cos(t) * caRadiusX)
    setShaderProperty("ca", "strengthY", math.sin(t) * caRadiusY)
    if caRadiusX == 0 and caRadiusY == 0 then
        setShaderProperty("ca", "strength", 0.005)
        setShaderProperty("ca", "strengthY", 0.003)
    end
end
function texto(tag, contenido, x, y, z)
    if contenido ~= nil then
        setActorText(tag, contenido)
    end

    z = z or 0
    posicionesTexto[tag] = {x = x, y = y, z = z}

    if x ~= nil then
        set(tag .. ".x", x)
    end

    if y ~= nil then
        set(tag .. ".y", y)
    end

    if z ~= nil then
        set(tag .. ".z", z)
    end
end
function obtenerPosTexto(tag)
    return posicionesTexto[tag]
end

function stepHit(step)
    textos(3136,true)--3136
    textos(3136+128,false)
    cinematics(0)
 
end
function moverTexto(tag, contenido, x0, y0, z0, x1, y1, z1, tiempo, ease, r1, g1, b1, r2, g2, b2)
    texto(tag, contenido, x0, y0, z0)

    if r1 ~= nil then
        tweenActorColor(tag, r1, g1, b1, r2, g2, b2, tiempo, ease)
    end

    tween(tag, {x = x1, y = y1, z = z1}, tiempo, ease)
end

function volverY(tag, tiempo, ease)
    local p = posicionesTexto[tag]
    if p then
        tween(tag, {y = p.y}, tiempo, ease)
    end
end
function cinematics(s)
    if curStep == s+1 then
       tweenShader('greyscale','strength',0,crochet*0.004,"cubeout") 
    elseif curStep == s+56-8 or curStep == s+120-8 or curStep == s+184-8  then
         tweenShader('greyscale','strength',1,crochet*0.004,"cubein") 
         tweenShader('blur','focusPower',3,crochet*0.004,"cubein") 
           local i = (curStep % 3)
            if i == 0 then
                setShaderProperty('blur','posX', -3)
                setShaderProperty('blur','posY', 0)

            elseif i == 1 then
                setShaderProperty('blur','posX', 0)
                setShaderProperty('blur','posY', -3)

            else
                setShaderProperty('blur','posX', 3)
                setShaderProperty('blur','posY', 0)
            end
    elseif curStep == s + 64 or curStep == s+128 or curStep == s+192  then
         tweenShader('greyscale','strength',0,crochet*0.002,"cubeout") 
          tweenShader('blur','focusPower',0,crochet*0.002,"cubeout") 
    elseif curStep == s + 240 then
        tweenShader('vidrio','strength',6,crochet*0.0035,"expoin")
    elseif curStep == s + 256 then
        flashCamera("hud","white",1)
         set("camHUD.alpha", 1)
        setShaderProperty('vidrio', 'strength', 0)
        setShaderProperty('bars', 'effect', 0.55)
         tweenShader('bars','effect',0.05,crochet*0.008,"cubeout")
     
    end
end
function crearCopias(tag)
    local copyA = tag .. "copyA"
    local copyB = tag .. "copyB"
    newTextCopy(copyA, tag)
    newTextCopy(copyB, tag)
    set(copyA .. ".x", get(tag .. ".x") - 20)
    set(copyB .. ".x", get(tag .. ".x") + 20)
    set(copyA .. ".y", get(tag .. ".y") - 40)
    set(copyB .. ".y", get(tag .. ".y") + 40)
    set(copyA .. ".alpha", 0.75)
    set(copyB .. ".alpha", 0.75)
    tween(copyA, {x = get(tag..".x")+50, alpha = 0}, crochet * 0.0035, "cubeOut")
    tween(copyB, {x = get(tag..".x")-50, alpha = 0}, crochet * 0.0035, "cubeOut")
end
function ocultarTexto(tag, tiempo, ease, a, z, x)
    tween(tag, {alpha = 0}, tiempo, ease)

    if a then
        if z ~= nil then
            tween(tag, {z = z}, tiempo, ease)
        end

        if x ~= nil then
            tween(tag, {x = x}, tiempo, ease)
        end
    end
end
function destruirCopias(...)
    for _, tag in ipairs({...}) do
        destroy(tag .. "copyA")
        destroy(tag .. "copyB")
    end
end
function prepararTextosLaterales(xBase, angleBase, textosCustom)
    local datos = {
        {"2", "TU", 200},
        {"3", "TA", 350},
        {"5", "NO", 500}
    }

    for i, d in ipairs(datos) do
        local tag = d[1]
        local textoStr = textosCustom and textosCustom[i] or d[2]
        local y = d[3]

        local x = xBase or -50
        local angle = angleBase or 25

        texto(tag, textoStr, x, y)
        set(tag .. ".angle", angle)
        set(tag .. ".alpha", 0)
    end
end

function textos(s,xd)
    if curStep == s then
        for _, s in pairs({"1","4"}) do
                setActorColor(s,255,255,255)
                set(s..".z",0)
                set(s..".x",0)
                set(s..".alpha",1)
                 set(s..".y",-200)
        end
        
    end
    if curStep == s + 8 then
         for _, s in pairs({"2","3","5"}) do
                setActorColor(s,255,255,255)
                set(s..".angle",0)
                set(s..".z",0)
                set(s..".x",0)
                set(s..".alpha",1)
                 set(s..".y",-200)
        end
      
        moverTexto("1", "HOJE", 300, 750, -500, 370, 620, 0, crochet * 0.001, "cubeOut", 0, 255, 0, 255, 255, 255)
    elseif curStep == s + 12 then
        moverTexto("2", "TU", 520, 750, -500, 590, 620, 0, crochet * 0.001, "cubeOut", 0, 255, 0, 255, 255, 255)
        volverY("1", crochet * 0.0015, "expoIn")
    elseif curStep == s + 16 then
        moverTexto("3", "SENTA", 650, 750, -500, 720, 620, 0, crochet * 0.0015, "cubeOut", 0, 255, 0, 255, 255, 255)
        volverY("2", crochet * 0.0015, "expoIn")
    elseif curStep == s + 22 then
        volverY("3", crochet * 0.0015, "expoIn")
    elseif curStep == s + 24 then
        moverTexto("4", "MULHER", 450, 750, -500, 500, 620, 0, crochet * 0.0015, "cubeOut")
    elseif curStep == s + 30 then
        volverY("4", crochet * 0.001, "expoIn")
    elseif curStep == s + 32 then
        ocultarTexto("4", crochet * 0.001, "cubeOut")
    elseif curStep == s + 40 then
        moverTexto("1", "QUE HOJE", 400, 750, -500, 450, 620, 0, crochet * 0.001, "cubeOut")
    elseif curStep == s + 44 then
        volverY("1", crochet * 0.0015, "expoIn")
    elseif curStep == s + 48 then
        if xd then 
             prepararTextosLaterales() 
             tween("2", {x = 50, alpha = 1}, crochet * 0.002, "cubeOut")
        else 
            prepararTextosLaterales(1200, 25, {"TU", "TA", "NO"})
            tween("2", {x = 1000, alpha = 1}, crochet * 0.002, "cubeOut")
         end

        crearCopias("2")
    elseif curStep == s + 50 then
        if xd then
             tween("3", {x = 50, alpha = 1}, crochet * 0.002, "cubeOut")
        else
            tween("3", {x = 1000, alpha = 1}, crochet * 0.002, "cubeOut")
        end
        crearCopias("3")
    elseif curStep == s + 54 then
        if xd then
             tween("5", {x = 50, alpha = 1}, crochet * 0.002, "cubeOut")
        else
            tween("5", {x = 1000, alpha = 1}, crochet * 0.002, "cubeOut")
        end
        crearCopias("5")
    elseif curStep == s+56 then
        set("1.alpha", 1)
        -- moverTexto("1", "BAILÃO", 0, 350, nil, 300, 350, nil, crochet * 0.004, "cubeOut")
    elseif curStep == s + 60 then
        ocultarTexto("1", crochet*0.002, "cubeIn", true, -350)
    elseif curStep == s + 72 then
        set("2.alpha", 1)
        set("2.angle", 0)

        moverTexto("2", "OUTRO", 350, 150, -500, 320, 100, -100, crochet * 0.001, "cubeOut")
    elseif curStep == s + 80 then
        set("3.alpha", 1)
        set("3.angle", 0)
        
        moverTexto("3", "MUNDO", 700, 150, -500, 680, 100, -100, crochet * 0.001, "cubeOut")
    elseif curStep == s + 84 then
        set("4.alpha", 1)
        set("4.angle", 0)
        moverTexto("4", "NA", 500, 850, -500, 500, 500, -500, crochet * 0.002, "cubeOut")
    elseif curStep == s + 88 then
        set("1.alpha", 1)
        set("1.angle", 0)
        ocultarTexto("2", crochet*0.002, "cubeIn")
        ocultarTexto("3", crochet*0.002, "cubeIn")
        ocultarTexto("4", crochet*0.001, "cubeIn")
        moverTexto("1", "RAJADA", 350, 850,-400, 350, 500, -400, crochet * 0.002, "cubeOut")
    elseif curStep == s + 96 then
        ocultarTexto("1", crochet*0.002, "cubein", true, 0,500)
    end
        if xd then
           
        if curStep == s + 104 then
            set("5.alpha", 1)
            
            tween("5", {angle = 0}, crochet * 0.002, "cubeOut")
            moverTexto("5", "DEIXA", 400, 750,-300, 400, 300, -300, crochet * 0.002, "cubeOut")
        elseif curStep == s+106 then
            set("2.alpha", 1)
            set("2.angle", -25)
            tween("2", {angle = 0}, crochet * 0.002, "cubeOut")
            moverTexto("2", "O", 800, 750,-300, 800, 300, -300, crochet * 0.002, "cubeOut")
        elseif curStep == s+108 then
            set("1.alpha", 1)
            moverTexto("1", "RABÃO", 300, 750,-500, 300, 500, -500, crochet * 0.002, "cubeOut")
        elseif curStep == s + 110 then
        ocultarTexto("5", crochet*0.0015, "cubein")
            ocultarTexto("2", crochet*0.0015, "cubein")
        elseif curStep == s + 112 then
            ocultarTexto("1", crochet*0.002, "cubeOut")
        elseif curStep == s + 116 then
            prepararTextosLaterales(1000, 25, {"TODÃO", "NO", "CHÃO"})
        tween("2", {x = 850, alpha = 1}, crochet * 0.002, "cubeOut")
            crearCopias("2")
            for _, s in pairs({"2","3","5"}) do
                setActorColor(s,255,0,0)
                set(s..".z",-300)
            end
        elseif curStep == s + 122 then
            tween("3", {x = 950, alpha = 1}, crochet * 0.001, "cubeOut")
            crearCopias("3")
        elseif curStep == s + 126 then
        ocultarTexto("3", crochet*0.002, "cubein")
            ocultarTexto("2", crochet*0.002, "cubein")
        elseif curStep == s + 128 then
            tween("5", {x = 850, alpha = 1}, crochet * 0.001, "cubeOut")
            crearCopias("5")
        elseif curStep == s + 132 then
            ocultarTexto("5", crochet*0.002, "cubein")
        elseif curStep == s+ 140 then
            destruirCopias("2", "3", "5")
        end
    end

    if curStep == s + 56 then
        if xd then
            moverTexto("1", "BAILÃO", 0, 350, nil, 300, 350, nil, crochet * 0.004, "cubeOut")
        else
            moverTexto("1", "BAILÃO", 1100, 350, nil, 700, 300, nil, crochet * 0.004, "cubeOut")
        end
         if xd then
            ocultarTexto("2", crochet * 0.002, "cubeIn",true,-350,-50)
         else
           ocultarTexto("2", crochet * 0.002, "cubeIn",true,-350,1200)
         end
      
    elseif curStep == s + 58 then
        if xd then
            ocultarTexto("3", crochet * 0.002, "cubeIn",true,-350,-50)
        else
        ocultarTexto("3", crochet * 0.002, "cubeIn",true,-350,1200)
        end
     elseif curStep == s + 60 then
        if xd then
            ocultarTexto("5", crochet * 0.002, "cubeIn",true,-350,-50)
        else
            ocultarTexto("5", crochet * 0.002, "cubeIn",true,-350,1200)
        end
       
    elseif curStep == s + 64 then
        destruirCopias("2", "3", "5")
        --bailão
    end
end