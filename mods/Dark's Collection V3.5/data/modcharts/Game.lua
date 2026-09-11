
function start(song)

    print(song)
    makeSprite("BlackBox", "BlackBox", -500, -500, 10)
    setObjectCamera("BlackBox", "hud")
    setActorAlpha(0, "BlackBox")
end


function setTween(obj, prop, from, to, time, ease)
   
        setActorRTXProperty(obj, prop, from)
        tweenActorRTXProperty(obj, prop, to, time, ease)
   
end

function stepHit( step )

    if curStep % 32 == 0 then
            setTween("dad","angleY",360,0,crochet*0.004,"cubeOut")
            setTween("boyfriend","angleY",-360,0,crochet*0.004,"cubeOut")
    end
    
end