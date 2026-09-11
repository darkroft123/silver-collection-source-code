function createPost()
    initShader('rtx', 'BloomEffect')
    setCameraShader('game', 'rtx')
    setShaderProperty('rtx', 'contrast', 2)
    setShaderProperty('rtx', 'brightness', -0.3)
    setShaderProperty('rtx', 'strength', 1)
    setShaderProperty('rtx', 'effect', 2)

    initShader('mirror', 'MirrorRepeatWarpEffect')
    setCameraShader('game', 'mirror')
    setShaderProperty('mirror', 'zoom', 1)
    setShaderProperty('mirror', 'x', 0)
    setShaderProperty('mirror', 'y', 0)
    setShaderProperty('mirror', 'angle', 0)
    setShaderProperty('mirror', 'warp', -0.15)

    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    setShaderProperty('bars', 'effect', 0.6)

    initShader('bloom', 'BloomEffect')
    setCameraShader('game', 'bloom')
    setCameraShader('hud', 'bloom')
    setShaderProperty('bloom', 'contrast', 0)
    setShaderProperty('bloom', 'brightness', 0)

    initShader('bump', 'MirrorRepeat')
    setCameraShader('game', 'bump')
    setShaderProperty('bump', 'zoom', 1)

    initShader('grey', 'GreyscaleEffect')
    setCameraShader('game', 'grey')
    setCameraShader('hud', 'grey')
    setShaderProperty('grey', 'strength', 1)

    initShader('barrel', 'barrelBlur')
    setCameraShader('game', 'barrel')
    setCameraShader('hud', 'barrel')
    setShaderProperty('barrel', 'zoom', 1) --puto zoom
    setShaderProperty('barrel', 'barrel', 0)

    makeText('n', 'El horrible caso de Darkroft', 1400, 300, 128, 'friday night.ttf')
    setObjectCamera('n', 'other')

    makeSprite('mario', 'MarioPollon', 420, 200, 6)
    setObjectCamera('mario', 'other')
    set('mario.alpha', 0)
    setActorLayer('mario', getActorLayer('iconP2') - 1)
end

local actrizNopor = false

local fullFlashSteps = {264, 392, 768, 1036, 1280, 1664, 1952, 2472, 2600, 2728, 2976, 3232}

function update()
    if not actrizNopor then
        tweenShaderProperty('bump', 'zoom', 1, crochet*0.001*2, 'cubeOut')
    end
end

function flash(v)
    setShaderProperty('bloom', 'contrast', v)
    tweenShaderProperty('bloom', 'contrast', 1, crochet*0.001*2, 'cubeInOut')
end

function grey(p, n, e)
    if n == nil and e == nil then
        setShaderProperty('grey', 'strength', p)
    else
        tweenShaderProperty('grey', 'strength', p, n, e)
    end
end

function playerTwoSing(a, b, c)
    if getHealth() >= 0.2 then
        setHealth(getHealth() - 0.015)
    end
end

function playerTwoSingHeld(a, b, c)
    if getHealth() >= 0.2 then
        setHealth(getHealth() - 0.015)
    end
end

function beatHit(b)
    if actrizNopor then
        if b % 4 == 2 then
            tweenShaderProperty('bump', 'zoom', 0.8, crochet*0.001*2, 'cubeOut')
            setShaderProperty('barrel', 'barrel', 1)
            tweenShaderProperty('barrel', 'barrel', 0, crochet*0.001)
        elseif b % 4 == 0 then
            tweenShaderProperty('bump', 'zoom', 1, crochet*0.001*2, 'cubeIn')
        end
    end
    if b >= 32 and b < 872 then
        if b % 16 == 0 then
            flash(2)
        end
        if b >= 680 and b < 808 then
            if b % 8 == 0 then
                tweenShaderProperty('mirror', 'angle', -360, crochet*0.001*4, 'backIn')
            elseif b % 8 == 4 then
                tweenShaderProperty('mirror', 'angle', 360, crochet*0.001*4, 'backIn')
            end
        end
    end
