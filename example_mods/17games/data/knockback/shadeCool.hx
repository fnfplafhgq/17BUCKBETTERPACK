var adjustColor:FlxRuntimeShader;

function onCreate()
{
    game.initLuaShader('adjustColor');

    adjustColor = game.createRuntimeShader('adjustColor');
    adjustColor.setFloat('hue', 40);
    adjustColor.setFloat('saturation', 0);
    adjustColor.setFloat('brightness', 0);
    adjustColor.setFloat('contrast', 0);
    
for (cam in [game.camGame]){
    if (cam != null) cam.setFilters([new ShaderFilter(adjustColor)]);
   }
   
   for (cam in [game.camHUD]){
    if (cam != null) cam.setFilters([new ShaderFilter(adjustColor)]);
   }
}

function onStepHit()
{
    switch(curStep)
    {
        case 128:
       adjustColor.setFloat('hue', 0);
       
       case 256:
       tweenAdjust('hue', 40, 1, FlxEase.linear);
       case 384:
       tweenAdjust('hue', 0, 1, FlxEase.linear);
       
       case 576:
       tweenAdjust('hue', 40, 1, FlxEase.linear);
       case 640:
       tweenAdjust('hue', 0, 1, FlxEase.linear);
    }
}

function tweenAdjust(param:String, to:Float, time:Float, ease:Dynamic)
{
    var from = adjustColor.getFloat(param);
    if (from == null) from = 0;

    FlxTween.num(from, to, time, {ease: ease}, function(v:Float)
    {
        adjustColor.setFloat(param, v);
    });
}