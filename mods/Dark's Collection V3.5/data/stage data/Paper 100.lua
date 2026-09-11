time = 0
function createPost()
    initShader('nieve','rain')
    setCameraShader('game','nieve')
    setShaderProperty('nieve','opacity',0.1)
    setShaderProperty('nieve','raindropLength',0.1)
    setShaderProperty('nieve','zoom',10)
    setStageColorSwap('saturation', 0.1)



end

function update(elapsed)
    time = time + elapsed
    setShaderProperty('nieve','iTime', time)
end

function stepHit()

end
