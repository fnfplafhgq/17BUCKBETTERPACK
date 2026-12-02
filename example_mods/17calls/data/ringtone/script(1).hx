var shaderTime:Float = 0;
var trippyShader:FlxRuntimeShader;
var trippyValue:Float = 0;

function onCreatePost(){
    game.initLuaShader('Fisheye');
    game.initLuaShader('trippy');
    fishEye = game.createRuntimeShader('Fisheye');
    fishEye.setBool('invert', true);
    
    trippyShader = game.createRuntimeShader('trippy');
    trippyShader.setFloat('iTime', 0);
    trippyShader.setFloat('darkness', 0);
    trippyShader.setFloat('intensity', 1);

    game.camGame.setFilters([new ShaderFilter(fishEye), new ShaderFilter(trippyShader)]);
    game.camHUD.setFilters([new ShaderFilter(fishEye), new ShaderFilter(trippyShader)]);
}

var fovTween:FlxTween;
function onStepHit(){
switch(curStep){

        case 1:
            fovTween = FlxTween.num(0, 60, 0.1, {ease: FlxEase.quartIn}, (num:Float) -> fishEye.setFloat('fov', num));
        case 800:
            fovTween = FlxTween.num(60, 75, 0.1, {ease: FlxEase.quartIn}, (num:Float) -> fishEye.setFloat('fov', num));
        case 1062:
            fovTween = FlxTween.num(75, 175, 1.9, {ease: FlxEase.cubeInOut}, (num:Float) -> fishEye.setFloat('fov', num));
        case 1087:
            fovTween = FlxTween.num(175, 25, 0.1, {ease: FlxEase.linear}, (num:Float) -> fishEye.setFloat('fov', num));
        case 1599:
            fovTween = FlxTween.num(0, 60, 0.1, {ease: FlxEase.quartIn}, (num:Float) -> fishEye.setFloat('fov', num));
    }
}

function onUpdate(elapsed:Float)
{
    shaderTime += elapsed;
    trippyShader.setFloat('iTime', shaderTime);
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
        case 'Trippy':
            setTrippy(target, duration);
    }
}