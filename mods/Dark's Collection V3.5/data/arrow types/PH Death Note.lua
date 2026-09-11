local frames = 0
local counter = 0 -- i didnt want to make this a global variable so we adding this here too
function createPost()
	createSound("zoinks","PH/fnf_loss_shaggy") --sounds
	createSound("burn","PH/burnSound") --sounds
	for i=0,getUnspawnNotes()-1 do
        if getUnspawnedNoteType(i) == "PH Death Note" then
            setUnspawnedNoteXOffset(i,-50000)
			setRenderedNoteAlpha(0.5, i)
		end
	end
end

function stepHit()
	if frames > 0 then
		setHealth(getHealth()-0.167) -- drain you
		frames = frames - 1

		if getHealth() <= 0.2*counter then
			playSound("zoinks",true)
			setHealth(0.2*counter)
		end
	end
end

function update()
	
end

function playerOneSing(data, time, noteType) 
	if noteType == 'PH Death Note' then
		frames = frames + 12
		playSound("burn",true)
		triggerEvent("Screen Shake", "", "0.1,0.025")
	end
end

function playerOneMiss(data, time, noteType) 
	if noteType == 'PH Punch' then
		counter = counter + 1
	end
end