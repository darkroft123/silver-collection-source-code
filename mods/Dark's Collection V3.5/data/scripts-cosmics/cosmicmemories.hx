var ps:PlayState;
var barTop:FlxSprite;
var barBottom:FlxSprite;
var lavaSound:FlxSound;

function startCutscene()
{
    ps = PlayState.instance;
     var stage:StageGroup = ps.stage;

    for (spriteName in ["undefinedSprite2"]) {
        var sprite = stage.getNamedProp(spriteName);
        if (sprite != null) {
            sprite.alpha = 0;
            sprite.y += 500;
           // FlxTween.tween(sprite, { y: sprite.y - 500, alpha: 1 }, 3, { ease: FlxEase.cubeInOut });
        }
    }



    ps.inCutscene = true;
    ps.camHUD.alpha = 0;

    lavaSound = FlxG.sound.load(Paths.music("cosmicmemories/lava", "shared"), 1, true);
    lavaSound.play();

    FlxG.camera.zoom = 1;

    barTop = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xFF000000);
    barBottom = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xFF000000);

    barTop.scrollFactor.set();
    barBottom.scrollFactor.set();

    barTop.cameras = [ps.camOther];
    barBottom.cameras = [ps.camOther];

    ps.add(barTop);
    ps.add(barBottom);

    FlxTween.tween(barTop, { y: -FlxG.height + 80 }, 3, { ease: FlxEase.cubeInOut });
    FlxTween.tween(barBottom, { y: FlxG.height - 80 }, 3, { ease: FlxEase.cubeInOut });

    var dad = ps.dad;
    var originalY:Float = dad.y;

    ps.camFollow.setPosition(dad.x + dad.width / 2 + 450, dad.y + dad.height / 2 - 200);
    FlxG.camera.follow(ps.camFollow);

    dad.y -= 500;
    dad.alpha = 0;

    FlxTween.tween(dad, { y: originalY, alpha: 1 }, 4, { ease: FlxEase.cubeInOut });

    FlxTween.tween(FlxG.camera, { zoom: 0.35 }, 4, {
        ease: FlxEase.cubeInOut,
        onStart: function(_)
        {
            stopLava();
        },
        onComplete: function(_)
        {
            ps.camHUD.alpha = 1;
            ps.timeBar.alpha = 0;
            ps.healthBarBG.alpha = 0;

            var textObjects = [
                ps.scoreTxt,
                ps.ratingSuffix,
                ps.accText,
                ps.ratingText,
                ps.healthBar,
                ps.iconP1,
                ps.iconP2,
                ps.rankTxt
            ];

            for (obj in textObjects)
            {
                if (obj != null)
                    obj.alpha = 0;
            }


            FlxTween.tween(barTop, { y: -FlxG.height }, 1, { ease: FlxEase.cubeInOut });
            FlxTween.tween(barBottom, { y: FlxG.height }, 1, { ease: FlxEase.cubeInOut });

            ps.inCutscene = false;
            ps.bruhDialogue();
        }
    });
}

function stopLava()
{
    if (lavaSound == null)
        return;

    FlxTween.tween(lavaSound, { volume: 0 }, 4, {
        ease: FlxEase.cubeIn,
        onComplete: function(_)
        {
            lavaSound.stop();
            lavaSound.destroy();
            lavaSound = null;
        }
    });
}

function update(elapsed:Float)
{
    if (ps != null && ps.inCutscene)
    {
        var dad = ps.dad;
        ps.camFollow.setPosition(
            dad.x + dad.width / 2,
            dad.y + dad.height / 2
        );
    }
}
