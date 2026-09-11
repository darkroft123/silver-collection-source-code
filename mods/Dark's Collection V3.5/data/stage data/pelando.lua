local anims = {'LEFT', 'DOWN', 'UP', 'RIGHT'}

function playerOneSing(data, time, ntype)
    -- BF canta → Matt bloquea
    playCharacterAnimation('dad', 'block'..anims[getSingDirectionID(data)+1], true)
    setCharacterPreventDanceForAnim('dad', true)
end

function playerTwoSing(data, time, ntype)
    -- Matt canta → BF bloquea
    playCharacterAnimation('boyfriend', 'block'..anims[getSingDirectionID(data)+1], true)
    setCharacterPreventDanceForAnim('boyfriend', true)
end
