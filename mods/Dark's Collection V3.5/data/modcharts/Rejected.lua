


function createShaders()
	
	
	 initShader('vignette', 'vignette')
		setCameraShader('game', 'vignette')
		 setShaderProperty('vignette', 'strength', 15)
		setShaderProperty('vignette', 'size', 0.5)

			initShader('bloom', 'BloomEffect')
		setCameraShader('game', 'bloom')

		setShaderProperty('bloom', 'contrast', 1.65)
		setShaderProperty('bloom', 'strength', 0.18)
		setShaderProperty('bloom', 'effect',15)

	if difficulty == "HELL" then
		 initShader('coloreffect', 'coloreffect')
		setCameraShader('game', 'coloreffect')
		setShaderProperty('coloreffect', 'money', 0.7)
	end
	
    initShader('greyscale', 'GreyscaleEffect')
    setCameraShader('game', 'greyscale')
    setCameraShader('hud', 'greyscale')
    setShaderProperty('greyscale', 'strength', 0)

    initShader('barrel', 'BarrelBlurEffect')
	setCameraShader('game', 'barrel')
	--if modcharts then 
		setCameraShader('hud', 'barrel')
	--end
	setShaderProperty('barrel', 'zoom', 1.0)
	setShaderProperty('barrel', 'barrel', 0.0)
    --setShaderProperty('barrel', 'angle', 720.0)
	makeSprite('barrelOffset', '', 0, 0) --so i can tween while still having the perlin stuff
	setActorAlpha(0, 'barrelOffset')

	makeSprite('barrelShit', '', 0, 0)
	setActorAlpha(0, 'barrelShit')

    initShader('blur', 'BlurEffect')
    setCameraShader('game', 'blur')
	--if modcharts then 
		setCameraShader('hud', 'blur')
	--end
   
    setShaderProperty('blur', 'strength', 0)
end
local perlinX = 0
local perlinY = 0
local perlinZ = 0

local perlinSpeed = 0.2

local perlinXRange = 0.12
local perlinYRange = 0.12
local perlinZRange = 10
local blur = 0


local count = 0
local countTime = 0
function update(elapsed)

    perlinX = perlinX + elapsed*math.random()*perlinSpeed
	perlinY = perlinY + elapsed*math.random()*perlinSpeed
	perlinZ = perlinZ + elapsed*math.random()*perlinSpeed
    --local noiseX = perlin.noise(perlinX, 0, 0)
	--trace(perlin(perlinX, 0, 0)*0.1)
    setShaderProperty('barrel', 'x', ((-0.5 + perlin(perlinX, 0, 0))*perlinXRange)+getActorX('barrelOffset'))
	setShaderProperty('barrel', 'y', ((-0.5 + perlin(0, perlinY, 0))*perlinYRange)+getActorY('barrelOffset'))
	setShaderProperty('barrel', 'angle', ((-0.5 + perlin(0, 0, perlinZ))*perlinZRange)+getActorAngle('barrelOffset'))

    blur = lerp(blur, 0, elapsed*6)
    setShaderProperty('blur', 'strength', blur*0.65)

	setActorX(lerp(getActorX('barrelShit'), 0, elapsed*6),'barrelShit')
    setShaderProperty('barrel', 'barrel', getActorX('barrelShit'))

	local currentBeat = (songPos / 1000)*(bpm/60)

	local section = math.floor(curStep/16)
	if section ~= 80 and not (section >= 97 and section < 123) and section < 139 then 
		    setShaderProperty('vignette', 'size', 0.6+ math.sin(currentBeat)*0.4)
		
	end
end



function createPost()



    createShaders()
	
end

local trailCount = 0
local lastNoteTime = 0
function playerTwoSing(data, time, type)
    if getHealth() - 0.008 > 0.25 then
        setHealth(getHealth() - 0.02)
    else
        setHealth(0.1)
    end
	--if modcharts then  
		triggerEvent('Screen Shake','0.1,0.005','0.1,0.005')
	
   
	setActorAngle(math.random()*2, 'barrelOffset')
    blur = blur + 0.6

	if time-lastNoteTime < stepCrochet then 
        destroySprite('trail'..trailCount)
        makeSpriteCopy('trail'..trailCount, 'dad')
        tweenFadeOut('trail'..trailCount, 0, stepCrochet*0.001*8)
        setActorLayer('trail'..trailCount, getActorLayer('dad')-1)
        trailCount = trailCount + 1
        if trailCount >= 50 then 
            trailCount = 0
        end
	end
    lastNoteTime = time
end

