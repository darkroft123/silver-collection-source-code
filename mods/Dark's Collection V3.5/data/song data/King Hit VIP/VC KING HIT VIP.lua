--el anterior era una mierda asi que lo rehice xd
-- dark mete un modchart editor o algo pa shaders que casi me muero haciendo esto

function createPost()
    initShader('mirror', 'MirrorRepeatWarpEffect')
    setCameraShader('game', 'mirror')
    setShaderProperty('mirror', 'zoom', 0.4)
    setShaderProperty('mirror', 'angle', 0)
    setShaderProperty('mirror', 'x', 0)
    setShaderProperty('mirror', 'warp', -0.2)

    initShader('bloom', 'BloomEffect')
    setCameraShader('game', 'bloom')
    setShaderProperty('bloom', 'contrast', 1)
    setShaderProperty('bloom', 'brightness', 0)

    initShader('bloomHUD', 'BloomEffect')
    setCameraShader('hud', 'bloomHUD')
    setShaderProperty('bloomHUD', 'contrast', 1)

    initShader('Sparks', 'SparkEffect')
    setCameraShader('game', 'Sparks')
    setShaderProperty('Sparks', 'red', 1)
    setShaderProperty('Sparks', 'green', 0.5)
    setShaderProperty('Sparks', 'blue', 1)
    setShaderProperty('Sparks', 'size', 140)
    setShaderProperty('Sparks', 'scale', 1.2)
    setShaderProperty('Sparks', 'warp', -400)

    initShader('grey', 'GreyscaleEffect')
    setCameraShader('game', 'grey')
    setCameraShader('hud', 'grey')
    setShaderProperty('grey', 'strength', 0)

    initShader('color', 'ColorOverrideEffect')
    setCameraShader('game', 'color')
    setShaderProperty('color', 'red', 1)
    setShaderProperty('color', 'green', 1)
    setShaderProperty('color', 'blue', 1)

    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    setShaderProperty('bars', 'effect', 0.6)
    setShaderProperty('bars', 'effect2', 0)
    setShaderProperty('bars', 'barsStyle', 0)

    --[[
    initShader('vcColor', 'vcColorSwap')
    setCameraShader('game', 'vcColor')
    setShaderProperty('vcColor', 'hue', 0)
    setShaderProperty('vcColor', 'sat', 0)
    setShaderProperty('vcColor', 'brt', 0)
    --]]
    --bruh si esta el stageColorSwap para que quiero eso XDXD

    initShader('bump', 'mirror')
    setCameraShader('game', 'bump')
    setShaderProperty('bump', 'zoom', 1)

    initShader('punch', 'mirror')
    setCameraShader('game', 'punch')
    setCameraShader('hud', 'punch')
    setShaderProperty('punch', 'zoom', 1)
    setShaderProperty('punch', 'angle', 0)
end

function lascosasdelhud(s)
    set("healthBar.alpha",s)
    set("healthBarBG.alpha",s)
    set("iconP1.alpha",s)
    set("iconP2.alpha",s)
    set("scoreTxt.alpha",s)
    set("timeBar.alpha",s)
    set("ratingText.alpha",s)
end

local time = 0

function update(elapsed)
    time = time + elapsed
    setShaderProperty('Sparks', 'iTime', time)
end

function fullFlash()
    setShaderProperty('bloom', 'brightness', 1.1)
    tweenShaderProperty('bloom', 'brightness', 0, crochet*0.001*2, 'cubeInOut')
end

function flash(cam, value)
    if cam == 'game' or cam == 'both' then
        setShaderProperty('bloom', 'contrast', value)
        tweenShaderProperty('bloom', 'contrast', 1, crochet*0.001*2, 'cubeInOut')
    elseif cam == 'hud' or cam == 'both' then
        setShaderProperty('bloomHUD', 'contrast', value)
        tweenShaderProperty('bloomHUD', 'contrast', 1, crochet*0.001*2, 'cubeInOut')
    end
end

function strength(name, value, time, ease)
    if time == nil and ease == nil then
        setShaderProperty(name, 'strength', value)
    else
        tweenShaderProperty(name, 'strength', value, time, ease)
    end
end

