
function doTweenEffect(name, prop, startVal, endVal, stepsDuration, ease)
	setShaderProperty(name, prop, startVal)
	tweenShaderProperty(name, prop, endVal, stepCrochet * 0.001 * stepsDuration, ease)
end

function createPost()
	-- Literal hice un checker para esto solamente...
	makeSprite('Rechessputo', 'CheckerPlanB', 0, 0, 1) --este sera el actor del ajedrezxdxd
	actorScreenCenter('Rechessputo')
	setActorScroll(0, 0, 'Rechessputo')
	setActorAlpha(0.05, 'Rechessputo')
	local lol = getActorLayer('girlfriend')
	setActorLayer('Rechessputo', lol)

	initShader('mirror', 'PerlinMirrorRepeatEffect', 'PerlinMirrorRepeatEffect') --Aprendido del FD VIP
	setCameraShader('game', 'mirror')
	setShaderProperty('mirror', 'zoom', 1)
	setShaderProperty('mirror', 'angle', 0)
	setShaderProperty('mirror', 'x', 0)
	setShaderProperty('mirror', 'y', 0)
	setShaderProperty('mirror', 'warp', 0) -- recomendado no pasar del -0.2
	setShaderProperty('mirror', 'speed', 1)
	setShaderProperty('mirror', 'xRange', 0.0)
	setShaderProperty('mirror', 'yRange', 0.0)
	setShaderProperty('mirror', 'angleRange', 0)

	initShader('mirrorHUD', 'PerlinMirrorRepeatEffect', 'PerlinMirrorRepeatEffect') --Aprendido del FD VIP
	setCameraShader('hud', 'mirrorHUD')
	setShaderProperty('mirrorHUD', 'zoom', 1)
	setShaderProperty('mirrorHUD', 'angle', 0)
	setShaderProperty('mirrorHUD', 'x', 0)
	setShaderProperty('mirrorHUD', 'y', 0)
	setShaderProperty('mirrorHUD', 'warp', 0) -- recomendado no pasar del -0.2
	setShaderProperty('mirrorHUD', 'speed', 1)
	setShaderProperty('mirrorHUD', 'xRange', 0.0)
	setShaderProperty('mirrorHUD', 'yRange', 0.0)
	setShaderProperty('mirrorHUD', 'angleRange', 0)

	initShader('Bloom', 'BloomEffect')
	setCameraShader('game', 'Bloom')
	setCameraShader('hud', 'Bloom')
	setShaderProperty('Bloom', 'contrast', 1.0)
	setShaderProperty('Bloom', 'brightness', 0.0)
	setShaderProperty('Bloom', 'effect', 15.0)
	setShaderProperty('Bloom', 'strength', 0.0)

	initShader('Grey', 'GreyscaleEffect')
	setCameraShader('game', 'Grey')
	setCameraShader('hud', 'Grey')
	setShaderProperty('Grey', 'strength', 0.0)

	initShader('Glicht', 'glitchChromatic')
	setCameraShader('game', 'Glicht')
	setCameraShader('hud', 'Glicht')
	setShaderProperty('Glicht', 'GLITCH', 0.0)

	initShader('Blur', 'AnotherBlur')
	setCameraShader('game', 'Blur')
	setShaderProperty('Blur', 'amt', 0.0)

	initShader('zoomblur', 'zoomblur')
	setCameraShader('game', 'zoomblur')
	setCameraShader('hud', 'zoomblur')
	setShaderProperty('zoomblur', 'posX', 0.5)
	setShaderProperty('zoomblur', 'posY', 0.5)
	setShaderProperty('zoomblur', 'focusPower', 0.5)

	initShader('Chrom', 'ChromAbEffect')
	setCameraShader('game', 'Chrom')
	setCameraShader('hud', 'Chrom')
	setShaderProperty('Chrom', 'strength', 0.0)

	initShader('Bars', 'bars')
	setCameraShader('game', 'Bars')
	--setCameraShader('hud', 'bars')
	setShaderProperty('Bars', 'effect', 0.1)
	setShaderProperty('Bars', 'effect2', 0.55)
	setShaderProperty('Bars', 'angle1', 0.0)
	setShaderProperty('Bars', 'angle2', -30)

	initShader('PincushEffect', 'PincushEffect')
	setCameraShader('game', 'PincushEffect')
	setCameraShader('hud', 'PincushEffect')
	setShaderProperty('PincushEffect', 'distort', 0.0)

	makeSprite('SOYNEGRO', '', 0, 0, 1)
	setObjectCamera('SOYNEGRO', 'hud')
	makeGraphic('SOYNEGRO', 4000, 2000, 'BLACK')
	actorScreenCenter('SOYNEGRO')
	setActorAlpha(1, 'SOYNEGRO')
	setProperty("timeBar", "visible", "false")
	
