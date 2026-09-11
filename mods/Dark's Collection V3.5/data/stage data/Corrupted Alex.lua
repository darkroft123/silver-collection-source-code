time = 0
baseY = 0
speedMul = 1
targetMul = 1

function createPost()
    baseY = getActorY("undefinedSprite2")
end

function update(elapsed)
    time = time + elapsed
    speedMul = speedMul + (targetMul - speedMul) * math.min(elapsed * 5, 1)

    local bpm = get("curBpm") or 120
    local speed = (bpm / 200) * speedMul
    local offset = math.sin(time * speed) * 100

    setActorY(baseY + offset, "undefinedSprite2")
end

function playerOneSing(data, songPos, type, strumTime, char)
    randomSpeed()
end

function playerTwoSing(data, songPos, type, strumTime, char)
    randomSpeed()
end
function randomSpeed()
    targetMul = math.random(100, 105) / 100
end