local ang = {90, 0, 180, -90}

local strength = 0
local alp = 0
local counter = 0

function createPost()
	math.randomseed(os.time())
	initShader('glassblur', 'zoomblur')
    setCameraShader('hud', 'glassblur')
    setCameraShader('game', 'glassblur')
    setCustomShaderFloat('glassblur', 'focusPower', 0)

	


    makeSprite("glass","glasscrack",0,0,0.5) --sprites
	setObjectCamera("glass","hud")
    set('glass.alpha',alp)
	center("glass","xy")

	createSound("glass0","PH/glass0") --sounds
    createSound("glass1","PH/glass1")
	createSound("glass2","PH/glass2")
    createSound("glass3","PH/glass3")

	local noteCount = getUnspawnNotes()
    for i = 0,noteCount-1 do 
        local nt = getUnspawnedNoteNoteType(i)
        local st = getUnspawnedNoteStrumtime(i)
        if not getUnspawnedNoteSustainNote(i) then 
			if nt == 'Wiik2PunchBside' then 
				local d = getSingDirectionID(getUnspawnedNoteNoteData(i))
				setUnspawnedNoteAngle(i, ang[d+1])
			end
        end
		if nt == 'Wiik2PunchBside' then 
			setUnspawnedNoteSingAnimPrefix(i, 'dodge')
		end
    end
end

function playerOneSing(data, time, noteType)
	if noteType == 'Wiik2PunchBside' then
		playCharacterAnimation('boyfriend','dodge',true)
		setCharacterPreventDanceForAnim('boyfriend',true)
	end
end

function playerOneMiss(data, time, noteType) 
	if noteType == 'Wiik2PunchBside' then
		glass()
		strength = 10
		alp = 1
		
	end
end

function update(elapsed)
	strength = lerp(strength, 0, elapsed*3)
    setCustomShaderFloat('glassblur', 'focusPower', strength)
    alp = lerp(alp, 0, elapsed)
    set("glass.alpha",alp)

end

function glass()
	playSound("glass"..math.random(0,3),true)
	center("glass")
	set("glass.x",get("glass.x")+math.random(-400,400))
	set("glass.y",get("glass.y")+math.random(-100,100))
	set("glass.angle",math.random(0,360))
	triggerEvent("Screen Shake", "", "0.1,0.025")
end