function stepHit()


    if curStep == 768 or curStep == 768+128 then 
       
		perlinZRange = 20
		perlinSpeed = 0.6
    end
    if curStep == 1024 then 
      
		perlinSpeed = 0.2
    end


	if curStep == 1296 or curStep == 1296+128 then 
        
		perlinZRange = 25
		perlinSpeed = 0.7
    end
	if curStep == 1552 then 
      
		perlinSpeed = 0.2
	end


	--intro beats
	if curStep == 128 or curStep == 146 or curStep == 148 or curStep == 160 or curStep == 178 or curStep == 180 or curStep == 188 or curStep == 192 or curStep == 198 or curStep == 204 or curStep == 208 or curStep == 214 or curStep == 220 or curStep == 222 or curStep == 224 or curStep == 228 or curStep == 232 or curStep == 236 or curStep == 237 or curStep == 238 or curStep == 240 or curStep == 242 or curStep == 244 or curStep == 246 or curStep == 248 then 
		tweenActorProperty('camGame', 'zoom', getCamZoom()+0.1, stepCrochet*0.001*2, 'cubeOut')
		--if modcharts then 
			tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.015, stepCrochet*0.001*2, 'cubeOut')
		--end
		
	end

	--if modcharts then 
		if curStep == 248 then 
			tweenActorProperty('camHUD', 'alpha', 0.5, stepCrochet*0.001*2, 'cubeOut')
		elseif curStep == 248+2 then 
			tweenActorProperty('camHUD', 'alpha', 0.8, stepCrochet*0.001*2, 'cubeOut')
		elseif curStep == 248+4 then 
			tweenActorProperty('camHUD', 'alpha', 0.4, stepCrochet*0.001*2, 'cubeOut')
		elseif curStep == 248+6 then 
			tweenActorProperty('camHUD', 'alpha', 0.1, stepCrochet*0.001*2, 'cubeOut')
		elseif curStep == 248+8 then 
			tweenActorProperty('camHUD', 'alpha', 1, stepCrochet*0.001*2, 'cubeIn')
		end
	--end

	local section = math.floor(curStep/16)

	if (section >= 16 and section < 47) or (section >= 64 and section < 71) then 
		if curStep % 16 == 0 or curStep % 16 == 6 or curStep % 16 == 10 then 
			tweenActorProperty('camGame', 'zoom', getCamZoom()+0.06, stepCrochet*0.001*2, 'cubeOut')
			--if modcharts then 
			tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.01, stepCrochet*0.001*2, 'cubeOut')
			--end
		end
		if curStep % 16 == 4 or curStep % 16 == 12 or curStep % 32 == 18 or curStep % 32 == 30 then 
			triggerEvent("add camera zoom", 0.05, 0.05)
		end
	end
	if section == 47 or section == 71 then --build ups
		if curStep % 4 == 0 then 
			tweenActorProperty('camGame', 'zoom', getCamZoom()+0.06, stepCrochet*0.001*2, 'cubeOut')
			--if modcharts then 
			tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.01, stepCrochet*0.001*2, 'cubeOut')
			--end
		end
		if curStep % 16 == 10 or curStep % 16 == 11 or curStep % 16 == 14 then 
			triggerEvent("add camera zoom", 0.05, 0.05)
		end
	end


	if (section >= 48 and section < 64) or (section >= 81 and section < 97) or (section >= 123 and section < 139) then --"spam" sections 
		if curStep % 16 == 0 or curStep % 16 == 4 or curStep % 16 == 8 or curStep % 16 == 11 or curStep % 16 == 14 then 
			tweenActorProperty('camGame', 'zoom', getCamZoom()+0.1, stepCrochet*0.001*2, 'cubeOut')
			--if modcharts then 
			tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.015, stepCrochet*0.001*2, 'cubeOut')
			--end
			tweenActorProperty('barrelShit', 'x', getActorX('barrelShit')+0.08, stepCrochet*0.001*2, 'cubeOut')			
		end
	end

	if (section >= 72 and section < 78) then 
		if curStep % 16 == 0 or curStep % 16 == 6 or curStep % 32 == 10 or curStep % 32 == 30 or curStep % 32 == 28 then 
			tweenActorProperty('camGame', 'zoom', getCamZoom()+0.1, stepCrochet*0.001*2, 'cubeOut')
			--if modcharts then 
			tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.01, stepCrochet*0.001*2, 'cubeOut')
			--end
		end
	end
	if section == 78 then 
		if curStep % 4 == 0 or curStep % 16 == 14 then 
			tweenActorProperty('camGame', 'zoom', getCamZoom()+0.07, stepCrochet*0.001*2, 'cubeOut')
			--if modcharts then 
				tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.01, stepCrochet*0.001*2, 'cubeOut')
			--	end
		end
	end
	if section == 79 then 
		if curStep % 2 == 0 or curStep % 16 == 7 or curStep % 16 == 15 or curStep % 16 == 13 then 
			tweenActorProperty('camGame', 'zoom', getCamZoom()+0.04, stepCrochet*0.001*2, 'cubeOut')
		--	if modcharts then 
				tweenActorProperty('camHUD', 'zoom', getHudZoom()+0.006, stepCrochet*0.001*2, 'cubeOut')
			--	end
		end
	end


	if curStep == 1680 then 
		perlinSpeed = 1
		perlinZRange = 30
	elseif curStep == 1744 then 
		
		perlinZRange = 10
		perlinSpeed = 0.4
	
	end





	if curStep == 1968 or curStep == 1968+128 then 
	
		perlinZRange = 25
		perlinSpeed = 0.7
    end

	if curStep == 2208+4 then 
		tweenShaderProperty('barrel', 'zoom', 1.5, stepCrochet*0.001*4, 'cubeOut')
	end
	if curStep == 2208+12 then 
		tweenShaderProperty('barrel', 'zoom', 1, stepCrochet*0.001*4, 'cubeOut')
	end
	if curStep == 2224 then 
		perlinZRange = 10
		perlinSpeed = 0.2
	elseif curStep == 2352 then 
		tweenShaderProperty('greyscale', 'strength', 1, stepCrochet*0.001*128, 'cubeOut')
	end

	if curStep == 2464 then 
			tweenShaderProperty('vignette', 'strength', 1, stepCrochet*0.001*4, 'cubeOut')
		makeSprite('black', '', 0, 0, 1)
		setObjectCamera('black', 'hud')
		makeGraphic('black', 4000, 2000, '0xFF000000')
		actorScreenCenter('black')
		setActorAlpha(0, 'black')
		tweenActorProperty('black', 'alpha', 1, stepCrochet*0.001*16, 'quadIn')
	end
end