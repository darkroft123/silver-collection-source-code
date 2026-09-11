function createPost()
    -- Shaders
    initShader('bars', 'bars')
    setCameraShader('game', 'bars')
    setShaderProperty('bars', 'effect', 0.6)
    setShaderProperty('bars', 'color', 0)

    initShader('RainEffect', 'RainEffect')
    setCameraShader('game', 'RainEffect')

    initShader('GreyscaleEffect', 'GreyscaleEffect')
    setCameraShader('game', 'GreyscaleEffect')
    setShaderProperty('GreyscaleEffect', 'strength', 1)

    initShader('mirrorRepeat', 'mirrorRepeat')
    setCameraShader('game', 'mirrorRepeat')
    setShaderProperty('mirrorRepeat', 'zoom', 2)
    setShaderProperty('mirrorRepeat', 'angle', 45)
    setShaderProperty('mirrorRepeat', 'x', 0)
    setShaderProperty('mirrorRepeat', 'y', 0)

    initShader('glitchShader', 'glitchShader')
    setCameraShader('game', 'glitchShader')
    setShaderProperty('glitchShader', 'glitchMultiply', 0)

    initShader('hotlineVHS', 'hotlineVHS')
    setCameraShader('game', 'hotlineVHS')
end
time = 0
function update(elapsed)
    time = time + elapsed
    -- Las gotas se van actualizando
    setShaderProperty('RainEffect', 'iTime', getSongPosition() / 2000)

    -- Efecto de cinta (Esta en las visuales de paper asi que decidi ponerlo tambien)
    setShaderProperty('hotlineVHS', 'iTime',time)
end

local toggle = false

