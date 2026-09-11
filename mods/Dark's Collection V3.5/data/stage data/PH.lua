function createPost()
  
    if difficulty == "GOD" or difficulty == "UNSTABLE" then
        initShader('vortex', 'VortexManiaBlue')
   
        setShaderProperty('vortex', 'strength', 1)
        destroySprite('undefinedSprite1')
        makeSprite('blackBG', '', 0, 0, 1)
            defaultZoom = getCamZoom()
            makeGraphic('blackBG', 1920/defaultZoom, 1080/defaultZoom, '#000000')
            actorScreenCenter('blackBG')
            setActorScroll(1.2,1.2, 'blackBG')
            setActorAlpha(1, 'blackBG')
            setActorLayer('blackBG', getActorLayer('boyfriend') -5)
            destroySprite('undefinedSprite0')
                 setActorShader('blackBG', 'vortex')
                 set("blackBG.x", getActorX('blackBG') + 700)
                    set("blackBG.y", getActorY('blackBG') + 200)
         destroySprite('undefinedSprite1')
    end


end
time = 0
function update(elapsed)
     if difficulty == "GOD" or difficulty == "UNSTABLE" then
    time = time + elapsed
    setShaderProperty("vortex","iTime", time)
     end
end
