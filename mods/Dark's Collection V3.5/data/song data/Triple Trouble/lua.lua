
function createPost()
   
       hudTween(0, crochet, 1, "cubeOut")
    local shaders = {
        
           {"sangre", "NewBlood", {strength=1,hue = 0.95,brillo = 3},"game"},
        {"mirror", "BarrelBlurEffect", {zoom=3, angle=0, x=0, y=0, barrel=0, Xdirection=0, Ydirection=0,dist = -0.1, doChroma=false},"game"},
                {"glowBorder", "glowBorder", {transparency=0.8, transparency2=0.8,money = 0.1}, "game"},
        {"bars", "ManiaSonicBars", {effect = 0.05,spikeHeight = 2,spikeFreq=5,spikeDirection=1,spikeSpeed=1},"game"},
       
        
    }

   for _, s in ipairs(shaders) do
        local name, effect, props, cam = s[1], s[2], s[3], s[4]

        initShader(name, effect)

        if cam == "game" or cam == "both" then
            setCameraShader("game", name)
        end
        if cam == "other" or cam == "both" then
            setCameraShader("other", name)
        end

        for k, v in pairs(props) do
            setShaderProperty(name, k, v)
        end
    end



end
time = 0
function update(elapsed)
    time = time + elapsed
    setShaderProperty("bars","iTime",time)
    setShaderProperty("sangre","iTime",time)
     setShaderProperty("glowBorder","iTime",time)
end