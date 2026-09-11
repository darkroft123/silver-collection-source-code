var temblorSound:FlxSound;

function startCutscene()
{
    var ps = PlayState.instance;
         var stage:StageGroup = ps.stage;
    temblorSound = FlxG.sound.load(Paths.music("cosmicmemories/temblor", "shared"), 1, true);
    temblorSound.play();

    ps.inCutscene = true;

    var startY = ps.camFollow.y;

     for (spriteName in ["undefinedSprite2"]) {
        var sprite = stage.getNamedProp(spriteName);
        if (sprite != null) {
           
            FlxTween.tween(sprite, { y: sprite.y - 500, alpha: 1 }, 5, { ease: FlxEase.cubeIn });
        }
    }
    FlxG.camera.fade(FlxColor.BLACK, 6, false);

    FlxTween.tween(ps.camFollow, { y: startY - 700 }, 6, { ease: FlxEase.cubeIn });

    FlxG.camera.shake(0.008, 6);

    FlxTween.tween(FlxG.camera, { zoom: 1 }, 6, {
        ease: FlxEase.cubeIn,
        onComplete: function(_)
        {
            ps.inCutscene = false;

            if (temblorSound != null)
            {
                temblorSound.stop();
                temblorSound.destroy();
                temblorSound = null;
            }

            ps.bruhDialogue();
        }
    });
}
