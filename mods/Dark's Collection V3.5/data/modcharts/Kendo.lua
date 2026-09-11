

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

	initShader('bloom', 'BloomEffect')
	setCameraShader('game', 'bloom')
	setCameraShader('hud', 'bloom')
	setShaderProperty('bloom', 'contrast', 1.0)
	setShaderProperty('bloom', 'brightness', 0.0)
	setShaderProperty('bloom', 'effect', 15.0)
	setShaderProperty('bloom', 'strength', 0.0)

	initShader('grey', 'GreyscaleEffect')
	setCameraShader('game', 'grey')
	setCameraShader('hud', 'grey')
	setShaderProperty('grey', 'strength', 0.0)

	initShader('chrom', 'ChromAbEffect')
	setCameraShader('game', 'chrom')
	setCameraShader('hud', 'chrom')
	setShaderProperty('chrom', 'strength', 0.002)

	initShader('bars', 'bars')
	setCameraShader('game', 'bars')
	--setCameraShader('hud', 'bars')
	setShaderProperty('bars', 'effect', 0.1)
	setShaderProperty('bars', 'effect2', 0.5)
	setShaderProperty('bars', 'angle1', 0.0)
	setShaderProperty('bars', 'angle2', -30)

	makeSprite('SOYNEGRO', '', 0, 0, 1)
	setObjectCamera('SOYNEGRO', 'hud')
	makeGraphic('SOYNEGRO', 4000, 2000, 'BLACK')
	actorScreenCenter('SOYNEGRO')
	setActorAlpha(1, 'SOYNEGRO')
	setProperty("timeBar", "visible", "false")
	
end

function startSong()
	tweenActorProperty("SOYNEGRO", 'alpha', 0, stepCrochet * 0.001 * 16, "sineout")
	tweenShaderProperty("bars", 'effect', 0.51, stepCrochet * 0.001 * 16, "sineinout")
	tweenShaderProperty("bars", 'effect2', 0.0, stepCrochet * 0.001 * 8, "cubeout")
	tweenShaderProperty("bars", 'angle2', 0.0, stepCrochet * 0.001 * 16, "cubeout")
	tweenShaderProperty("mirror", 'zoom', 3, stepCrochet * 0.001 * 8, "cubein")
	tweenShaderProperty("mirror", 'angle', 360, stepCrochet * 0.001 * 16, "cubein")
