time = 0


nextPulse = 64 + math.random(-6, 6)
pulseTime = 0
pulseDur = 2
pulsing = false

rocks = {}
rockBasePos = {}
rockOffsets = {}
rockSpeed = 2
rockAmplitude = 0.0002
rockAngleAmplitude = 1

function createPost()
 

    for i=4,10 do
        if i ~= 7 then
            local spriteName = "undefinedSprite"..i
            table.insert(rocks, spriteName)
            rockBasePos[spriteName] = {
                x = get(spriteName..".x"),
                y = get(spriteName..".y"),
                angle = get(spriteName..".angle") or 0
            }
            rockOffsets[spriteName] = { 
                x = math.random() * math.pi * 2, 
                y = math.random() * math.pi * 2, 
                a = math.random() * math.pi * 2
            }
        end
    end
end

function update(elapsed)
    time = time + elapsed
   
    for i,spriteName in ipairs(rocks) do
        local offset = rockOffsets[spriteName]
        local base = rockBasePos[spriteName]

        local x = base.x + math.sin(time * rockSpeed + offset.x) * rockAmplitude
        local y = base.y + math.cos(time * rockSpeed + offset.y) * rockAmplitude
        local angle = base.angle + math.sin(time * rockSpeed + offset.a) * rockAngleAmplitude

        set(spriteName..".x", x)
        set(spriteName..".y", y)
        set(spriteName..".angle", angle)
    end
end