end

function stepHit(s)
    local t = crochet*0.001
    for i = 1, #fullFlashSteps do
        if s == fullFlashSteps[i] then
            setShaderProperty('bloom', 'brightness', 1)
            tweenShaderProperty('bloom', 'brightness', 0, 2*t, 'cubeInOut')
        end
    end
    if s == 88 then
        tweenShaderProperty('bloom', 'contrast', 1, 6*t, 'smootherStepIn')
        tweenShaderProperty('bars', 'effect', 0, 6*t, 'cubeInOut')
    elseif s == 116 then
        actrizNopor = true
    elseif s == 128 then
        setShaderProperty('grey', 'strength', 0)
    elseif s == 246 then
        tweenShaderProperty('mirror', 'angle', 360, 4*t, 'backIn')
        tweenShaderProperty('mirror', 'zoom', 1.5, 2*t, 'cubeInOut')
    elseif s == 252 then
        tweenShaderProperty('mirror', 'zoom', 1, t, 'expoIn')
    elseif s == 304 then
        tweenShaderProperty('mirror', 'zoom', 2, t, 'cubeOut')
    elseif s == 312 then
        tweenShaderProperty('mirror', 'zoom', 1, 4*t, 'cubeIn')
    elseif s == 320 or s == 384 then
        grey(1, t, 'cubeOut')
    elseif s == 324 or s == 392 then
        grey(0)
    elseif s == 368 then
        setShaderProperty('mirror', 'angle', 30)
        tweenShaderProperty('mirror', 'angle', 0, 2*t, 'backOut')
        setShaderProperty('mirror', 'x', 0.3)
        tweenShaderProperty('mirror', 'x', 0, t, 'cubeOut')
    elseif s == 376 then
        setShaderProperty('mirror', 'angle', -30)
        tweenShaderProperty('mirror', 'angle', 0, 2*t, 'backOut')
        setShaderProperty('mirror', 'x', -0.3)
        tweenShaderProperty('mirror', 'x', 0, t, 'cubeOut')
    elseif s == 496 then
        tweenShaderProperty('mirror', 'zoom', 3, 2*t, 'backOut')
    elseif s == 504 then
        tweenShaderProperty('mirror', 'zoom', 1, 2*t, 'backIn')
    elseif s == 640 then
        tweenShaderProperty('mirror', 'zoom', 0.8, t, 'cubeIn')
        grey(1)
        tweenShaderProperty('bloom', 'brightness', -0.3, t, 'cubeOut')
        actrizNopor = false
    elseif s == 768 then
        actrizNopor = true
        grey(0)
        setShaderProperty('mirror', 'zoom', 1)
        tweenStageColorSwap('saturation', 0.4, t*2, 'cubeOut')
        tween('n', {x = -2000}, t*32, 'smootherStepIn')
    elseif s == 822 then
        tweenShaderProperty('mirror', 'zoom', 1.5, 3*t, 'circIn')
    elseif s == 832 then
        tweenShaderProperty('mirror', 'zoom', 1, t, 'elasticOut')
    elseif s == 864 then
        tweenShaderProperty('mirror', 'zoom', 1.5, t, 'cubeOut')
        tweenShaderProperty('mirror', 'angle', -45, t, 'cubeOut')
    elseif s == 868 or s == 876 then
        tweenShaderProperty('mirror', 'zoom', 1, t, 'cubeIn')
        tweenShaderProperty('mirror', 'angle', 0, t, 'cubeIn')
    elseif s == 872 then
        tweenShaderProperty('mirror', 'zoom', 1.5, t, 'cubeOut')
        tweenShaderProperty('mirror', 'angle', 45, t, 'cubeOut')
    elseif s == 880 then
        grey(1)
        flash(1.5)
    elseif s == 896 then
        grey(0)
    elseif s == 1008 then
        grey(1)
        flash(1.5)
        tweenShaderProperty('mirror', 'zoom', 1.5, t, 'cubeOut')
    elseif s == 1020 then
        tweenShaderProperty('mirror', 'zoom', 0.9, t, 'backIn')
    elseif s == 1032 then
        grey(0)
    elseif s == 1168 then
        tweenShaderProperty('mirror', 'zoom', 1.5, t, 'expoOut')
        tweenShaderProperty('mirror', 'x', 1, t, 'cubeOut')
    elseif s == 1172 then
        tweenShaderProperty('mirror', 'y', 1, t, 'cubeOut')
    elseif s == 1176 then
        tweenShaderProperty('mirror', 'y', 0, t, 'cubeOut')
        tweenShaderProperty('mirror', 'x', 0, t, 'cubeOut')
        tweenShaderProperty('mirror', 'angle', 360, 2*t, 'backIn')
        tweenShaderProperty('mirror', 'zoom', 1, 2*t, 'cubeIn')
    elseif s == 1280 or s == 1632 then
        grey(1)
    elseif s == 1408 then
        grey(0)
    elseif s == 1648 then
        tweenShaderProperty('bloom', 'brightness', 1, 4*t, 'cubeIn')
    elseif s == 1664 then
        grey(0)
        tweenShaderProperty('bloom', 'brightness', 0, 2*t, 'cubeOut')
    elseif s == 1744 then
        tweenShaderProperty('mirror', 'zoom', 1.5, t, 'cubeOut')
    elseif s == 1748 then
        tweenShaderProperty('mirror', 'zoom', 2, t, 'cubeOut')
        tweenShaderProperty('bloom', 'brightness', -0.6, 3*t, 'cubeIn')
    elseif s == 1752 then
        tweenShaderProperty('mirror', 'zoom', 2.5, t, 'cubeOut')
    elseif s == 1756 then
        tweenShaderProperty('mirror', 'zoom', 3, t, 'cubeOut')
    elseif s == 1760 then
        tweenShaderProperty('bloom', 'brightness', 0, t, 'cubeOut')
        tweenShaderProperty('mirror', 'zoom', 1, t, 'cubeOut')
    elseif s == 1872 then
        tweenShaderProperty('mirror', 'x', -0.5, 2*t, 'cubeInOut')
    elseif s == 1880 then
        tweenShaderProperty('mirror', 'x', 0.5, 2*t, 'cubeInOut')
    elseif s == 1888 then
        tweenShaderProperty('mirror', 'x', 0, 2*t, 'cubeInOut')
    elseif s == 1920 then
        tweenShaderProperty('bloom', 'contrast', 0, 4*t, 'cubeInOut')
        grey(1)
    elseif s == 1952 then
        tweenShaderProperty('bloom', 'contrast', 1, 4*t, 'cubeInOut')
        set('hud.alpha', 0)
        set('dad.alpha', 0)
        set('dadCharacter1.alpha', 0)
        set('bf.alpha', 0)
        tween('dad', {alpha = 1}, 2*t, 'cubeInOut')
        setShaderProperty('mirror', 'zoom', 0.85)
    elseif s == 2008 then
        tween('dadCharacter1', {alpha = 1}, 2*t, 'cubeInOut')
    elseif s == 2064 then
        tween('hud', {alpha = 1}, 4*t)
    elseif s == 2080 then
        tween('bf', {alpha = 1}, 2*t, 'cubeInOut')
        tween('dad', {alpha = 0}, 2*t, 'cubeInOut')
    elseif s == 2092 then
        tween('dadCharacter1', {alpha = 0}, 2*t, 'cubeInOut')
    elseif s == 2208 then
        tween('dad', {alpha = 1}, 2*t, 'cubeInOut')
        tween('dadCharacter1', {alpha = 1}, 2*t, 'cubeInOut')
        tween('bf', {alpha = 0}, 2*t, 'cubeInOut')
        tween('mario', {alpha = 0}, 4*t, 'cubeOut')
    elseif s == 2336 then
        tween('dadCharacter1', {alpha = 0}, 2*t, 'cubeInOut')
        tween('dad', {alpha = 0}, 2*t, 'cubeInOut')
        tween('bf', {alpha = 1}, 2*t, 'cubeInOut')
    elseif s == 2472 then
        setShaderProperty('mirror', 'zoom', 1)
        grey(0)
        set('dad.alpha', 1)
        set('dadCharacter1.alpha', 1)
    elseif s == 2592 then
        tweenShaderProperty('mirror', 'angle', 360, 2*t, 'expoIn')
        tweenShaderProperty('mirror', 'zoom', 2, 2*t, 'expoIn')
    elseif s == 2600 then
        setShaderProperty('mirror', 'zoom', 1)
        setShaderProperty('mirror', 'angle', 0)
    elseif s == 2704 then
        tweenShaderProperty('mirror', 'zoom', 2.5, 4*t, 'backIn')
        tweenShaderProperty('mirror', 'angle', 360, 4*t, 'backIn')
    elseif s == 2720 then
        setObjectCamera('dad', 'hud')
        setObjectCamera('dadCharacter1', 'hud')
        setObjectCamera('boyfriend', 'hud')
        setCameraShader('hud', 'rtx')
        set('boyfriend.x', 2000)
        set('boyfriend.y', 250)
        tween('dad', {x = 200, y = -100}, 2*t, 'cubeOut')
        tween('dadCharacter1', {x = 600, y = 200}, 2*t, 'cubeOut')
        tweenShaderProperty('bloom', 'brightness', -0.7, t, 'cubeIn')
        setShaderProperty('mirror', 'angle', 0)
    elseif s == 2844 then
        tween('dad', {x = -1000}, 2*t, 'cubeOut')
        tween('dadCharacter1', {x = -1000}, 2*t, 'cubeOut')
        tween('boyfriend', {x = 420}, 2*t, 'cubeOut')
    elseif s == 2964 then
        tween('dadCharacter1', {x = 0}, 2*t, 'cubeOut')
    elseif s == 2968 then
        grey(1)
    elseif s == 2976 then
        tween('dad', {x = 200}, 2*t, 'cubeOut')
        tween('dadCharacter1', {x = 600}, 2*t, 'cubeOut')
        tween('boyfriend', {x = 2000}, 2*t, 'cubeOut')
        grey(0)
    elseif s == 3104 then
        tween('dad', {x = 0}, 2*t, 'cubeOut')
        tween('dadCharacter1', {x = -1000}, 2*t, 'cubeOut')
        tween('boyfriend', {x = 420}, 2*t, 'cubeOut')
    elseif s == 3168 then
        tween('dadCharacter1', {x = 150}, 2*t, 'cubeOut')
    elseif s == 3232 then
        setObjectCamera('dad', 'game')
        setObjectCamera('dadCharacter1', 'game')
        setObjectCamera('boyfriend', 'game')
        grey(1)
        setShaderProperty('rtx', 'brightness', -0.5)
        removeCameraShader('hud', 'rtx')
        set('dad.x', 0)
        set('dad.y', -50)
        set('dadCharacter1.x', 200)
        set('dadCharacter1.y', 0)
        set('dad.alpha', 0)
        set('dadCharacter1.alpha', 0)
        setShaderProperty('mirror', 'zoom', 1)
    elseif s == 3296 then
        tween('dadCharacter1', {alpha = 1}, 2*t, 'cubeInOut')
        tween('dad', {alpha = 0}, 2*t, 'cubeInOut')
        tween('boyfriend', {alpha = 0}, 2*t, 'cubeInOut')
    elseif s == 3360 then
        tween('dadCharacter1', {alpha = 0}, 2*t, 'cubeInOut')
        tween('boyfriend', {alpha = 1}, 2*t, 'cubeInOut')
    elseif s == 3488 then
        tweenShaderProperty('bloom', 'brightness', -1.5, 4*t, 'cubeIn')
    end
end