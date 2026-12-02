var bg:FlxSprite = new FlxSprite();
var camChar:FlxCamera = new FlxCamera();

function onCreate(){
    bg.loadGraphic(Paths.image('stages/n-4-p/bg2'));
    bg.loadGraphic(Paths.image('stages/n-4-p/bg'));
    bg.scrollFactor.set(0.8, 0.8);
    bg.x = -1000;
    bg.y = -700;
    game.add(bg);
    setVar('bg', bg);
}

function onCreatePost(){
        setVar('camChar', camChar);
        camChar.bgColor = 0x00;
        
        FlxG.cameras.remove(game.camHUD, false);
        FlxG.cameras.remove(game.camOther, false);

        FlxG.cameras.add(camChar, false);
        FlxG.cameras.add(game.camHUD, false);
        FlxG.cameras.add(game.camOther, false);

        game.dad.cameras = [camChar];
        game.boyfriend.cameras = [camChar];
        game.gf.cameras = [camChar];
        game.getLuaObject("cortiboo").cameras = [camChar];
        game.getLuaObject("kevinboo").cameras = [camChar];
        game.getLuaObject("a4blox").cameras = [camChar];
        setVar("camChar", camChar);
    
    game.gf.scrollFactor.set(0.93, 0.93);
    game.getLuaObject("cortiboo").scrollFactor.set(0.96, 0.96);
    game.boyfriend.scrollFactor.set(0.98, 0.98);
    game.getLuaObject("kevinboo").scrollFactor.set(1.03, 1.03);
    game.getLuaObject("a4blox").scrollFactor.set(1.08, 1.08);
}

function onUpdatePost(elapsed){
        camChar.scroll.set(game.camGame.scroll.x, game.camGame.scroll.y);
        camChar.zoom = game.camGame.zoom;
        camChar.angle = game.camGame.angle;
        camChar.x = game.camGame.x;
        camChar.y = game.camGame.y;
}
