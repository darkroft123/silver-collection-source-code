local deLado = false
time = 0

--el ranktext no se oculta xd
--[[function healthbar(v)
    set('healthBar.visible', v)
    set('healthBarBG.visible', v)
    set('iconP1.visible', v)
    set('iconP2.visible', v)
    set('scoreTxt.visible', v)
    set('timebar.visible', v)
    set('ratingText.visible', v)
end]]

function createPost()
    initShader('grey', 'GreyscaleEffect')
    setCameraShader('game', 'grey')
    setCameraShader('hud', 'grey')
    setShaderProperty('grey', 'strength', 1)

    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    setShaderProperty('bars', 'effect', 0.6)
    setShaderProperty('bars', 'barsStyle', 0.5)

    initShader('water', 'WaterEffect')
    setCameraShader('game', 'water')
    setShaderProperty('water', 'strength', 3.0) --mareo time

    initShader('mirror', 'mirror')
    setCameraShader('game', 'mirror')
    setShaderProperty('mirror', 'zoom', 0.6)
    setShaderProperty('mirror', 'x', 0)

    initShader('hudMirror', 'mirror')
    setCameraShader('game', 'hudMirror')
    setCameraShader('hud', 'hudMirror')
    setShaderProperty('hudMirror', 'zoom', 1)
    setShaderProperty('hudMirror', 'angle', 0)

    initShader('bloom', 'BloomEffect')
    setCameraShader('game', 'bloom')
    setCameraShader('hud', 'bloom') --quita esto si jode gameplay
    setShaderProperty('bloom', 'contrast', 0)
    setShaderProperty('bloom', 'brightness', -0.3)

    initShader('blur', 'blur')
    setCameraShader('game', 'blur')
    setCameraShader('hud', 'blur')
    setShaderProperty('blur', 'strengthX', 0)
    
    initShader('rain', 'RainEffect')
    setCameraShader('game', 'rain')
end

function update(elapsed)
    time = time + elapsed
    setShaderProperty('water', 'iTime', time)
    setShaderProperty('rain', 'iTime', time)
end

