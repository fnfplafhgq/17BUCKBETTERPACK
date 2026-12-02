var adjustColor:FlxRuntimeShader;

function onCreate()
{
    game.initLuaShader('adjustColor');

    adjustColor = game.createRuntimeShader('adjustColor');
    adjustColor.setFloat('hue', 0);
    adjustColor.setFloat('saturation', 0);
    adjustColor.setFloat('brightness', 0);
    adjustColor.setFloat('contrast', 0);
    
game.camGame.setFilters([new ShaderFilter(adjustColor)]);
game.camHUD.setFilters([new ShaderFilter(adjustColor)]);
}

function onStepHit()
{
    switch(curStep)
    {
        case 1:
            FlxTween.num(0, -100, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> adjustColor.setFloat('saturation', num));
       case 23:
           FlxTween.num(-100, 0, 10, {ease: FlxEase.quadInOut}, (num:Float) -> adjustColor.setFloat('saturation', num));
           
       case 624:
           FlxTween.num(0, 150, 0.75, {ease: FlxEase.quadOut}, (num:Float) -> adjustColor.setFloat('contrast', num));
       case 768:
           FlxTween.num(150, 0, 0.75, {ease: FlxEase.quadOut}, (num:Float) -> adjustColor.setFloat('contrast', num));
           
       case 1280:
           FlxTween.num(0, 100, 0.75, {ease: FlxEase.quadOut}, (num:Float) -> adjustColor.setFloat('saturation', num));
       case 1404:
           FlxTween.num(100, 0, 0.75, {ease: FlxEase.quadOut}, (num:Float) -> adjustColor.setFloat('saturation', num));
    }
}