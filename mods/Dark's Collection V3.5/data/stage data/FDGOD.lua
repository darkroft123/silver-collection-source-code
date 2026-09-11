local rockY = 0

local mattBaseX, mattBaseY = 0, 0
local shaggyBaseX, shaggyBaseY = 0, 0

function createPost()
    setProperty('', 'centerCamera', true)

    rockY = getActorY('undefinedSprite0')

    mattBaseX = getActorX('dadCharacter1')
    mattBaseY = getActorY('dadCharacter1')

    shaggyBaseX = getActorX('dadCharacter0')
    shaggyBaseY = getActorY('dadCharacter0')
end

function update(elapsed)
    local t = songPos * 0.002
    local range = 20

    setActorY(rockY + 50 * math.sin(songPos * 0.003), 'undefinedSprite0')
    setActorY(rockY + 50 * math.sin(songPos * 0.001), 'undefinedSprite1')

    setActorX(mattBaseX + math.sin(t) * range, 'dadCharacter1')
    setActorY(mattBaseY + math.sin(t * 2) * range, 'dadCharacter1')

    setActorX(shaggyBaseX + math.sin(t + math.pi) * range, 'dadCharacter0')
    setActorY(shaggyBaseY + math.sin(t * 2 + math.pi) * range, 'dadCharacter0')
end
