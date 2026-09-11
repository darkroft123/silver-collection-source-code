local anims = {'LEFT', 'DOWN', 'UP', 'RIGHT'}

local pushAmount = 5
local pushLimit = 200
local currentPush = 0

local trailCount = 0
local trailLimit = 100

local defaultDadX = 0
local defaultBFX = 0
local startedPos = false

local doMattEchoTrail = true
local doBFEchoTrail = true
local scriptEnabled = false
local disableRanged = false

local bfPunchOffsets = {200,220,100,150}
local mattPunchOffsets = {190,250,110,140}

local songList = {
    'edgelord',
    'king hit vip',
    'tko vip'
}

function createPost()
    for i = 1, #songList do
        if songLower == songList[i] then
            scriptEnabled = true
            break
        end
    end

    if not scriptEnabled then
        return
    end

    defaultDadX = getActorX('dad')
    defaultBFX = getActorX('boyfriend')
    startedPos = true
end

function makeTrail(actor)
    if not scriptEnabled then
        return
    end

    local tag = 'trail'..trailCount
    makeSpriteCopy(tag, actor)
    setActorX(getActorX(actor) - 20, tag)
    setActorY(getActorY(actor) - 20, tag)
    setActorColor(tag, 180, 0, 255)
    setBlendMode(tag, 'add')
    tweenFadeOut(tag, 0, stepCrochet * 0.001 * 16, 'trailFinish')
    setActorLayer(tag, getActorLayer(actor) - 1)

    trailCount = trailCount + 1
    if trailCount >= trailLimit then
        trailCount = 0
    end
end

function makeRangedPunch(fromDad, data)
    if not scriptEnabled or disableRanged then
        return
    end

    local dist = math.abs((getActorX('dad') + getActorWidth('dad')) - getActorX('boyfriend'))
    local rangeSpr = 'LongMatt'

    if dist < 120 then
        return
    elseif dist < 700 then
        rangeSpr = 'MidMatt'
    end

    if fromDad then
        destroySprite('bfPunch'..data)
        makeSprite('bfPunch'..data, 'punches/'..rangeSpr, 0, 0, 1)
        setActorFlipX(true, 'bfPunch'..data)
        setActorX(getActorX('dad') + getActorWidth('dad') - 230 - 50, 'bfPunch'..data)
        setActorY(getActorY('boyfriend') + bfPunchOffsets[getSingDirectionID(data) + 1], 'bfPunch'..data)
        tweenFadeIn('bfPunch'..data, 0, stepCrochet / 500)
        setActorLayer('bfPunch'..data, getActorLayer('dad') + 2)
    else
        destroySprite('dadPunch'..data)
        makeSprite('dadPunch'..data, 'punches/'..rangeSpr, 0, 0, 1)
        setActorX(getActorX('boyfriend') - getActorWidth('dadPunch'..data) + 200 - 50, 'dadPunch'..data)
        setActorY(getActorY('dad') + mattPunchOffsets[getSingDirectionID(data) + 1], 'dadPunch'..data)
        tweenFadeIn('dadPunch'..data, 0, stepCrochet / 500)
        setActorLayer('dadPunch'..data, getActorLayer('boyfriend') + 2)
    end
end

function playerOneSing(data, time, ntype)
    if not scriptEnabled then
        return
    end

    playCharacterAnimation('dad', 'block'..anims[getSingDirectionID(data) + 1], true)
    setCharacterPreventDanceForAnim('dad', true)

    if not startedPos then
        defaultDadX = getActorX('dad')
        defaultBFX = getActorX('boyfriend')
        startedPos = true
    end

    currentPush = currentPush - pushAmount
    if currentPush < -pushLimit then
        currentPush = -pushLimit
    end

    setActorX(defaultDadX + currentPush, 'dad')
    setActorX(defaultBFX + currentPush, 'boyfriend')

    if doMattEchoTrail then
        makeTrail('dad')
    end

    makeRangedPunch(true, data)
end

function playerTwoSing(data, time, ntype)
    if not scriptEnabled then
        return
    end

    playCharacterAnimation('boyfriend', 'block'..anims[getSingDirectionID(data) + 1], true)
    setCharacterPreventDanceForAnim('boyfriend', true)

    if not startedPos then
        defaultDadX = getActorX('dad')
        defaultBFX = getActorX('boyfriend')
        startedPos = true
    end

    currentPush = currentPush + pushAmount
    if currentPush > pushLimit then
        currentPush = pushLimit
    end

    setActorX(defaultDadX + currentPush, 'dad')
    setActorX(defaultBFX + currentPush, 'boyfriend')

    if doBFEchoTrail then
        makeTrail('boyfriend')
    end

    makeRangedPunch(false, data)
end

function onEvent(name, value1, value2)
    if not scriptEnabled then
        return
    end

    name = string.lower(name)

    if name == 'toggle matt echo trail' then
        doMattEchoTrail = not doMattEchoTrail
    elseif name == 'toggle bf echo trail' then
        doBFEchoTrail = not doBFEchoTrail
    elseif name == 'toggle ranged punches' then
        disableRanged = not disableRanged
    end
end

function beatHit()
    if not scriptEnabled then
        return
    end

    for i = 0, trailLimit do
        local tag = 'trail'..i
        if getActorHeight(tag) ~= 0 and getActorAlpha(tag) <= 0 then
            destroySprite(tag)
        end
    end
end