function punch(angle) --muy tarde pero da igual xd
    setShaderProperty('punch', 'angle', angle)
    tweenShaderProperty('punch', 'angle', 0, crochet*0.001, 'cubeOut')
end

function playerTwoSing()
    local health = get('health')
    if health >= 0.2 then
        set('health', health - 0.008)
    end
end

function stepHit()
    local s = crochet*0.001
    if curStep == 96 then
        tweenShaderProperty('bars', 'effect', 0, 9*s, 'cubeInOut')
        tweenShaderProperty('mirror', 'zoom', 1, 9*s, 'cubeInOut')
    elseif curStep == 128 then
        flash('game', 2)
    elseif curStep == 192 then
        flash('both', 2)
        strength('grey', 1)
    elseif curStep == 224 then
        tweenShaderProperty('mirror', 'zoom', 1.5, 2*s 'backOut')
        flash('both', 2)
    elseif curStep == 232 then
        tweenShaderProperty('mirror', 'zoom', 2, 2*s, 'backOut')
        flash('both', 2)
    elseif curStep == 240 then
        tweenShaderProperty('mirror', 'angle', 10, 2*s, 'cubeOut')
        tweenShaderProperty('mirror', 'x', 2, 4*s, 'cubeInOut')
        tweenShaderProperty('bloom', 'contrast', 0, 4*s, 'cubeIn')
    elseif curStep == 256 then
        setShaderProperty('mirror', 'zoom', 1)
        setShaderProperty('mirror', 'angle', 0)
        strength('grey', 0)
        flash('game', 2)
    elseif curStep == 304 then
        tweenShaderProperty('mirror', 'zoom', 1.25, 2*s, 'cubeInOut')
    elseif curStep == 312 then
        tweenShaderProperty('mirror', 'x', 0, 2*s, 'cubeIn')
        tweenShaderProperty('mirror', 'zoom', 1, 2*s, 'cubeIn')
    elseif curStep == 320 then
        flash('both', 2.5)
    elseif curStep == 384 then
        flash('both', 2)
        tweenShaderProperty('mirror', 'angle', -10, 2*s, 'backOut')
    elseif curStep == 408 then
        tweenShaderProperty('mirror', 'angle', 10, 3*s, 'cubeInOut')
    elseif curStep == 442 then
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'sineInOut')
    elseif curStep == 448 then
        tweenShaderProperty('mirror', 'zoom', 1, 2*s, 'cubeInOut')
    elseif curStep == 464 then
        tweenShaderProperty('mirror', 'angle', -10, 2*s)
        tweenShaderProperty('mirror', 'x', -0.1, 2*s, 'cubeInOut')
    elseif curStep == 480 then
        tweenShaderProperty('mirror', 'angle', 10, 2*s)
        tweenShaderProperty('mirror', 'x', 0.1, 2*s, 'cubeInOut')
    elseif curStep == 496 then
        tweenShaderProperty('mirror', 'angle', 0, 2*s)
        tweenShaderProperty('mirror', 'x', 0, 2*s, 'cubeInOut')
    elseif curStep == 512 or curStep == 576 then
        flash('game', 2)
    elseif curStep == 592 then
        tweenShaderProperty('mirror', 'x', -2, 4*s, 'cubeIn')
        tweenShaderProperty('bars', 'effect', 0.6, 4*s, 'cubeIn')
    elseif curStep == 608 then
        tweenShaderProperty('bars', 'effect', 0, 2*s, 'expoOut')
    elseif curStep == 640 then
        tweenShaderProperty('bloom', 'contrast', 0.8, s)
    elseif curStep == 697 then
        tweenShaderProperty('mirror', 'zoom', 2, 0.5*s, 'cubeOut')
    elseif curStep == 700 then
        tweenShaderProperty('mirror', 'zoom', 0.8, 2*s, 'cubeInOut')
    elseif curStep == 752 then
        tweenShaderProperty('mirror', 'zoom', 1, s, 'cubeOut')
    elseif curStep == 756 then
        tweenShaderProperty('mirror', 'zoom', 1.25, s, 'cubeOut')
    elseif curStep == 760 then
        tweenShaderProperty('mirror', 'zoom', 1.5, 0.5*s, 'cubeOut')
    elseif curStep == 762 then
        tweenShaderProperty('mirror', 'zoom', 1.5, 2*s, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.4, 2*s)
    elseif curStep == 768 or curStep == 832 or curStep == 896 then
        tweenShaderProperty('mirror', 'zoom', 0.7, s, 'cubeOut')
        setStageColorSwap('hue', 0.1)
        flash('both', 2)
        tweenShaderProperty('bars', 'effect', 0, s, 'expoOut')
        setShaderProperty('sparks', 'red', 0.4)
    elseif curStep == 816 or curStep == 880 then
        tweenShaderProperty('mirror', 'zoom', 2.5, 2*s, 'cubeInOut')
    elseif curStep == 1008 then
        tweenShaderProperty('mirror', 'angle', 360, 4*s, 'circIn')
        tweenShaderProperty('mirror', 'zoom', 3, 2*s, 'cubeInOut')
    elseif curStep == 1024 then
        setShaderProperty('mirror', 'angle', 0)
        setShaderProperty('mirror', 'zoom', 1)
        fullFlash()
        tweenShaderProperty('bars', 'effect', 0.2, 2*s, 'cubeOut')
        setStageColorSwap('hue', 0)
    elseif curStep == 1040 or curStep == 1072 or curStep == 2320 or curStep == 2352 then
        tweenShaderProperty('mirror', 'angle', -15, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1.25, s, 'cubeOut')
    elseif curStep == 1046 or curStep == 1078 or curStep == 2326 or curStep == 2358 then
        tweenShaderProperty('mirror', 'angle', 15, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1.5, s, 'cubeOut')
    elseif curStep == 1052 or curStep == 1084 or curStep == 2330 or curStep == 2362 then
        tweenShaderProperty('mirror', 'angle', -15, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1.75, s, 'cubeOut')
    elseif curStep == 2336 then
        tweenShaderProperty('mirror', 'angle', 0, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1, s, 'cubeOut')
    elseif curStep == 1056 then
        flash('game', 2)
        tweenShaderProperty('mirror', 'angle', 0, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1, s, 'expoOut')
    elseif curStep == 1088 or curStep == 1120 or curStep == 2368 or curStep == 2400 then
        tweenShaderProperty('mirror', 'zoom', 0.7, s, 'expoOut')
        tweenShaderProperty('mirror', 'x', -0.2, s, 'cubeOut')
    elseif curStep == 1096 or curStep == 1124 or curStep == 2376 or curStep == 2404 then
        tweenShaderProperty('mirror', 'x', 0.2, s, 'cubeOut')
        tweenShaderProperty('mirror', 'angle', 15, s, 'cubeOut')
    elseif curStep == 1104 or curStep == 1128 or curStep == 2384 or curStep == 2408 then
        tweenShaderProperty('mirror', 'x', 0, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1.1, s, 'cubeOut')
    elseif curStep == 1136 then
        tweenShaderProperty('mirror', 'angle', 0, s, 'cubeOut')
    elseif curStep == 1140 then
        tweenShaderProperty('mirror', 'y', 2, 2*s, 'cubeIn')
        tweenShaderProperty('mirror', 'angle', 15, 2*s, 'cubeIn')
        tweenShaderProperty('bars', 'effect', 0, 4*s, 'backInOut')
    elseif curStep == 1150 then
        tweenShaderProperty('mirror', 'zoom', 0.9, 2*s, 'cubeOut')
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'expoOut')
        flash('game', 2)
    elseif curStep == 1184 then
        flash('game', 2)
    elseif curStep == 1216 then
        tweenShaderProperty('mirror', 'angle', -10, 2*s, 'sineOut')
        tweenShaderProperty('mirror', 'x', 0.2, 2*s, 'expoOut')
    elseif curStep == 1248 then
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'backOut')
        tweenShaderProperty('mirror', 'x', 0, 2*s, 'expoOut')
    elseif curStep == 1264 then
        tweenShaderProperty('mirror', 'zoom', 3, 2*s, 'expoOut')
    elseif curStep == 1268 or curStep == 1276 then
        setShaderProperty('bloom', 'contrast', 0)
        tweenShaderProperty('bloom', 'contrast', 1, s, 'linear')
    elseif curStep == 1280 then
        setShaderProperty('mirror', 'zoom', 1)
        setStageColorSwap('hue', 0.25)
        flash('both', 2)
        tweenShaderProperty('mirror', 'angle', -15, 2*s, 'cubeInOut')
    elseif curStep == 1312 then
        tweenShaderProperty('mirror', 'angle', 15, 2*s, 'cubeInOut')
    elseif curStep == 1400 then
        tweenShaderProperty('mirror', 'zoom', 2, 2*s, 'cubeInOut')
        tweenShaderProperty('mirror', 'angle', 360, 2*s, 'cubeIn')
    elseif curStep == 1408 then
        tweenShaderProperty('mirror', 'zoom', 1, s, 'cubeOut')
        flash('game', 2)
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'cubeInOut')
    elseif curStep == 1464 then
        tweenShaderProperty('mirror', 'x', -2, 3*s, 'expoInOut')
        tweenShaderProperty('mirror', 'zoom', 1.5, 2*s, 'cubeInOut')
        setStageColorSwap('hue', 0)
    elseif curStep == 1472 then
        tweenShaderProperty('mirror', 'angle', 0, 12*s, 'cubeInOut')
        tweenShaderProperty('mirror', 'zoom', 1, 8*s, 'cubeInOut')
    elseif curStep == 1536 then
        flash('game', 2)
        tweenShaderProperty('bloom', 'brightness', -0.5, s, 'cubeIn')
        doStrength('grey', 0.6)
        --aqui nada porque pereza wawawawawawawawawawawwwwawawawawawawaw
    elseif curStep == 1784 then
        tweenShaderProperty('bars', 'effect', 0.6, 2*s, 'cubeInOut')
        doStrength('grey', 0, 2*s, 'cubeIn')
    elseif curStep == 1792 then
        tweenShaderProperty('bars', 'effect', 0, 2*s, 'cubeInOut')
        setStageColorSwap('hue', 0.15)
    elseif curStep == 1856 or curStep == 1920 or curStep == 1984 then
        flash('both', 2)
    elseif curStep == 2032 then
        tweenShaderProperty('mirror', 'zoom', 1.5, s, 'bounceInOut')
        tweenShaderProperty('bloom', 'contrast', 0, 2*s, 'linear')
    elseif curStep == 2040 then
        tweenShaderProperty('mirror', 'zoom', 2, s, 'bounceInOut')
    elseif curStep == 2048 then
        setShaderProperty('bloom', 'brightness', 0)
        flash('both', 2)
        setShaderProperty('mirror', 'zoom', 0.8)
        setShaderProperty('color', 'red', 0.55)
        setShaderProperty('color', 'green', 0.2)
        setShaderProperty('color', 'blue', 0.4)
        set('gf.alpha', 0) --ya no hay distracciones xdxd
    elseif curStep == 2072 then
        tweenShaderProperty('mirror', 'x', 0, 2*s, 'cubeIn')
    elseif curStep == 2080 then
        tweenShaderProperty('mirror', 'zoom', 1.25, 2*s, 'backOut')
        flash('both', 2)
    elseif curStep == 2088 or curStep == 2136 then
        setShaderProperty('mirror', 'angle', -15)
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'cubeOut')
    elseif curStep == 2104 then
        tweenShaderProperty('mirror', 'y', 4, 2*s, 'circIn')
        tweenShaderProperty('mirror', 'angle', 10, 2*s, 'cubeInOut')
    elseif curStep == 2112 then
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'circOut')
        flash('both', 2)
        tweenShaderProperty('mirror', 'zoom', 1.1, 2*s, 'backOut')
    elseif curStep == 2128 or curStep == 2152 then
        setShaderProperty('mirror', 'angle', 15)
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'cubeOut')
    elseif curStep == 2130 then
        tweenShaderProperty('mirror', 'zoom', 2, 3*s, 'cubeIn')
    elseif curStep == 2142 then
        tweenShaderProperty('mirror', 'zoom', 1.2, 2*s, 'backOut')
    elseif curStep == 2144 or curStep == 2176 or curStep == 2240 then
        flash('both', 2)
    elseif curStep == 2160 then
        setShaderProperty('mirror', 'x', -0.1)
        tweenShaderProperty('mirror', 'x', 0, s, 'cubeOut')
    elseif curStep == 2168 then
        setShaderProperty('mirror', 'x', 0.1)
        tweenShaderProperty('mirror', 'x', 0, s, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1.2, s, 'linear')
        tweenShaderProperty('mirror', 'angle', 360, 2*s, 'cubeIn')
    elseif curStep == 2176 then
        flash('game', 2)
        tweenShaderProperty('mirror', 'zoom', 1, s, 'cubeOut')
    elseif curStep == 2272 then
        tweenShaderProperty('mirror', 'zoom', 1.25, 8*s, 'cubeIn')
        tweenShaderProperty('mirror', 'angle', 0, 8*s, 'circIn')
    elseif curStep == 2304 then
        tweenShaderProperty('mirror', 'zoom', 1, s, 'expoOut')
        setShaderProperty('mirror', 'angle', -15)
        tweenShaderProperty('mirror', 'angle', 0, s, 'cubeOut')
        --demas eventos arriba (loop por pereza aaaaaaaaaaaaaaaaaaaaaaaaaaaaa)
    elseif curStep == 2416 then
        tweenShaderProperty('mirror', 'zoom', 1.5, s, 'backOut')
    elseif curStep == 2424 then
        tweenShaderProperty('mirror', 'zoom', 1, s, 'sineOut')
        tweenShaderProperty('mirror', 'x', -2, 2*s, 'backIn')
    elseif curStep == 2432 then
        flash('both', 2)
        tweenShaderProperty('mirror', 'angle', 0, 3*s, 'backOut')
    elseif curStep == 2488 then
        tweenShaderProperty('mirror', 'zoom', 1.5, s, 'backOut')
    elseif curStep == 2492 then
        tweenShaderProperty('mirror', 'zoom', 0.7, 2*s, 'backInOut')
    elseif curStep == 2560 then
        setShaderProperty('bloom', 'brightness', 1.2)
        tweenShaderProperty('bloom', 'brightness', -0.2, 2*s, 'cubeOut')
        setShaderProperty('color', 'green', 0)
        --puñetazos porque si
    elseif curStep == 2572 or curStep == 2584 or curStep == 2598 or curStep == 2624 or curStep == 2640 or curStep == 2652 or curStep == 2720 
    or curStep == 2736 or curStep == 2748 or curStep == 2764 or curStep == 2780 or curStep == 2792 or curStep == 2804 then
        angle(-15)
    elseif curStep == 2576 or curStep == 2592 or curStep == 2604 or curStep == 2636 or curStep == 2648 or curStep == 2704 or curStep == 2726
    or curStep == 2742 or curStep == 2752 or curStep == 2776 or curStep == 2784 or curStep == 2800 or curStep == 2810 then
        angle(15)
        --si porque puñetazos
    elseif curStep == 2608 or curStep == 2672 then
        setShaderProperty('mirror', 'angle', 0) --para reutilizar este fragmento
        tweenShaderProperty('mirror', 'zoom', 1.5, s, 'backOut')
        tweenShaderProperty('mirror', 'angle', 360, 4*s, 'backIn')
    elseif curStep == 2620 then
        tweenShaderProperty('mirror', 'zoom', 0.7, s, 'cubeIn')
    elseif curStep == 2688 then
        setShaderProperty('color', 'blue', 0.2)
        setShaderProperty('color', 'green', 0.3)
        setShaderProperty('bloom', 'brightness', 1)
        tweenShaderProperty('bloom', 'brightness', -0.2, 2*s) --nada = linear
        tweenShaderProperty('mirror', 'y', 0, 8*s, 'cubeIn')
        tweenShaderProperty('mirror', 'zoom', 0.7, s, 'cubeIn')
    elseif curStep == 2720 then
        tweenShaderProperty('mirror', 'zoom', 2, 2*s, 'backOut')
    elseif curStep == 2744 then
        tweenShaderProperty('mirror', 'zoom', 0.7, 2*s, 'backIn')
        flash('game', 2)
    elseif curStep == 2784 then
        tweenShaderProperty('mirror', 'x', 0, 8*s, 'cubeIn')
        tweenShaderProperty('mirror', 'zoom', 1.25, 2*s, 'cubeInOut')
    elseif curStep == 2816 then
        flash('both', 3)
        setShaderProperty('color', 'red', 0.55)
        setShaderProperty('color', 'green', 0.2)
        setShaderProperty('color', 'blue', 0.4)
        tweenShaderProperty('mirror', 'zoom', 0.8, s)
    elseif curStep == 2872 then
        tweenShaderProperty('mirror', 'angle', 0, 2*s, 'backIn')
        tweenShaderProperty('mirror', 'zoom', 1.25, s)
    elseif curStep == 2880 then
        flash('both', 2)
        tweenShaderProperty('mirror', 'zoom', 0.8, s, 'expoOut')
    elseif curStep == 3000 then
        tweenShaderProperty('mirror', 'zoom', 1.5, 2*s, 'circOut')
    elseif curStep == 3008 then
        tweenShaderProperty('mirror', 'zoom', 0.8, 2*s, 'backOut')
    elseif curStep == 3056 then
        tweenShaderProperty('mirror', 'angle', -360, 6*s, 'backInOut')
        tweenShaderProperty('mirror', 'zoom', 1.5, 2*s, 'cubeIn')
    elseif curStep == 3068 then
        tweenShaderProperty('mirror', 'zoom', 1.25, 2*s)
    elseif curStep == 3072 then
        tweenShaderProperty('bloom', 'brightness', -0.5, 4*s, 'cubeInOut')
        flash('both', 2)
        tweenShaderProperty('bars', 'effect', 0.15, 2*s, 'cubeIn')
        tweenShaderProperty('bars', 'effect2', 0.15, 2*s, 'cubeIn')
    elseif curStep == 3136 or curStep == 3200 or curStep == 3264 or curStep == 3280 or curStep == 3296 or curStep == 3312 then
        flash('both', 2)
    elseif curStep >= 3328 and curStep <= 3840 then
        if curStep == 3328 then
            setShaderProperty('bloom', 'brightness', 1)
            tweenShaderProperty('bloom', 'brightness', 0, 2*s)
            tweenShaderProperty('bars', 'effect', 0, s, 'cubeIn')
            tweenShaderProperty('bars', 'effect2', 0, s, 'cubeIn')
            setShaderProperty('mirror', 'zoom', 1.5)
            lascosasdelhud(0.2)
        elseif curStep == 3854 then
            setShaderProperty('bloom', 'brightness', -0.2)
        elseif curStep == 3840 then
            tweenShaderProperty('mirror', 'angle', -180, 4*s, 'backOut')
            tweenShaderProperty('bloom', 'brightness', -1, 4*s, 'cubeInOut')
        elseif curStep % 8 == 0 then
            setShaderProperty('mirror', 'x', 0)
            tweenShaderProperty('mirror', 'x', 2, 2*s, 'cubeOut')
            -- por favor que esto funcione y no haga reverendas mierdas
            local randomColor = math.random(4, 9) / 10
            print(randomColor)
            setShaderProperty('color', 'red', randomColor)
            setShaderProperty('color', 'blue', randomColor)
            setShaderProperty('color', 'green', randomColor)
            flash('both', 2)
        end
    end
end

function beatHit()
    if curBeat >= 64 and curBeat < 188 and curBeat % 4 == 0 then
        setShaderProperty('bump', 'zoom', 0.85)
        tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
    elseif curBeat >= 192 and curBeat < 1024 and curBeat % 2 == 0 then
        setShaderProperty('bump', 'zoom', 0.85)
        tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
    elseif curBeat >= 1024 and curBeat < 448 and curBeat % 4 == 0 then
        setShaderProperty('bump', 'zoom', 0.85)
        tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
    elseif curBeat >= 512 and curBeat < 768 and curBeat % 4 == 0 then
        setShaderProperty('bump', 'zoom', 0.85)
        tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
    elseif curbeat >= 832 and curBeat < 896 and curBeat % 1 == 0 then
        setShaderProperty('bump', 'zoom', 0.85)
        tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
    end
end
