function createPost()
    initShader('bloom', 'BloomEffect')
    setCameraShader('game', 'bloom')
    --setCameraShader('hud', 'bloom')
    setShaderProperty('bloom', 'contrast', 0)
    setShaderProperty('bloom', 'brightness', 0)

    initShader('mirror', 'MirrorRepeat')
    setCameraShader('game', 'mirror')
    setShaderProperty('mirror', 'zoom', 1)
    setShaderProperty('mirror', 'x', 0)
    setShaderProperty('mirror', 'y', 0)
    setShaderProperty('mirror', 'angle', 0)

    initShader('mosaic', 'MosaicEffect')
    setCameraShader('game', 'mosaic')
    setCameraShader('hud', 'mosaic')
    setShaderProperty('mosaic', 'strength', 10)

    initShader('rain', 'RainEffect')
    setCameraShader('game', 'rain')

    initShader('grey', 'GreyscaleEffect')
    setCameraShader('game', 'grey')
    setCameraShader('hud', 'grey')
    setShaderProperty('grey', 'strength', 1)

    initShader('glitch', 'glitchShader')
    setCameraShader('game', 'glitch')
    setShaderProperty('glitch', 'glitchMultiply', 0)

    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    setShaderProperty('bars', 'effect', 0)
    setShaderProperty('bars', 'effect2', 0)
    setShaderProperty('bars', 'angle1', 0)
    setShaderProperty('bars', 'angle2', 0)
    setShaderProperty('bars', 'color', 0)
    setShaderProperty('bars', 'barsStyle', 0)

    initShader('bump', 'MirrorRepeat')
    setCameraShader('game', 'bump')
    setShaderProperty('bump', 'zoom', 1)

    set('hud.alpha', 0) --rico
end

time = 0

function update(elapsed)
    time = time + elapsed
   
    setShaderProperty('rain', 'iTime', time)
end

function doStrength(shader, value, time, ease)
    if time == nil and ease == nil then
        setShaderProperty(shader, 'strength', value)
    else
        tweenShaderProperty(shader, 'strength', value, time, ease)
    end
end

function fullFlash(value)
    setShaderProperty('bloom', 'brightness', value)
    tweenShaderProperty('bloom', 'brightness', 0, crochet*0.001*2, 'cubeInOut')
end

function flash(value)
    setShaderProperty('bloom', 'contrast', value)
    tweenShaderProperty('bloom', 'contrast', 1, crochet*0.001*2, 'cubeInOut')
end

function colorStage(color)
    setShaderProperty('bloom', 'contrast', 2)
    tweenShaderProperty('bloom', 'contrast', 1, crochet*0.001*2, 'cubeInOut')
    setStageColorSwap('hue', color)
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

