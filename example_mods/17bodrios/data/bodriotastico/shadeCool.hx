var adjustColor:FlxRuntimeShader;
var highShader:FlxRuntimeShader;
var trippyShader:FlxRuntimeShader;

var shaderTime:Float = 0;
var highValue:Float = 0;
var trippyValue:Float = 0;

function onCreate()
{
    game.initLuaShader('adjustColor');
    game.initLuaShader('high');
    game.initLuaShader('trippy');

    adjustColor = game.createRuntimeShader('adjustColor');
    adjustColor.setFloat('hue', 0);
    adjustColor.setFloat('saturation', 0);
    adjustColor.setFloat('brightness', 0);
    adjustColor.setFloat('contrast', 0);

    highShader = game.createRuntimeShader('high');
    highShader.setFloat('iTime', 0);
    highShader.setFloat('effectiveness', 0);

    trippyShader = game.createRuntimeShader('trippy');
    trippyShader.setFloat('iTime', 0);
    trippyShader.setFloat('darkness', 0);
    trippyShader.setFloat('intensity', 1);

    if (game.camGame != null)
    {
        game.camGame.setFilters([
            new ShaderFilter(adjustColor),
            new ShaderFilter(highShader),
            new ShaderFilter(trippyShader)
        ]);
    }
    
    if (game.camHUD != null)
    {
        game.camHUD.setFilters([
            new ShaderFilter(adjustColor),
            new ShaderFilter(highShader),
            new ShaderFilter(trippyShader)
        ]);
    }
}

function onUpdate(elapsed:Float)
{
    shaderTime += elapsed;
    highShader.setFloat('iTime', shaderTime);
    trippyShader.setFloat('iTime', shaderTime);
}

function setHigh(target:Float, duration:Float)
{
    if (duration <= 0)
    {
        highValue = target;
        highShader.setFloat('effectiveness', target);
        return;
    }

    FlxTween.num(highValue, target, duration, {ease: FlxEase.linear}, (num:Float) -> {
        highValue = num;
        highShader.setFloat('effectiveness', num);
    });
}

function setTrippy(target:Float, duration:Float)
{
    if (duration <= 0)
    {
        trippyValue = target;
        trippyShader.setFloat('darkness', target);
        return;
    }

    FlxTween.num(trippyValue, target, duration, {ease: FlxEase.linear}, (num:Float) -> {
        trippyValue = num;
        trippyShader.setFloat('darkness', num);
    });
}

function onEvent(eventName:String, value1:String, value2:String)
{
    var target:Float = Std.parseFloat(value1);
    var duration:Float = Std.parseFloat(value2);

    if (Math.isNaN(target)) target = 0;
    if (Math.isNaN(duration)) duration = 0;

    switch (eventName)
    {
        case 'High':
            setHigh(target, duration);
        case 'Trippy':
            setTrippy(target, duration);
    }
}

function onStepHit()
{
    switch (curStep)
    {
        case 1168:
            FlxTween.num(0, -100, 0.15, {ease: FlxEase.linear}, (num:Float) -> adjustColor.setFloat('saturation', num));
        case 1172:
            FlxTween.num(-100, 0, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> adjustColor.setFloat('saturation', num));
    }
}
