var adjustColor:FlxRuntimeShader;

function onCreate()
{
    game.initLuaShader('adjustColor');

    adjustColor = game.createRuntimeShader('adjustColor');
    adjustColor.setFloat('hue', 0);
    adjustColor.setFloat('saturation', 0);
    adjustColor.setFloat('brightness', 0);
    adjustColor.setFloat('contrast', 0);
    
for (cam in [game.camGame]){
    if (cam != null) cam.setFilters([new ShaderFilter(adjustColor)]);
   }
}

function onStepHit()
{
    switch(curStep)
    {
        case 912:
            FlxTween.num(0, 500, 1.5, {ease: FlxEase.linear}, (num:Float) -> adjustColor.setFloat('hue', num));
       case 928:
           FlxTween.num(500, 0, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> adjustColor.setFloat('hue', num));
       case 1179:
            FlxTween.num(0, -50, 0.5, {ease: FlxEase.linear}, (num:Float) -> adjustColor.setFloat('saturation', num));
       case 1307:
           FlxTween.num(-50, 0, 0.5, {ease: FlxEase.linear}, (num:Float) -> adjustColor.setFloat('saturation', num));
    }
}