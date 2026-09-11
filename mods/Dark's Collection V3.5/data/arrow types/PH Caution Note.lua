function createPost()
	createSound("bell","PH/fnf_loss_matt") --sounds
end

function create()
	
end

function playerOneSing(data, time, noteType) 
	
end

function playerOneMiss(data, time, noteType)
	if noteType == 'PH Caution Note' then
		playSound("bell",true)
		triggerEvent("Screen Shake", "", "0.1,0.025")
	end
end