function stepHit()
    if curStep == 64 then
        -- Entrada epica
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*8, 'linear')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*16, 'cubeInOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*16, 'cubeInOut')
        -- Zooms iniciales
    elseif curStep == 112 then
        triggerEvent('add Camera Zoom', '0.01','0.01')
    elseif curStep == 116 then
        triggerEvent('add Camera Zoom', '0.02','0.02')
    elseif curStep == 120 then
        triggerEvent('add Camera Zoom', '0.03','0.03')
    elseif curStep == 124 then
        triggerEvent('add Camera Zoom', '0.04','0.04')
    elseif curStep == 128 then
        setShaderProperty('GreyscaleEffect', 'strength', 0)
    end

    -- Zoombeats
    if curStep >= 130 and curStep <= 1152 and curStep % 16 == 8 then
        triggerEvent('add Camera Zoom', '0.06', '0.06')
    elseif curStep >= 1160 and curStep <= 1416 and curStep % 16 == 8 then
        triggerEvent('add Camera Zoom', '0.08', '0.08')
    end

    -- Modchart
    if curStep == 136 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*2, 'linear')
        tweenShaderProperty('mirrorRepeat', 'x', 0.2, crochet*0.001*4, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 15, crochet*0.001*4, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.1, crochet*0.001*2, 'linear')
    elseif curStep == 139 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'linear')
        tweenShaderProperty('mirrorRepeat', 'x', 0, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*2, 'linear')
    elseif curStep == 152 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*2, 'linear')
        tweenShaderProperty('bars', 'effect', 0.1, crochet*0.001*2, 'linear')
    elseif curStep == 158 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*4, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*4, 'cubeOut')
    elseif curStep == 168 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*4, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', -15, crochet*0.001*4, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*4, 'cubeOut')
    elseif curStep == 174 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*4, 'sineInOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*4, 'backOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*4, 'sineInOut')
    elseif curStep == 200 then
        tweenShaderProperty('mirrorRepeat', 'y', 2, crochet*0.001*2, 'cubeOut')
    elseif curStep == 216 then
        tweenShaderProperty('mirrorRepeat', 'y', 4, crochet*0.001*2, 'cubeOut')
    elseif curStep == 250 then
        tweenShaderProperty('mirrorRepeat', 'x', -2, crochet*0.001*2, 'quadInOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.8, crochet*0.001*2, 'linear')
        tweenShaderProperty('mirrorRepeat', 'angle', -10, crochet*0.001*2, 'backOut')
    elseif curStep == 256 then
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'backOut')
    elseif curStep == 264 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*1, 'expoOut')
    elseif curStep == 265 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.9, crochet*0.001*4, 'expoOut')
    elseif curStep == 280 then
        tweenShaderProperty('glitchShader', 'glitchMultiply', 0.9, crochet*0.001*1, 'expoOut')
    elseif curStep == 282 then
        tweenShaderProperty('glitchShader', 'glitchMultiply', 0, crochet*0.001*1, 'linear')
    elseif curStep == 296 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*2, 'cubeOut')
    elseif curStep == 298 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.9, crochet*0.001*2, 'cubeInOut')
    elseif curStep == 368 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.5, crochet*0.001*4, 'linear')
        tweenShaderProperty('GreyscaleEffect', 'strength', 1, crochet*0.001*1, 'linear')
    elseif curStep == 384 then
        tweenShaderProperty('GreyscaleEffect', 'strength', 0, crochet*0.001*1, 'linear')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*4, 'cubeInOut')
    elseif curStep == 392 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*2, 'backOut')
        tweenShaderProperty('mirrorRepeat', 'x', 0, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'backOut')
    elseif curStep == 402 then
        tweenShaderProperty('mirrorRepeat', 'y', 0, crochet*0.001*4, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'angle', -30, crochet*0.001*1, 'backIn')
    elseif curStep == 408 then
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'backOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*1, 'linear')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*1, 'sineIn')
    elseif curStep == 424 then
        tweenShaderProperty('mirrorRepeat', 'angle', 360, crochet*0.001*2, 'cubeOut')
    elseif curStep == 432 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.8, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'x', 0.5, crochet*0.001*1, 'backIn')
    elseif curStep == 438 then
        tweenShaderProperty('mirrorRepeat', 'x', -0.5, crochet*0.001*2, 'backOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*2, 'sineInOut')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'sineInOut')
        setShaderProperty('mirrorRepeat', 'angle', 0)
    elseif curStep == 444 then
        tweenShaderProperty('mirrorRepeat', 'x', 0, crochet*0.001*1, 'cubeIn')
    elseif curStep == 464 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 2, crochet*0.001*2, 'cubeInOut')
        tweenShaderProperty('mirrorRepeat', 'angle', -15, crochet*0.001*1, 'quadOut')
        tweenShaderProperty('bars', 'effect', 0.3, crochet*0.001*2, 'cubeInOut')
    elseif curStep == 472 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'sineOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*2, 'sineOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*1, 'expoOut')
    elseif curStep == 488 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'cubeOut')
    elseif curStep == 494 then
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*2, 'backOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'backOut')
        tweenShaderProperty('mirrorRepeat', 'y', 1, crochet*0.001*2, 'backOut')
    elseif curStep == 503 then
        tweenShaderProperty('mirrorRepeat', 'angle', -360, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'y', 2, crochet*0.001*2, 'expoOut')
    elseif curStep == 510 then
        tweenShaderProperty('mirrorRepeat', 'x', -0.5, crochet*0.001*1, 'quadOut')
    elseif curStep == 516 then
        tweenShaderProperty('mirrorRepeat', 'x', 1, crochet*0.001*1, 'linear')
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'backOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*2, 'sineIn')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'sineIn')
    elseif curStep == 518 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.8, crochet*0.001*2, 'sineOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*2, 'sineOut')
    elseif curStep == 522 then
        tweenShaderProperty('mirrorRepeat', 'x', 0, crochet*0.001*2, 'cubeOut')
    elseif curStep == 536 then
        tweenShaderProperty('mirrorRepeat', 'angle', 15, crochet*0.001*1, 'cubeOut')
    elseif curStep == 538 then
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'expoOut')
    elseif curStep == 552 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*2, 'linear')
        tweenShaderProperty('mirrorRepeat', 'y', 0, crochet*0.001*1, 'cubeInOut')
    elseif curStep == 560 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.8, crochet*0.001*1, 'expoInOut')
    elseif curStep == 592 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.6, crochet*0.001*2, 'sineIn')
    elseif curStep == 624 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'linear')
    elseif curStep == 632 then
        tweenShaderProperty('GreyscaleEffect', 'strength', 1, crochet*0.001*1, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.3, crochet*0.001*1, 'cubeOut')
    elseif curStep == 640 then
        tweenShaderProperty('GreyscaleEffect', 'strength', 0, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*2, 'sineInOut')
        setShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*1, 'cubeOut')
    elseif curStep == 646 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*1, 'linear')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*2, 'linear')
    elseif curStep >= 648 and curStep <= 895 then
        if curStep % 16 == 8 then
            angleMadness()
        end
    end

    if curStep == 662 then
        tweenShaderProperty('mirrorRepeat', 'x', 2, crochet*0.001*1, 'cubeInOut')
    elseif curStep == 690 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*1, 'linear')
        tweenShaderProperty('bars', 'effect', 0.1, crochet*0.001*1, 'cubeOut')
    elseif curStep == 704 then
        tweenShaderProperty('mirrorRepeat', 'x', 0.5, crochet*0.001*1, 'sineInOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.7, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*1, 'sineOut')
    elseif curStep == 720 then
        tweenShaderProperty('mirrorRepeat', 'x', 0, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.9, crochet*0.001*2, 'sineOut')
    elseif curStep == 764 then
        tweenShaderProperty('glitchShader', 'glitchMultiply', 1.5, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('GreyscaleEffect', 'strength', 1, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.5, crochet*0.001*1, 'backOut')
    elseif curStep == 768 then
        tweenShaderProperty('glitchShader', 'glitchMultiply', 0, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('GreyscaleEffect', 'strength', 0, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*1, 'backOut')
    elseif curStep == 792 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'cubeOut')
    elseif curStep == 800 then
        tweenShaderProperty('mirrorRepeat', 'angle', 360, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*1, 'linear')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*1, 'cubeIn')
    elseif curStep == 816 then
        tweenShaderProperty('mirrorRepeat', 'x', 1, crochet*0.001*4, 'sineOut')
        tweenShaderProperty('mirrorRepeat', 'y', 1.5, crochet*0.001*2, 'cubeIn')
    elseif curStep == 831 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 2, crochet*0.001*1, 'expoOut')
         tweenShaderProperty('mirrorRepeat', 'y', 0, crochet*0.001*2, 'cubeIn')
    elseif curStep == 833 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.7, crochet*0.001*4, 'cubeInOut')
    elseif curStep == 856 then
        tweenShaderProperty('mirrorRepeat', 'x', -2, crochet*0.001*1, 'expoOut')
    elseif curStep == 888 then
        tweenShaderProperty('GreyscaleEffect', 'strength', 1, crochet*0.001*2, 'linear')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*2, 'sineIn')
    elseif curStep == 896 or curStep == 960 then
        tweenShaderProperty('mirrorRepeat', 'x', -0.5, crochet*0.001*1, 'expoOut')
    elseif curStep == 927 or curStep == 991 then
        tweenShaderProperty('mirrorRepeat', 'x', 0.5, crochet*0.001*1, 'expoOut')
    elseif curStep == 1008 then
        tweenShaderProperty('mirrorRepeat', 'x', 0, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*1, 'linear')
    elseif curStep == 1012 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.4, crochet*0.001*1, 'linear')
    elseif curStep == 1016 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.6, crochet*0.001*1, 'linear')
    elseif curStep == 1020 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.8, crochet*0.001*1, 'linear')
    elseif curStep == 1024 then
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*4, 'cubeInOut')
        tweenShaderProperty('GreyscaleEffect', 'strength', 0, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', -15, crochet*0.001*2, 'quadOut')
    elseif curStep == 1040 then
        tweenShaderProperty('mirrorRepeat', 'angle', -30, crochet*0.001*2, 'quadOut')
    elseif curStep == 1056 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*2, 'cubeOut')
    elseif curStep == 1056 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.4, crochet*0.001*2, 'cubeOut')
    elseif curStep == 1087 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 15, crochet*0.001*2, 'quadOut')
    elseif curStep == 1104 then
        tweenShaderProperty('mirrorRepeat', 'angle', 30, crochet*0.001*2, 'quadOut')
    elseif curStep == 1120 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*2, 'cubeOut')
    elseif curStep == 1136 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.4, crochet*0.001*2, 'cubeOut')
    elseif curStep == 1148 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'quadOut')
    elseif curStep == 1152 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 0.5, crochet*0.001*1, 'linear')
    elseif curStep == 1158 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*1, 'quadIn')
    elseif curStep >= 1160 and curStep <= 1288 then
        if curStep % 16 == 8 then
            theMirrorShit()
        end
    elseif curStep == 1312 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.5, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('bars', 'effect', 0.2, crochet*0.001*1, 'expoOut')
    elseif curStep == 1318 then
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*1, 'expoOut')
        tweenShaderProperty('bars', 'effect', 0, crochet*0.001*1, 'expoOut')
    elseif curStep == 1352 then
        tweenShaderProperty('mirrorRepeat', 'angle', -10, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*1, 'cubeIn')
    elseif curStep == 1368 then
        tweenShaderProperty('mirrorRepeat', 'angle', -20, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.4, crochet*0.001*1, 'cubeIn')
    elseif curStep == 1384 then
        tweenShaderProperty('mirrorRepeat', 'angle', 10, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.2, crochet*0.001*1, 'cubeIn')
    elseif curStep == 1400 then
        tweenShaderProperty('mirrorRepeat', 'angle', 20, crochet*0.001*2, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1.4, crochet*0.001*1, 'cubeIn')
    elseif curStep == 1416 then
        tweenShaderProperty('mirrorRepeat', 'angle', 0, crochet*0.001*2, 'expoOut')
        tweenShaderProperty('mirrorRepeat', 'zoom', 1, crochet*0.001*2, 'linear')
    elseif curStep == 1424 then
        tweenShaderProperty('mirrorRepeat', 'angle', 45, crochet*0.001*8, 'linear')
        tweenShaderProperty('GreyscaleEffect', 'strength', 1, crochet*0.001*8, 'cubeOut')
        tweenShaderProperty('bars', 'effect', 0.6, crochet*0.001*6, 'linear')
    end
end

function angleMadness()
    if toggle then
        setShaderProperty('mirrorRepeat', 'angle', -15)
        tweenShaderProperty('mirrorRepeat', 'angle', 0, 0.5, 'quadOut')
    else
        setShaderProperty('mirrorRepeat', 'angle', 15)
        tweenShaderProperty('mirrorRepeat', 'angle', 0, 0.5, 'quadOut')
    end
    toggle = not toggle
end

function theMirrorShit()
    if toggle then
        setShaderProperty('mirrorRepeat', 'x', 0)
        setShaderProperty('mirrorRepeat', 'angle', 0)
        tweenShaderProperty('mirrorRepeat', 'x', 2, crochet*0.001*4, 'cubeOut')
        tweenShaderProperty('mirrorRepeat', 'angle', 360, crochet*0.001*4, 'expoOut')
    else
        setShaderProperty('mirrorRepeat', 'y', 0)
        tweenShaderProperty('mirrorRepeat', 'y', 2, crochet*0.001*4, 'cubeOut')
    end
    toggle = not toggle
end