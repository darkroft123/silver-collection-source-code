local created = false

function createPost()
    if created then return end
    created = true

 
   
end

function playerOneSing(data, songPos, type, strumTime, char)
    createPost()

    if type == 'Wiik3Punch' then
        playSound('punch1', true)
    end
    
     if type == 'Wiik4Sword' then
        playSound('slash2', true)
    end
end