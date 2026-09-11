local mattX, mattY = 0, 0
local shaggyX, shaggyY = 0, 0

local mattActor = nil
local shaggyActor = nil

function createPost()
    if songLower == 'd3fect' and difficulty == "HARD" then
        
        if exists('dadCharacter1') then
            mattActor = 'dadCharacter1'
            shaggyActor = 'dadCharacter0'
        else
            mattActor = 'dad'
            shaggyActor = nil
        end

        mattX, mattY = getActorX(mattActor), getActorY(mattActor)
        if shaggyActor then
            shaggyX, shaggyY = getActorX(shaggyActor), getActorY(shaggyActor)
        end
    end
end

function update(elapsed)
    if songLower == 'd3fect' and difficulty == "HARD" then
        local songSine = songPos * 0.002
        local xAmp, yAmp = 0.3, 0.3

        local curMattX, curMattY = getActorX(mattActor), getActorY(mattActor)
        setActorX(curMattX - math.cos(songSine) * xAmp, mattActor)
        setActorY(curMattY + math.sin(songSine) * yAmp, mattActor)

        if shaggyActor then
            local curShaggyX, curShaggyY = getActorX(shaggyActor), getActorY(shaggyActor)
            setActorX(curShaggyX - math.cos(songSine) * xAmp, shaggyActor)
            setActorY(curShaggyY - math.sin(songSine) * yAmp, shaggyActor)
        end
    end
end
