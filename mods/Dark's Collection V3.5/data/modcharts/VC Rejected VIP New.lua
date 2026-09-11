local drainAmount = 0.003
local drainMultiplier = 1.0

function applyDrain()
    local hp = getHealth()
    local drain = drainAmount * drainMultiplier

    if hp - drain > 0 then
        setHealth(hp - drain)
    else
        setHealth(0.001)
    end
end

function playerTwoSing()
    applyDrain()
end

function playerTwoSingHeld()
    applyDrain()
end
function stepHit(step)

    if curStep == 14 then
        drainMultiplier = 2 -- asi aumentas 1 default 0 no quita nada y asi xd
    end

    
end