end

function startSong()
	tweenActorProperty("SOYNEGRO", 'alpha', 0, stepCrochet * 0.001 * 16, "sineout")

end
local time = 0
local pene = 1.75
function update(elapsed)
	time = time + elapsed
	setShaderProperty('mirror', 'iTime', time)
	setShaderProperty('Glicht', 'iTime', time)

	--No se nota un jack the movimiento rempentino dado la sensacion de infinito
	set("Rechessputo.x", get("Rechessputo.x") + pene)
	if (get("Rechessputo.x") > (-600)) then
		set("Rechessputo.x", -700)
	end
	
	if (getActorAngle('iconP1') >= 0) then
		if (getActorAngle('iconP1') ~= 0) then
			set('iconP1.angle', getActorAngle('iconP1') - 1);
		end
	else
		if (getActorAngle('iconP1') ~= 0) then
			set('iconP1.angle', getActorAngle('iconP1') + 1);
		end
	end
	if (getActorAngle('iconP2') >= 0) then
		if (getActorAngle('iconP2') ~= 0) then
			set('iconP2.angle', getActorAngle('iconP2') - 1);
		end
	else
		if (getActorAngle('iconP2') ~= 0) then
			set('iconP2.angle', getActorAngle('iconP2') + 1);
		end
	end
end