function stepHit(s)
    local t = crochet * 0.001
    
    if s == 48 then
        tweenShaderProperty('bloom', 'contrast', 1, t*8, 'cubeIn')
    elseif s == 328 or curStep == 584 then
        tweenShaderProperty('mirror', 'zoom', 1, t*2, 'cubeInOut')
        tweenShaderProperty('hudMirror', 'angle', 360, t*2, 'cubeIn')
        tweenShaderProperty('hudMirror', 'zoom', 1.2, t*2, 'expoIn')
        tweenShaderProperty('bloom', 'brightness', 1, t*2)
    end

    if s >= 336 and s <= 848 then
        if s % 16 == 8 then
            if deLado then
                setShaderProperty('hudMirror', 'angle', 15)
                deLado = false
            else
                setShaderProperty('hudMirror', 'angle', -15)
                deLado = true
            end
            setShaderProperty('blur', 'strengthX', 8)
            tweenShaderProperty('blur', 'strengthX', 0, t*2, 'cubeInOut')
            tweenShaderProperty('hudMirror', 'angle', 0, t*2, 'cubeOut')
        end
        if s == 336 then
            tweenShaderProperty('bloom', 'brightness', 0, t*2, 'cubeInOut')
            setShaderProperty('grey', 'strength', 0)
            tweenShaderProperty('hudMirror', 'zoom', 1, t*2, 'sineOut')
            setShaderProperty('hudMirror', 'angle', 0)
            setShaderProperty('bars', 'effect', 0)
        elseif s == 360 then
            tweenShaderProperty('mirror', 'zoom', 0.8, t*4, 'cubeIn')
        elseif s == 384 then
            tweenShaderProperty('mirror', 'zoom', 0.9, t*2)
        elseif s == 420 then
            tweenShaderProperty('mirror', 'zoom', 0.8, t*5, 'smootherStepOut')
        elseif s == 448 then
            tweenShaderProperty('bloom', 'contrast', 3, t*4)
        elseif s == 464 then
            tweenShaderProperty('mirror', 'zoom', 0.6, t*2, 'cubeOut')
            tweenShaderProperty('bloom', 'contrast', 1, t*2, 'cubeOut')
            setStageColorSwap('saturation', 0.3)
            tweenShaderProperty('bars', 'effect', 0.3, t*2, 'cubeIn')
        elseif s == 592 then --repito cosos del 336 pero pa meter mas cosas verga
            tweenShaderProperty('bloom', 'brightness', 0, t*2, 'cubeInOut')
            tweenShaderProperty('hudMirror', 'zoom', 1, t*2, 'sineOut')
            setShaderProperty('hudMirror', 'angle', 0)
            tweenShaderProperty('bars', 'effect', 0.1, t*2, 'sineOut')
            tweenShaderProperty('bars', 'barsStyle', 0, t*4, 'cubeInOut')
            tweenShaderProperty('mirror', 'zoom', 0.7, t*2)
            setStageColorSwap('hue', 0.2)
        elseif s == 624 or s == 688 then
            tweenStageColorSwap('hue', 0.7, t, 'cubeOut')
        elseif s == 656 then
            tweenStageColorSwap('hue', 0.2, t, 'cubeOut')
        elseif s == 712 then
            tweenShaderProperty('bloom', 'brightness', 1, t*2)
            tweenShaderProperty('bars', 'effect', 0, t*2, 'cubeOut')
        elseif curStep == 720 then
            tweenShaderProperty('bloom', 'brightness', 0, t*2)
            setStageColorSwap('hue', 0.4)
            setStageColorSwap('saturation', 0.6)
            --healthbar(false) --no va con rank
        elseif s == 724 or s == 772 or s == 788 then
            tweenShaderProperty('mirror', 'x', 0.5, 2*t, 'expoOut')
        elseif s == 732 or s == 764 or s == 796 then
            tweenShaderProperty('mirror', 'x', 1, 2*t, 'expoOut')
        elseif s == 740 or s == 756 or s == 804 or s == 836 then
            tweenShaderProperty('mirror', 'x', 1.5, 2*t, 'expoOut')
        elseif s == 748 or s == 812 or s == 828 then
            tweenShaderProperty('mirror', 'x', 2, 2*t, 'expoOut')
        elseif s == 780 or s == 820 then
            tweenShaderProperty('mirror', 'x', 0, 2*t, 'expoOut')
        elseif s == 840 then
            tweenShaderProperty('mirror', 'angle', 360, 2*t, 'backIn')
            tweenShaderProperty('bloom', 'brightness', 1, 2*t)
        elseif s == 844 then
            tweenShaderProperty('mirror', 'x', 0, t, 'cubeInOut')
        elseif s == 848 then
            tweenShaderProperty('hudMirror', 'zoom', 1.5, 2*t, 'backOut')
            tweenShaderProperty('bloom', 'brightness', -0.1, 2*t)
            setShaderProperty('grey', 'strength', 1)
            tweenShaderProperty('bars', 'effect', 0.3, 2*t)
            tweenShaderProperty('bars', 'barsStyle', 1, 4*t, 'cubeIn')
        end
    end
    if s == 960 then
        tweenShaderProperty('bloom', 'contrast', 3, 4*t, 'cubeIn')
    elseif s == 976 then
        tweenShaderProperty('bloom', 'contrast', 1, 2*t, 'cubeOut')
    elseif s == 1096 then
        tweenShaderProperty('hudMirror', 'zoom', 1.2, 2*t, 'cubeIn')
        tweenShaderProperty('bloom', 'contrast', 3, 4*t, 'cubeIn')
    elseif s == 1104 or s == 1296 then
        tweenShaderProperty('bloom', 'contrast', 0, 8*t, 'backIn')
        tweenShaderProperty('hudMirror', 'zoom', 5, 8*t, 'backIn')
    elseif s == 1224 then
        tweenShaderProperty('bloom', 'contrast', 1, 3*t)
        tweenShaderProperty('hudMirror', 'zoom', 1.25, 3*t)
    end
end