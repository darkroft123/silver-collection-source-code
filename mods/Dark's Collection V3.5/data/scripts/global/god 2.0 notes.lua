local number = 0
local damage = 0.035
local kiblastmiss = 0
local crackalpha = 0
local stupidhealth = 1
local missmirror = 0
local dascroll = math.random(1,5)
local created = false

function createPost()
    if created then return end
    created = true
    makeSprite('crack','crack',0,0)
    setObjectCamera('crack','hud')
    set('crack.alpha',0)
    initShader('mirrormiss','MirrorRepeatEffect')
    setCameraShader('hud','mirrormiss')
    setShaderProperty('mirrormiss','zoom',1)
    for i,s in pairs({'blast','slash1','slash2','burst','powerup','punch1','punch2'}) do
        createSound(s,s)
    end
end

function start()
    poisonStrength = 20
    poison1 = 0
end

function playerOneMiss(data,songPos,type,strumTime,char)
    if type=='default' then return end
    createPost()
    if type=='kiblast' then
        kiblastmiss = kiblastmiss+1
        stupidhealth = stupidhealth - damage*kiblastmiss
        set('health',stupidhealth)
        playSound('blast',true)
    elseif type=='aura' then
        playSound(math.random(1,2)==1 and 'burst' or 'powerup',true)
        triggerEvent('Screen Shake','0.2,0.005','0.2,0.005')
        triggerEvent('camera flash',math.random(1,2)==1 and 'purple' or 'pink','0.2')
    elseif type=='New sword' then
        playSound('slash'..math.random(1,2),true)
        triggerEvent('camera flash',math.random(1,2)==1 and 'red' or 'black','0.2')
    elseif type=='glove' then
        number = number+1
        crackalpha = 0.2*number
        playSound('punch'..math.random(1,2),true)
    end
end

function playerOneSing(data,songPos,type,strumTime,char)
    if type=='default' then return end
    createPost()
    if type=='glove' then
        playSound('punch'..math.random(1,2),true)
        triggerEvent('camera flash',math.random(1,2)==1 and 'yellow' or 'white','0.2')
    elseif type=='kiblast' then
        playSound('blast',true)
        triggerEvent('camera flash',math.random(1,2)==1 and 'cyan' or 'white','0.2')
    elseif type=='aura' then
        triggerEvent('change scroll speed',tostring(dascroll),'0.5')
        playSound(math.random(1,2)==1 and 'burst' or 'powerup',true)
        triggerEvent('Screen Shake','0.2,0.005','0.2,0.005')
        triggerEvent('camera flash',math.random(1,2)==1 and 'purple' or 'pink','0.2')
    elseif type=='New sword' then
        missmirror = missmirror+1
        setShaderProperty('mirrormiss','zoom',missmirror)
        playSound('slash'..math.random(1,2),true)
        triggerEvent('camera flash',math.random(1,2)==1 and 'red' or 'black','0.2')
    end
end

function update()
    tween('crack',{alpha=crackalpha},0.1)
    if number==20 or missmirror==10 then setHealth(0) end
end

function stepHit(curStep)
    if crackalpha>0 then crackalpha=crackalpha-0.01 end
    if crackalpha<=0 then crackalpha=0 end
end
