
function createPost()

    initShader('xd', 'BarrelBlurEffect')-- initsader pones tu sader , el xd seria el nombre q le fas al sader y barrelblur el sader osea el .frag
    setCameraShader('game', 'xd') -- aca asignas la camara 
    setCameraShader('hud', 'xd')-- igual aca
    setShaderProperty('xd', 'barrel', 0.0) -- todo esto son las propiedades que tiene el sader eso lo ves dentro del frag que dice uniform float barrel;
    setShaderProperty('xd', 'zoom', 1.0)
    setShaderProperty('xd', 'doChroma', true)
    
end
tuereeldarscollection = 0 -- es una variable para acer funcionar el itime (funciona en frames creo)
function update(elapsed)
    tuereeldarscollection = tuereeldarscollection + elapsed --se ace la logica
    setShaderProperty('xd', 'iTime', tuereeldarscollection) --se agrega la variable
end