end
local time = 0
local pene = 1.75
function update(elapsed)
	time = time + elapsed
	setShaderProperty('mirror', 'iTime', time)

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
	local section = math.floor(curStep / 16)
	if curStep == 16 then
		setShaderProperty('chrom', 'strength', 0.004)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 1, stepCrochet * 0.001 * 4, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 44 then
		tweenShaderProperty("mirror", 'zoom', 1.5, stepCrochet * 0.001 * 4, "cubein")
	elseif curStep == 48 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "elasticin")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "elasticout")
		tweenShaderProperty("grey", 'strength', 0, stepCrochet * 0.001 * 4, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 80 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "elasticout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 108 then
		tweenShaderProperty("mirror", 'zoom', 1.5, stepCrochet * 0.001 * 4, "cubein")
	elseif curStep == 112 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "elasticin")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "elasticout")
	elseif curStep == 136 then
		tweenShaderProperty("mirror", 'zoom', 2, stepCrochet * 0.001 * 8, "cubein")
	elseif curStep == 144 then
		setShaderProperty('chrom', 'strength', 0.004)
		setShaderProperty('mirror', 'angle', 10)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 152 then
		setShaderProperty('mirror', 'angle', -10)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 160 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 168 then
		zoom2beats("cubeout")
	elseif curStep == 176 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 184 then
		zoom2beats("cubeout")
	elseif curStep == 192 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 200 then
		zoom2beats("cubeout")
	elseif curStep == 208 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 216 then
		zoom2beats("cubeout")
	elseif curStep == 224 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 232 then
		zoom2beats("cubeout")
	elseif curStep == 240 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 248 then
		zoom2beats("cubeout")
	elseif curStep == 256 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		zoom2beats("cubeout")
	elseif curStep == 264 then
		tweenShaderProperty("mirror", 'angle', -5, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("mirror", 'zoom', 2, stepCrochet * 0.001 * 8, "cubein")
	elseif curStep == 272 then-- 17
		setShaderProperty('mirror', 'angle', -10)
		setShaderProperty('chrom', 'strength', 0.004)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'y', 1, stepCrochet * 0.001 * 6, "cubein")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 278 then
		tweenShaderProperty("mirror", 'y', 2, stepCrochet * 0.001 * 6, "cubein")
	elseif curStep == 284 then
		tweenShaderProperty("mirror", 'y', 3, stepCrochet * 0.001 * 6, "cubein")
	elseif curStep == 288 then 
		tweenShaderProperty("mirror", 'zoom', 2, stepCrochet * 0.001 * 16, "cubein")
		tweenShaderProperty("mirror", 'angle', 5, stepCrochet * 0.001 * 16, "cubein")
	elseif curStep == 304 then
		setShaderProperty('mirror', 'angle', 6)
		tweenShaderProperty("mirror", 'y', 2, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 308 then
		setShaderProperty('mirror', 'angle', 7)
		tweenShaderProperty("mirror", 'y', 1, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 312 then
		setShaderProperty('mirror', 'angle', 8)
		tweenShaderProperty("mirror", 'x', 1, stepCrochet * 0.001 * 4, "cubein")
	elseif curStep == 316 then
		setShaderProperty('mirror', 'angle', 9)
		tweenShaderProperty("mirror", 'y', 0, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 320 then
		setShaderProperty('mirror', 'angle', 10)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1.5, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 328 then
		setShaderProperty('mirror', 'angle', -10)
		setShaderProperty('mirror', 'x', -1)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 336 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 0.5, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 8, "elasticout")
	elseif curStep == 352 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'y', 0.5)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'y', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 360 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'y', -0.5)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'y', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 368 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'x', -0.5)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 384 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'x', -0.5)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 392 then
		tweenShaderProperty("mirror", 'zoom', 2, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("grey", 'strength', 1, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("bars", 'effect', 0.55, stepCrochet * 0.001 * 8, "cubein")
	elseif curStep == 400 then
		setShaderProperty('chrom', 'strength', 0.006)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeout")
		setShaderProperty('mirror', 'xRange', 0.1)
		setShaderProperty('mirror', 'yRange', 0.1)
		setShaderProperty('bloom', 'brightness', -0.1)
		bloomBurst(2, 16, "sineout")
		tweenShaderProperty("mirror", 'x', -0.5, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 460 then
		tweenShaderProperty("mirror", 'x', 0.5, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 496 then
		tweenShaderProperty("mirror", 'x', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angleRange', 0.5, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 528 then
		setShaderProperty('chrom', 'strength', 0.006)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 1.0, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("mirror", 'yRange', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 640 then
		tweenShaderProperty("mirror", 'zoom', 4, stepCrochet * 0.001 * 16, "cubein")
		tweenShaderProperty("mirror", 'xRange', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angleRange', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bloom", 'brightness', 0.0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 648 then
		tweenShaderProperty("mirror", 'angle', 360, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.55, stepCrochet * 0.001 * 8, "cubein")
	elseif curStep == 656 then --41
		setShaderProperty('chrom', 'strength', 0.007)
		setShaderProperty('mirror', 'warp', -0.2) 
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 8, "cubeout")
		tweenActorProperty("boyfriend", 'alpha', 0, stepCrochet * 0.001 * 1, "expoin")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 672 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 1.0, stepCrochet * 0.001 * 16, "sineinout")
	elseif curStep == 688 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 0.0, stepCrochet * 0.001 * 16, "sineinout")
	elseif curStep == 704 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 1.0, stepCrochet * 0.001 * 16, "sineinout")
	elseif curStep == 712 then 
		tweenShaderProperty("bars", 'effect', 0.55, stepCrochet * 0.001 * 8, "cubein")
	elseif curStep == 720 then
		setShaderProperty('chrom', 'strength', 0.007)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 8, "cubeout")
		tweenActorProperty("dad", 'alpha', 0, stepCrochet * 0.001 * 1, "expoin")
		tweenActorProperty("boyfriend", 'alpha', 1, stepCrochet * 0.001 * 1, "expoin")
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 0.0, stepCrochet * 0.001 * 16, "sineinout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 736 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 1.0, stepCrochet * 0.001 * 16, "sineinout")
	elseif curStep == 752 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 0.0, stepCrochet * 0.001 * 16, "sineinout")
	elseif curStep == 768 then
		setShaderProperty('mirror', 'angle', -5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("grey", 'strength', 1.0, stepCrochet * 0.001 * 16, "sineinout")
	elseif curStep == 776 then
		tweenShaderProperty("bars", 'effect', 0.55, stepCrochet * 0.001 * 8, "cubein")
	elseif curStep == 784 then
		setShaderProperty('bars', 'effect2', 0.5)
		setShaderProperty('bars', 'angle2', -30)
		setShaderProperty('chrom', 'strength', 0.008)
		setShaderProperty('mirror', 'warp', 0)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect2', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'angle2', 0.0, stepCrochet * 0.001 * 16, "cubeout")
		tweenActorProperty("dad", 'alpha', 1, stepCrochet * 0.001 * 1, "expoin")
		tweenShaderProperty("grey", 'strength', 0.0, stepCrochet * 0.001 * 1, "sineinout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 812 then
		tweenShaderProperty("mirror", 'zoom', 1.2, stepCrochet * 0.001 * 4, "cubein")
	elseif curStep == 816 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "elasticin")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "elasticout")
	elseif curStep == 848 then
		setShaderProperty('mirror', 'angle', 5)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "elasticout")
	elseif curStep == 876 then
		tweenShaderProperty("mirror", 'zoom', 1.2, stepCrochet * 0.001 * 4, "cubein")
	elseif curStep == 880 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "elasticin")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "elasticout")
	elseif curStep == 904 then
		tweenShaderProperty("mirror", 'zoom', 2, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("bars", 'effect', 0.53, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 908 then
		tweenShaderProperty("mirror", 'angle', -10, stepCrochet * 0.001 * 4, "cubein")
	elseif curStep == 912 then
		setShaderProperty('chrom', 'strength', 0.008)
		setShaderProperty('mirror', 'warp', -0.05)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.2, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angleRange', 3, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("mirror", 'x', -0.5, stepCrochet * 0.001 * 4, "cubein")
		setShaderProperty('bloom', 'brightness', -0.05)
		bloomBurst(2, 16, "sineout")
	elseif curStep == 944 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 976 then
		setShaderProperty('chrom', 'strength', 0.008)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'angle', 10)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0.5, stepCrochet * 0.001 * 4, "cubein")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1008 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1040 then
		setShaderProperty('chrom', 'strength', 0.008)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'angle', -10)
		tweenShaderProperty("mirror", 'zoom', 1.5, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bloom", 'brightness', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0.0, stepCrochet * 0.001 * 4, "cubein")
		tweenShaderProperty("mirror", 'yRange', 0.1, stepCrochet * 0.001 * 8, "cubein")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1056 then
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 16, "backout")
	elseif curStep == 1088 then
		tweenShaderProperty("mirror", 'zoom', 0.95, stepCrochet * 0.001 * 16, "cubeout")
		tweenShaderProperty("mirror", 'y', -1.0, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("bloom", 'brightness', -0.1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1092 then
		tweenShaderProperty("mirror", 'y', -2.0, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1096 then
		tweenShaderProperty("mirror", 'y', -1.0, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1100 then
		tweenShaderProperty("mirror", 'y', -2.0, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1104 then
		setShaderProperty('chrom', 'strength', 0.008)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'angle', 10)
		setShaderProperty('mirror', 'x', -1)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0.0, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("bloom", 'brightness', 0, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1120 then
		setShaderProperty('mirror', 'angle', 10)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1136 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1152 then
		tweenShaderProperty("mirror", 'x', 1, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("bloom", 'brightness', -0.1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1156 then
		tweenShaderProperty("mirror", 'x', 2, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1160 then
		tweenShaderProperty("mirror", 'y', -1, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1164 then
		tweenShaderProperty("mirror", 'y', 0, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.53, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1168 then --73
		setShaderProperty('chrom', 'strength', 0.008)
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("chrom", 'strength', 0.002, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'yRange', 0.0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bloom", 'brightness', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angleRange', 0, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1200 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'y', -1)
		tweenShaderProperty("grey", 'strength', 1, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("mirror", 'y', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1232 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'y', 1)
		tweenShaderProperty("grey", 'strength', 0, stepCrochet * 0.001 * 4, "cubeout")
		tweenShaderProperty("mirror", 'y', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1288 then
		tweenShaderProperty("mirror", 'zoom', 2, stepCrochet * 0.001 * 8, "cubein")
		tweenShaderProperty("mirror", 'angle', -10, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1296 then
		setShaderProperty('mirror', 'zoom', 0.9)
		setShaderProperty('mirror', 'angle', -12)
		setShaderProperty('bars', 'effect', 0.15)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'yRange', 0.05, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bloom", 'brightness', -0.1, stepCrochet * 0.001 * 8, "cubeout")
		bloomBurst(2, 16, "sineout")
	elseif curStep == 1328 then
		tweenShaderProperty("mirror", 'zoom', 1.2, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1332 then
		tweenShaderProperty("mirror", 'zoom', 1.4, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1336 then
		setShaderProperty('mirror', 'x', 0.5)
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1340 then
		tweenShaderProperty("mirror", 'zoom', 1.6, stepCrochet * 0.001 * 4, "cubeout")
	elseif curStep == 1344 then
		setShaderProperty('mirror', 'x', -0.5)
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1.3, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1352 then
		setShaderProperty('mirror', 'x', 0.5)
		tweenShaderProperty("mirror", 'x', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1359 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1376 then
		setShaderProperty('mirror', 'angle', 10)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1384 then
		setShaderProperty('mirror', 'angle', -10)
		tweenShaderProperty("mirror", 'angle', 0, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1408 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1412 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
	elseif curStep == 1424 then
		setShaderProperty('mirror', 'zoom', 0.9)
		tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bloom", 'brightness', 0, stepCrochet * 0.001 * 8, "cubeout")
		tweenShaderProperty("bars", 'effect', 0.53, stepCrochet * 0.001 * 32 * 1.5, "sineinout")
		bloomBurst(2, 16, "sineout")
	end

	if (section >= 25 and section < 40) then
		if curStep % 4 == 0 then
			zoom1beats("cubeout")
		end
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

function bloomBurst(s, t, ease)
	setActorAlpha(0.1, 'Rechessputo')
	tweenActorProperty("Rechessputo", 'alpha', 0.01, stepCrochet * 0.001 * t, ease)
	setShaderProperty('bloom', 'contrast', s)
	tweenShaderProperty('bloom', 'contrast', 1, stepCrochet * 0.001 * t, ease)
end

function zoom2beats(ease)
	setShaderProperty('mirror', 'zoom', 0.97)
	tweenShaderProperty("mirror", 'zoom', 1, crochet * 0.001 * 2, ease)
end

function zoom1beats(ease)
	setShaderProperty('mirror', 'warp', -0.1)
	tweenShaderProperty("mirror", 'warp', 0, stepCrochet * 0.001 * 4, ease)
	setShaderProperty('mirror', 'zoom', 0.97)
	tweenShaderProperty("mirror", 'zoom', 1, stepCrochet * 0.001 * 4, ease)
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
