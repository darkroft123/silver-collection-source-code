
-- Runs after the stage and cameras are created
function createPost()

    -- List of shaders to initialize
    -- Format: {internalName, shaderEffect, {default properties}}
    local shaders = { 
        
        -- Lens blur shader
        -- BlurSize = blur amount
        -- Gamma = brightness influence on blur
        -- Hardness = edge strength of the blur
       -- {"ManiaFDVipSpiral", "ManiaFDVipSpiral", {strength = 1, animate = 1, angleZ = 0}},
         {"bars", "bars", {effect = 0.1,effect2 = 0.1, angle1 = 0 , angle2 = 0}},
        {"mirror", "BarrelBlurEffect", {zoom = 1.5, angle = 0, x = 0, y = 0.5, barrel =0,warp = 0.2, doChroma = true}},
        -- Chromatic aberration shader (color separation)
        -- strength = how far RGB channels separate
      
        {"ca", "ChromAbEffect", {strength = 0.002}},
        
        {"pez", "EyeFishEffect", {power = 0.5 }}
     }

    -- Loop through the shader list
    for _, shader in ipairs(shaders) do
        
        -- Extract shader data
        local name, effect, properties = shader[1], shader[2], shader[3]

        -- Initialize the shader
        initShader(name, effect)

        -- Apply shader to the game camera
        setCameraShader('game', name)
       
        -- Apply all default shader properties
        for prop, value in pairs(properties) do
            setShaderProperty(name, prop, value)
        end
    end
end


-- Time variable used for animated shaders
time = 0


-- Runs every frame
function update(elapsed)

    -- Add frame time (keeps animation FPS independent)
    time = time + elapsed

    -- Send time value to shader (many shaders use iTime for animation)
    --setShaderProperty("ManiaFDVipSpiral", "iTime", time) 
end