function stepHit()
    if curStep == 64 then
        tweenShaderProperty('bloom', 'contrast', 1, crochet*0.001*6, 'cubeInOut')
        tweenActorProperty('hud', 'alpha', 1, crochet*0.001*6, 'cubeInOut')
    elseif curStep == 120 then
        tweenShaderProperty('mirror', 'zoom', 4, crochet*0.001, 'cubeOut')
    elseif curStep == 124 then
        tweenShaderProperty('mirror', 'zoom', 1, crochet*0.001, 'cubeIn')
    elseif curStep >= 128 and curStep < 384 then
        if curStep == 128 then
            flash(2)
            doStrength('grey', 0)
            doStrength('mosaic', 0)
        elseif curStep == 256 then
            flash(2)
        elseif curStep % 16 == 8 then
            setShaderProperty('bump', 'zoom', 0.85)
            tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
        end
    end

    if curStep == 384 then
        flash(2)
        doStrength('grey', 0.7)
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'cubeInOut')
        tweenShaderProperty('mirror', 'zoom', 0.85, crochet*0.001*2, 'cubeInOut')
    elseif curStep == 448 then
        tweenShaderProperty('mirror', 'zoom', 4, crochet*0.001*14, 'linear')
        tweenShaderProperty('bars', 'effect', 0.385, crochet*0.001*14, 'linear')
        flash(2)
    elseif curStep == 504 then
        doStrength('mosaic', 10, crochet*0.001, 'cubeOut')
    elseif curStep == 508 then
        flash(2)
        --ill reset just in case
        setShaderProperty('mirror', 'x', 0)
        setShaderProperty('mirror', 'y', 0)
    end

    --128 steps de diferencia entre evento
    --nota mental esto es una puta mierda tener que sacar la calculadora para esto xdxdxdxdxxdxdxdxdxdxd

    if curStep >= 512 and curStep <= 1024 then
        if curStep == 512 or curStep == 640 then
            doStrength('mosaic', 0)
            doStrength('grey', 0)
            tweenShaderProperty('mirror', 'zoom', 1, crochet*0.001, 'backOut')
            tweenShaderProperty('bars', 'effect', 0, crochet*0.001, 'cubeOut')
            colorStage(0.3)
        elseif curStep == 520 or curStep == 648 then
            tweenShaderProperty('mirror', 'x', 2, crochet*0.001, 'cubeOut')
        elseif curStep == 524 or curStep == 652 then
            setShaderProperty('mirror', 'zoom', 2)
            tweenShaderProperty('mirror', 'zoom', 1, crochet*0.001*2, 'cubeInOut')
            setShaderProperty('mirror', 'angle', -360)
            tweenShaderProperty('mirror', 'angle', 0, crochet*0.001*2, 'cubeInOut')
        elseif curStep == 528 or curStep == 656 then
            colorStage(0.6)
        elseif curStep == 536 or curStep == 664 then
            setShaderProperty('mirror', 'angle', 15)
            tweenShaderProperty('mirror', 'angle', 0, crochet*0.001, 'cubeInOut')
            tweenShaderProperty('mirror', 'x', 4, crochet*0.001, 'cubeOut')
        elseif curStep == 540 or curStep == 668 then
            setShaderProperty('mirror', 'angle', -15)
            tweenShaderProperty('mirror', 'angle', 0, crochet*0.001, 'cubeInOut')
            tweenShaderProperty('mirror', 'x', 2, crochet*0.001, 'cubeOut')
            colorStage(0.1)
        elseif curStep == 560 or curStep == 668 then
            colorStage(0.8)
            tweenShaderProperty('mirror', 'x', 1, crochet*0.001, 'cubeOut')
        elseif curStep == 564 or curStep == 672 then
            tweenShaderProperty('mirror', 'y', 1, crochet*0.001, 'cubeOut')
        elseif curStep == 568 or curStep == 676 then
            colorStage(0.3)
        elseif curStep == 586 or curStep == 714 then
            tweenShaderProperty('mirror', 'y', 4, crochet*0.001, 'expoOut')
            colorStage(0.125)
        elseif curStep == 592 or curStep == 720 then
            colorStage(0.9)
            tweenShaderProperty('mirror', 'angle', 360, crochet*0.001, 'cubeOut')
        elseif curStep == 600 or curStep == 728 then
            colorStage(0.2)
            tweenShaderProperty('mirror', 'x', 2, crochet*0.001, 'cubeOut')
            tweenShaderProperty('mirror', 'angle', 0, crochet*0.001, 'cubeOut')
        elseif curStep == 616 or curStep == 744 then
            colorStage(0.8)
            tweenShaderProperty('mirror', 'x', 0, crochet*0.001, 'cubeOut')
        elseif curStep == 624 or curStep == 624 + 128 then
            colorStage(0.4)
        elseif curStep == 640 or curStep == 640 + 128 then
        elseif curStep % 8 == 0 then
            setShaderProperty('bump', 'zoom', 1.15)
            tweenShaderProperty('bump', 'zoom', 1, crochet*0.001, 'cubeOut')
        end
    end

    if curStep >= 768 and curStep < 1024 then
        if curStep == 768 then
            lascosasdelhud(0)
            fullFlash(1.2)
            setShaderProperty('mirror', 'y', 0.5)
            setShaderProperty('mirror', 'zoom', 2)
            tweenShaderProperty('mirror', 'x', 10, crochet*0.001*32, 'linear')
        elseif curStep == 896 then
            flash(2)
            tweenShaderProperty('mirror', 'x', 0, crochet*0.001*32, 'linear')
        elseif curStep % 4 == 0 then
            local oscilador = (curStep / 4) % 2
            local randomColor = math.random()
           
            colorStage(randomColor)
        end
    end

    if curStep == 1016 then
        doStrength('mosaic', 10, crochet*0.001, 'cubeOut')
    elseif curStep == 1024 then
        fullFlash(1)
        setShaderProperty('mirror', 'y', 0)
        doStrength('mosaic', 0)
        setShaderProperty('mirror', 'zoom', 0.8)
        doStrength('grey', 1)
        setShaderProperty('bars', 'effect', 0.3)
    elseif curStep == 1148 then
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001, 'linear')
        doStrength('grey', 0, crochet*0.001, 'linear')
        tweenShaderProperty('mirror', 'zoom', 1, crochet*0.001, 'linear')
        colorStage(0)
    end
    if curStep >= 1152 and curStep < 1280 then
        if curStep == 1152 then
            flash(2)
            lascosasdelhud(1)
        elseif curStep % 16 == 8 then
            setShaderProperty('mirror', 'x', 0)
            tweenShaderProperty('mirror', 'x', 2, crochet*0.001*2, 'expoOut')
        end
    end

    if curStep == 1280 then
        tweenShaderProperty('bars', 'effect', 0.3, crochet*0.001, 'linear')
        doStrength('grey', 1)
        flash(2)
        lascosasdelhud(0)
    elseif curStep == 1440 then
        tweenShaderProperty('bars', 'effect', 0.6, crochet*0.001*32, 'backInOut')
    end
end