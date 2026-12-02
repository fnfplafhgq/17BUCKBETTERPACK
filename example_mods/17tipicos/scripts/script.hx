import backend.Difficulty;

var adjustColor:FlxRuntimeShader;
var chromShader:FlxRuntimeShader;

var chromFreq:Int = 4;
var chromAmount:Float = 0;
var chromTween:FlxTween;
var activated:Bool = false;

function onCreate()
{
        game.initLuaShader('adjustColor');

        adjustColor = game.createRuntimeShader('adjustColor');
        adjustColor.setFloat('hue', 0);
        adjustColor.setFloat('saturation', 0);
        adjustColor.setFloat('brightness', 0);
        adjustColor.setFloat('contrast', 0);

    game.initLuaShader('ChromaticAbberationHUD');

    chromShader = game.createRuntimeShader('ChromaticAbberationHUD');
    chromShader.setFloat('amount', 0);

    game.camGame.setFilters([new ShaderFilter(adjustColor), new ShaderFilter(chromShader)]);
game.camHUD.setFilters([new ShaderFilter(adjustColor), new ShaderFilter(chromShader)]);

    activated = true;
}

function onStepHit()
{
if (Difficulty.getString() == 'BF'){
    switch(curStep)
    {
        case 640:
            adjustColor.setFloat('hue', 17);
            adjustColor.setFloat('saturation', 15);
            adjustColor.setFloat('contrast', 10);
        case 1183:
            adjustColor.setFloat('hue', -15);
            adjustColor.setFloat('saturation', 0);
            adjustColor.setFloat('contrast', -10);
            }
    }
}

function onBeatHit()
{
    if (activated && curBeat % chromFreq == 0)
        chromBeat();
}

function onEvent(eventName:String, value1:String, value2:String, strumTime:Float)
{
    if (eventName == 'Set GF Speed')
    {
        if (value1 == 'cShaderOn')
            chromAmount = 0.4;
        else if (value1 == 'cShaderOff')
            chromAmount = 0;
    }

    if (eventName == 'Add Camera Zoom')
        chromBeat();

    if (eventName == 'change amount chrom')
    {
        var parsed:Float = Std.parseFloat(value1);
        if (!Math.isNaN(parsed))
            chromAmount = parsed;
    }
}

function chromBeat()
{
    if (chromShader == null) return;

    if (chromTween != null)
        chromTween.cancel();

    chromShader.setFloat('amount', chromAmount);
    chromTween = FlxTween.num(chromAmount, 0, 0.35, {ease: FlxEase.linear}, (value:Float) -> chromShader.setFloat('amount', value));
}