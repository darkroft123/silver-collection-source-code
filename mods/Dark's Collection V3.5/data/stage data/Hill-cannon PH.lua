time=0
baseStrength=0
maxStrength=1
strength=baseStrength

pulseTime=0
pulseDur=5
restTime=5
restTimer=0

pulsing=false
cooldown=false

function createPost()
initShader('nieve','nieve')
setCameraShader('game','nieve')
setShaderProperty('nieve','strength',baseStrength)
setShaderProperty('nieve','flakeDensity',80)

    setStageColorSwap('saturation', 0.1)
end

function update(elapsed)
time=time+elapsed
setShaderProperty('nieve','iTime',time)

if not pulsing and not cooldown then
pulsing=true
pulseTime=0
end

if pulsing then
pulseTime=pulseTime+elapsed

if pulseTime<pulseDur*0.35 then
local t=pulseTime/(pulseDur*0.35)
strength=baseStrength+(maxStrength-baseStrength)*t
elseif pulseTime<pulseDur*0.7 then
strength=maxStrength
elseif pulseTime<pulseDur then
local t=1-(pulseTime-pulseDur*0.7)/(pulseDur*0.3)
strength=baseStrength+(maxStrength-baseStrength)*t
else
pulsing=false
cooldown=true
restTimer=0
strength=baseStrength
end
end

if cooldown then
restTimer=restTimer+elapsed
if restTimer>=restTime then
cooldown=false
end
end

setShaderProperty('nieve','strength',strength)
end
