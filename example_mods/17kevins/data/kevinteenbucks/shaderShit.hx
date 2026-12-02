var adjustColor:FlxRuntimeShader;

function onCreatePost(){
    game.initLuaShader('Fisheye');
    fishEye = game.createRuntimeShader('Fisheye');
    fishEye.setBool('invert', true);
    fishEye.setFloat('fov', 0);
    
    game.initLuaShader('adjustColor');
    adjustColor = game.createRuntimeShader('adjustColor');
    bwColor = game.createRuntimeShader('adjustColor');
    bwColor.setFloat('saturation', 0);
    adjustColor.setFloat('hue', 0);
    adjustColor.setFloat('saturation', 0);
    adjustColor.setFloat('brightness', 0);
    adjustColor.setFloat('contrast', 0);

game.camHUD.setFilters([new ShaderFilter(adjustColor), new ShaderFilter(fishEye), new ShaderFilter(bwColor)]);
game.camGame.setFilters([new ShaderFilter(fishEye), new ShaderFilter(bwColor)]);
}

function onStepHit(){
switch(curStep){
case 954:
bwColorSaturationTween = FlxTween.num(0, -100, 0.35, {ease: FlxEase.linear}, (num:Float) -> bwColor.setFloat('saturation', num));
case 960:
bwColorSaturationTween = FlxTween.num(-100, 0, 0.35, {ease: FlxEase.linear}, (num:Float) -> bwColor.setFloat('saturation', num));
case 1082:
bwColorSaturationTween = FlxTween.num(0, -100, 0.35, {ease: FlxEase.linear}, (num:Float) -> bwColor.setFloat('saturation', num));
case 1088:
bwColorSaturationTween = FlxTween.num(-100, 0, 0.35, {ease: FlxEase.linear}, (num:Float) -> bwColor.setFloat('saturation', num));

case 1335:
tweenAdjust('hue', 90, 0.25, FlxEase.linear);
fovTween = FlxTween.num(0, 60, 0.25, {ease: FlxEase.linear}, (num:Float) -> fishEye.setFloat('fov', num));
case 1605:
tweenAdjust('hue', 0, 0.01, FlxEase.linear);
fovTween = FlxTween.num(60, 0, 0.01, {ease: FlxEase.linear}, (num:Float) -> fishEye.setFloat('fov', num));
   }
}

function onBeatHit(){
    if (curBeat >= 337 && curBeat < 401 && curBeat % 2 == 0)
    {
        adjustColor.setFloat('hue', adjustColor.getFloat('hue') + 55);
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