function stepHit(curStep)
	if curStep == 1 then
		doTweenEffect('Bars', 'angle2', -30, 0, 16, 'cubeOut')
		doTweenEffect('Bars', 'effect2', 0.55, 0, 8, 'sineInOut')
		doTweenEffect('Chrom', 'strength', 0, 0.004, 4, 'expoOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 16, 'cubeIn')
		doTweenEffect('PincushEffect', 'distort', 0, 1, 16, 'circIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 16, 'cubeIn')
		doTweenEffect('Bars', 'effect', 0.5, 0, 16, 'sineInOut')
	elseif curStep == 8 then
		doTweenEffect('Bloom', 'brightness', 0, -1, 8, 'cubeIn')
	elseif curStep == 16 then
		doTweenEffect('zoomblur', 'focusPower', 10.5, 0, 16, 'circOut')
		doTweenEffect('Grey', 'strength', 0, 1, 8, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 1, 0, 16, 'cubeOut')
		doTweenEffect('PincushEffect', 'distort', 1, 0, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'backOut')
		doTweenEffect('Bloom', 'brightness', -1, 0, 16, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
	elseif curStep == 32 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 0.9, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 0.9, 8, 'cubeIn')
	elseif curStep == 40 then
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1.5, 8, 'cubeOut')
	elseif curStep == 48 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeIn')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 8, 'cubeOut')
		doTweenEffect('Grey', 'strength', 1, 0, 8, 'cubeOut')
	elseif curStep == 64 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 0.9, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 0.9, 16, 'cubeIn')
	elseif curStep == 80 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Glicht', 'GLITCH', 1, 0, 16, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 10.5, 0, 16, 'circOut')
		doTweenEffect('Grey', 'strength', 0, 1, 8, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 96 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 0.9, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 0.9, 8, 'cubeIn')
	elseif curStep == 104 then
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1.5, 8, 'cubeOut')
	elseif curStep == 112 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeIn')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 8, 'cubeOut')
		doTweenEffect('Grey', 'strength', 1, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeIn')
	elseif curStep == 128 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 0.9, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 0.9, 16, 'cubeIn')
	elseif curStep == 144 then
		doTweenEffect('mirrorHUD', 'y', 0, -1, 8, 'cubeOut')
		doTweenEffect('mirror', 'y', 0, -1, 8, 'cubeOut')
		doTweenEffect('Blur', 'amt', 5, 0, 16, 'quartOut')
		doTweenEffect('mirrorHUD', 'xRange', 0, 0.1, 16, 'cubeOut')
		doTweenEffect('mirror', 'xRange', 0, 0.1, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1.5, 8, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
	elseif curStep == 152 then
		doTweenEffect('mirror', 'y', -1, -2, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'y', -1, -2, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 2, 8, 'cubeOut')
	elseif curStep == 160 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 16, 'cubeIn')
	elseif curStep == 176 then
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'circOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 8, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'y', -2, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'y', -2, 0, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 184 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 192 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 16, 'cubeIn')
	elseif curStep == 208 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 16, 'cubeIn')
		doTweenEffect('Blur', 'amt', 5, 0, 8, 'circOut')
		doTweenEffect('mirror', 'x', -2, 0, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'x', -2, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 16, 'cubeIn')
	elseif curStep == 224 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 232 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 240 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('PincushEffect', 'distort', 0.1, 0, 8, 'expoOut')
		doTweenEffect('Chrom', 'strength', 0.01, 0.004, 20, 'circOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 8, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 248 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeIn')
	elseif curStep == 256 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 4, 'cubeOut')
	elseif curStep == 260 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 0.9, 12, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 0.9, 12, 'cubeIn')
	elseif curStep == 264 then
		doTweenEffect('zoomblur', 'focusPower', 0, 10, 8, 'cubeIn')
	elseif curStep == 272 then
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 8, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 0.5, 0, 16, 'circOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1.3, 5, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1.3, 5, 'cubeOut')
	elseif curStep == 278 then
		doTweenEffect('mirrorHUD', 'zoom', 1.3, 1.5, 5, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.3, 1.5, 5, 'cubeOut')
	elseif curStep == 284 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1.7, 5, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 1.7, 5, 'cubeOut')
	elseif curStep == 288 then
		doTweenEffect('Blur', 'amt', 0, 1, 16, 'cubeOut')
	elseif curStep == 292 then
		doTweenEffect('mirrorHUD', 'zoom', 1.7, 1, 12, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.7, 1, 12, 'cubeIn')
	elseif curStep == 304 then
		doTweenEffect('Blur', 'amt', 1, 0, 16, 'cubeIn')
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1.5, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1.5, 4, 'cubeOut')
	elseif curStep == 308 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 4, 'cubeIn')
	elseif curStep == 312 then
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1.5, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1.5, 4, 'cubeOut')
	elseif curStep == 316 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 4, 'cubeIn')
	elseif curStep == 320 then
		doTweenEffect('zoomblur', 'focusPower', 3, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'angle', -10, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'x', -0.5, 0, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'x', -0.1, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'angle', -10, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeOut')
	elseif curStep == 328 then
		doTweenEffect('zoomblur', 'focusPower', 3, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'x', 0.5, 0, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'x', 0.1, 0, 8, 'cubeOut')
		doTweenEffect('mirror', 'angle', 10, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'angle', 10, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 2, 8, 'cubeOut')
	elseif curStep == 336 then
		doTweenEffect('Glicht', 'GLITCH', 0.4, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'backOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 8, 'circOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'backOut')
	elseif curStep == 344 then
		doTweenEffect('mirrorHUD', 'zoom', 0.9, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.9, 1, 8, 'backOut')
	elseif curStep == 352 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.2, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.2, 4, 'cubeOut')
	elseif curStep == 356 then
		doTweenEffect('mirrorHUD', 'zoom', 1.2, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.2, 1, 4, 'cubeIn')
	elseif curStep == 360 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.2, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.2, 4, 'cubeOut')
	elseif curStep == 364 then
		doTweenEffect('mirrorHUD', 'zoom', 1.2, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.2, 1, 4, 'cubeIn')
	elseif curStep == 368 then
		doTweenEffect('Chrom', 'strength', 0.01, 0.004, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Blur', 'amt', 5, 0, 8, 'circOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 8, 'circOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 384 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 8, 'cubeOut')
		doTweenEffect('PincushEffect', 'distort', 0, -0.5, 8, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 0, 0.2, 16, 'circIn')
		doTweenEffect('zoomblur', 'focusPower', 0, 10, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 8, 'cubeOut')
	elseif curStep == 392 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'cubeIn')
		doTweenEffect('PincushEffect', 'distort', -0.5, 0, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'cubeIn')
	elseif curStep == 400 then
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 8, 'circOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirrorHUD', 'yRange', 0, 0.1, 4, 'expoOut')
		doTweenEffect('mirror', 'yRange', 0, 0.1, 4, 'expoOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 404 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 408 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 412 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 416 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 420 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 424 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 428 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 432 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 4, 'cubeOut')
		doTweenEffect('mirror', 'x', 0, -1, 8, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'circOut')
		doTweenEffect('mirrorHUD', 'x', 0, -1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 2, 4, 'cubeOut')
	elseif curStep == 436 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 440 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 444 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 448 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirrorHUD', 'x', -1, -2, 8, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'circOut')
		doTweenEffect('mirror', 'x', -1, -2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 452 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 456 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 460 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 4, 'cubeIn')
	elseif curStep == 464 then
		doTweenEffect('Bloom', 'contrast', 2, 1, 16, 'cubeOut')
		doTweenEffect('mirror', 'y', 0, 1, 8, 'cubeOut')
		doTweenEffect('Blur', 'amt', 6, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 468 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 472 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 476 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 480 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 484 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 488 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 492 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 496 then
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 4, 'cubeOut')
		doTweenEffect('mirror', 'y', 1, 3, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 2, 4, 'cubeOut')
	elseif curStep == 500 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 504 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 508 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 512 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'y', 3, 0, 16, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'circOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 516 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 520 then
		doTweenEffect('mirrorHUD', 'zoom', 1.8, 2, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 1.8, 2, 4, 'backOut')
	elseif curStep == 524 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 4, 'cubeIn')
	elseif curStep == 528 then
		doTweenEffect('mirrorHUD', 'angleRange', 0, 2, 4, 'cubeInOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'xRange', 0.1, 0.2, 4, 'cubeInOut')
		doTweenEffect('mirror', 'yRange', 0.1, 0.2, 4, 'cubeInOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 8, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 0.2, 0.5, 4, 'circOut')
		doTweenEffect('zoomblur', 'focusPower', 0, 5, 4, 'cubeInOut')
		doTweenEffect('Blur', 'amt', 4, 0, 16, 'circOut')
		doTweenEffect('mirrorHUD', 'xRange', 0.1, 0.2, 4, 'cubeInOut')
		doTweenEffect('mirrorHUD', 'yRange', 0.1, 0.2, 4, 'cubeInOut')
		doTweenEffect('mirror', 'angleRange', 0, 2, 4, 'cubeInOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('Bars', 'effect', 0.2, 0, 8, 'backOut')
	elseif curStep == 532 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 536 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 540 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 544 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 548 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 552 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 556 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 560 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 564 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 568 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 572 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 576 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 580 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 584 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 588 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 4, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 4, 'backOut')
	elseif curStep == 592 then
		doTweenEffect('Blur', 'amt', 4, 0, 16, 'circOut')
		doTweenEffect('Bloom', 'contrast', 1.4, 1, 16, 'circOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.3, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.3, 4, 'cubeOut')
	elseif curStep == 596 then
		doTweenEffect('mirrorHUD', 'zoom', 1.3, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.3, 1, 4, 'cubeIn')
	elseif curStep == 600 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 4, 'cubeOut')
	elseif curStep == 604 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 4, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 4, 'cubeIn')
	elseif curStep == 608 then
		doTweenEffect('mirror', 'angle', 0, 10, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'angle', 0, 10, 8, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 2, 8, 'cubeOut')
	elseif curStep == 616 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1.5, 8, 'cubeIn')
		doTweenEffect('mirror', 'angle', 10, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'angle', 10, 0, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1.5, 8, 'cubeIn')
	elseif curStep == 624 then
		doTweenEffect('mirror', 'angle', 0, -10, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'angle', 0, -10, 8, 'cubeOut')
		doTweenEffect('Blur', 'amt', 4, 0, 16, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 2, 8, 'cubeOut')
	elseif curStep == 632 then
		doTweenEffect('mirror', 'angle', -10, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'angle', -10, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'cubeIn')
	elseif curStep == 640 then
		doTweenEffect('Glicht', 'GLITCH', 0.5, 0, 16, 'quintIn')
		doTweenEffect('zoomblur', 'focusPower', 5, 10, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 5, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 5, 16, 'cubeOut')
	elseif curStep == 656 then
		doTweenEffect('Bars', 'angle2', 30, 0, 12, 'cubeOut')
		doTweenEffect('Bars', 'effect', 0.6, 0, 16, 'sineOut')
		doTweenEffect('Bars', 'effect2', 0.5, 0, 16, 'smoothStepOut')
		doTweenEffect('mirrorHUD', 'zoom', 5, 1, 1, 'expoOut')
		doTweenEffect('mirror', 'zoom', 5, 1, 4, 'backOut')
		doTweenEffect('mirror', 'x', -2, 0, 16, 'smootherStepInOut')
		doTweenEffect('mirrorHUD', 'x', -2, 0, 16, 'smootherStepInOut')
		doTweenEffect('Bloom', 'brightness', -10, 0, 8, 'expoOut')
		doTweenEffect('Bloom', 'contrast', 5, 1, 24, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 24, 'cubeOut')
	elseif curStep == 672 then
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 32, 'circOut')
		doTweenEffect('mirror', 'zoom', 1, 1.3, 8, 'cubeOut')
		doTweenEffect('Bloom', 'brightness', 0, -1, 16, 'quadOut')
	elseif curStep == 680 then
		doTweenEffect('mirror', 'zoom', 1.3, 1, 8, 'cubeIn')
	elseif curStep == 686 then
		doTweenEffect('mirrorHUD', 'zoom', 0, 1, 1, 'expoOut')
	elseif curStep == 688 then
		doTweenEffect('Bloom', 'contrast', 4, 1, 8, 'circOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('Bloom', 'brightness', -1, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Grey', 'strength', 0, 1, 8, 'circOut')
	elseif curStep == 696 then
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Bloom', 'contrast', 4, 1, 8, 'circOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
		doTweenEffect('Grey', 'strength', 0, 0, 8, 'circOut')
	elseif curStep == 704 then
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Bloom', 'contrast', 4, 1, 8, 'circOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
	elseif curStep == 712 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeOut')
	elseif curStep == 720 then
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'quadOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'x', 2, 0, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeOut')
	elseif curStep == 728 then
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 736 then
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 744 then
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 752 then
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'quadOut')
		doTweenEffect('Glicht', 'GLITCH', 0.2, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 760 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 768 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 16, 'cubeIn')
	elseif curStep == 784 then
		doTweenEffect('Bloom', 'brightness', -2, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 24, 'circOut')
		doTweenEffect('mirror', 'xRange', 0.2, 0.1, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'xRange', 0.2, 0.1, 8, 'circOut')
		doTweenEffect('Bars', 'effect', 0.6, 0, 16, 'sineInOut')
		doTweenEffect('Grey', 'strength', 0, 1, 8, 'cubeInOut')
		doTweenEffect('Bars', 'angle2', 30, 0, 24, 'cubeOut')
		doTweenEffect('Bars', 'effect2', 0.3, 0, 24, 'cubeOut')
		doTweenEffect('mirrorHUD', 'yRange', 0.2, 0.1, 8, 'circOut')
		doTweenEffect('mirror', 'yRange', 0.2, 0.1, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'angleRange', 2, 0, 4, 'expoOut')
		doTweenEffect('mirror', 'angleRange', 2, 0, 4, 'expoOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 24, 'circOut')
	elseif curStep == 808 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeIn')
	elseif curStep == 816 then
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'circOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 8, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 8, 'cubeOut')
		doTweenEffect('mirror', 'y', -2, 0, 8, 'cubeOut')
		doTweenEffect('Grey', 'strength', 1, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeOut')
	elseif curStep == 848 then
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 16, 'cubeOut')
		doTweenEffect('PincushEffect', 'distort', 0.5, 0, 8, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 872 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeIn')
	elseif curStep == 880 then
		doTweenEffect('mirror', 'y', 2, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('Blur', 'amt', 5, 0, 8, 'circOut')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeOut')
	elseif curStep == 896 then
		doTweenEffect('zoomblur', 'focusPower', 0, 10, 16, 'cubeIn')
		doTweenEffect('mirror', 'x', 0, 0.5, 16, 'smoothStepInOut')
	elseif curStep == 912 then
		doTweenEffect('mirrorHUD', 'angleRange', 0, 5, 4, 'cubeInOut')
		doTweenEffect('mirror', 'angleRange', 0, 5, 4, 'cubeInOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 8, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 0, 0.2, 8, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('Bloom', 'contrast', 2, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirror', 'x', 0.5, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 2, 8, 'cubeOut')
	elseif curStep == 928 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1.5, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1.5, 16, 'cubeIn')
	elseif curStep == 936 then
		doTweenEffect('Blur', 'amt', 3, 0, 8, 'circOut')
	elseif curStep == 944 then
		doTweenEffect('PincushEffect', 'distort', 0.2, 0, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 2, 8, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 10, 0, 8, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirror', 'zoom', 1.5, 2, 8, 'cubeOut')
	elseif curStep == 960 then
		doTweenEffect('Blur', 'amt', 4, 0, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 16, 'quadOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 16, 'quadOut')
	elseif curStep == 976 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 984 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeOut')
	elseif curStep == 992 then
		doTweenEffect('PincushEffect', 'distort', 0, 0.2, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 16, 'cubeIn')
	elseif curStep == 1008 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('PincushEffect', 'distort', 0.4, 0, 8, 'circOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 1016 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'backOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'backOut')
	elseif curStep == 1024 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 16, 'cubeIn')
	elseif curStep == 1040 then
		doTweenEffect('mirrorHUD', 'angle', 0, 5, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'xRange', 0.1, 0.2, 4, 'cubeInOut')
		doTweenEffect('mirror', 'x', 0, 4, 16, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 3, 8, 'cubeOut')
		doTweenEffect('mirror', 'xRange', 0.1, 0.2, 4, 'cubeInOut')
		doTweenEffect('mirror', 'angle', 0, 5, 8, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 0.2, 0.5, 4, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 2, 3, 8, 'cubeOut')
	elseif curStep == 1048 then
		doTweenEffect('mirror', 'angle', 5, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'angle', 5, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'zoom', 3, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 3, 1, 8, 'cubeIn')
	elseif curStep == 1056 then
		doTweenEffect('mirror', 'x', 4, 0, 16, 'cubeOut')
		doTweenEffect('Blur', 'amt', 5, 0, 16, 'circOut')
		doTweenEffect('mirrorHUD', 'angle', 0, -5, 8, 'cubeOut')
		doTweenEffect('mirror', 'angle', 0, -5, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 2, 8, 'cubeOut')
	elseif curStep == 1064 then
		doTweenEffect('mirror', 'angle', -5, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'angle', -5, 0, 8, 'cubeIn')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'cubeIn')
	elseif curStep == 1072 then
		doTweenEffect('mirror', 'x', 0, -4, 16, 'cubeOut')
		doTweenEffect('Bars', 'effect', 0, 0.2, 16, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 4, 8, 'cubeOut')
	elseif curStep == 1080 then
		doTweenEffect('mirror', 'zoom', 4, 2, 8, 'cubeIn')
	elseif curStep == 1088 then
		doTweenEffect('Blur', 'amt', 5, 0, 16, 'circOut')
		doTweenEffect('Bars', 'effect', 0.2, 0, 16, 'circIn')
		doTweenEffect('mirror', 'zoom', 2, 1.5, 4, 'cubeOut')
	elseif curStep == 1092 then
		doTweenEffect('mirror', 'zoom', 1.5, 1, 4, 'cubeOut')
	elseif curStep == 1096 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 8, 'cubeIn')
	elseif curStep == 1104 then
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('mirror', 'x', -4, 0, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'cubeOut')
	elseif curStep == 1112 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 3, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 3, 8, 'cubeIn')
	elseif curStep == 1120 then
		doTweenEffect('mirror', 'y', 0, 4, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 3, 1, 16, 'cubeOut')
		doTweenEffect('Blur', 'amt', 5, 0, 16, 'circOut')
		doTweenEffect('mirror', 'zoom', 3, 1, 16, 'cubeOut')
	elseif curStep == 1136 then
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 16, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1, 2, 16, 'cubeIn')
	elseif curStep == 1152 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1.5, 4, 'cubeOut')
		doTweenEffect('Blur', 'amt', 5, 0, 16, 'circOut')
		doTweenEffect('mirror', 'zoom', 2, 1.5, 4, 'cubeOut')
	elseif curStep == 1156 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 2, 4, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1.5, 2, 4, 'cubeOut')
	elseif curStep == 1160 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 2, 1, 8, 'cubeIn')
	elseif curStep == 1168 then
		doTweenEffect('mirrorHUD', 'xRange', 0.2, 0, 16, 'sineOut')
		doTweenEffect('mirrorHUD', 'angleRange', 5, 0, 32, 'sineIn')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('Glicht', 'GLITCH', 0.5, 0.3, 12, 'circOut')
		doTweenEffect('mirror', 'y', 4, 0, 16, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirror', 'angleRange', 5, 0, 32, 'sineIn')
		doTweenEffect('mirror', 'xRange', 0.2, 0, 16, 'sineOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1176 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1184 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeOut')
	elseif curStep == 1192 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeIn')
	elseif curStep == 1200 then
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirrorHUD', 'angle', 10, 0, 8, 'circOut')
		doTweenEffect('mirror', 'angle', 10, 0, 8, 'circOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('Blur', 'amt', 5, 0, 16, 'circOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1232 then
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('zoomblur', 'focusPower', 11, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
	elseif curStep == 1240 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1248 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 1.5, 8, 'cubeOut')
	elseif curStep == 1256 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 1, 8, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 1, 8, 'cubeIn')
	elseif curStep == 1264 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'angle', -10, 0, 8, 'circOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirror', 'angle', -10, 0, 8, 'circOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1280 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1288 then
		doTweenEffect('mirrorHUD', 'zoom', 1, 2, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 1, 2, 8, 'cubeOut')
	elseif curStep == 1296 then
		doTweenEffect('mirrorHUD', 'zoom', 2, 1.5, 8, 'cubeOut')
		doTweenEffect('mirror', 'y', 0, 2, 16, 'circOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirror', 'zoom', 2, 1.5, 8, 'cubeOut')
	elseif curStep == 1316 then
		doTweenEffect('mirrorHUD', 'zoom', 1.5, 2, 12, 'cubeIn')
		doTweenEffect('mirror', 'zoom', 1.5, 2, 12, 'cubeIn')
	elseif curStep == 1328 then
		doTweenEffect('mirror', 'y', 2, 0, 16, 'circOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 2, 1, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 2, 1, 16, 'cubeOut')
	elseif curStep == 1344 then
		doTweenEffect('mirror', 'x', 0, 1, 8, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1352 then
		doTweenEffect('mirror', 'x', 1, 2, 8, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1360 then
		doTweenEffect('mirror', 'x', 2, 0, 8, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1376 then
		doTweenEffect('mirror', 'y', 0, 4, 16, 'cubeOut')
	elseif curStep == 1392 then
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 1, 16, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	elseif curStep == 1408 then
		doTweenEffect('mirror', 'y', 4, 0, 16, 'cubeOut')
	elseif curStep == 1424 then
		doTweenEffect('zoomblur', 'focusPower', 15, 0, 16, 'cubeOut')
		doTweenEffect('Bloom', 'contrast', 3, 0, 64, 'cubeOut')
		setActorAlpha(0.1, 'Rechessputo')
		tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * 16, 'cubeOut')
		doTweenEffect('Chrom', 'strength', 0.02, 0.004, 16, 'quadOut')
		doTweenEffect('mirrorHUD', 'zoom', 0.8, 1, 8, 'cubeOut')
		doTweenEffect('mirror', 'zoom', 0.8, 1, 8, 'cubeOut')
	end

end

function beatHit (curBeat)
	local gfSpeed = getProperty("", "gfSpeed") -- Beats of GF
	if curBeat % gfSpeed == 0 then
		if curBeat % (gfSpeed * 2) == 0 then
			setActorAngle(-20, "iconP1")
			tween("iconP1", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
			setActorAngle(20, "iconP2")                               -- P2 Icon inverted angle
			tween("iconP2", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
			tweenScaleY("iconP2", 0.9, stepCrochet * 0.001 * 3, "cubeOut",default)
			tweenScaleX("iconP2", 0.9, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleY("iconP1", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleX("iconP1", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
			else
            setActorAngle(20, "iconP1")
			tween("iconP1", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
            setActorAngle(-20, "iconP2")
			tween("iconP2", { angle = 0 }, stepCrochet * 0.001 * 3, "cubeOut") -- Returns to original position
			tweenScaleY("iconP1", 0.9, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleX("iconP1", 0.9, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleY("iconP2", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
			tweenScaleX("iconP2", 1.1, stepCrochet * 0.001 * 3, "cubeOut", default)
		end
	end
end

function endSong()
    
end

function playerTwoSing(data, time, type)
	if getHealth() - 0.02 * 0.2 > 0.2 then
		setHealth(getHealth() - 0.02 * 0.2)
	else
		setHealth(0.2)
	end
end

function playerTwoSingHeld()
	if getHealth() - 0.02 * 1.5 > 0.2 then
		setHealth(getHealth() - 0.02 * 1.5)
	else
		setHealth(0.2) 
	end
end
