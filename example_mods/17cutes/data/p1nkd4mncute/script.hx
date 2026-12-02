var saturation:FlxRuntimeShader;

function onCreate()
{
    game.initLuaShader('saturation');

    saturation = game.createRuntimeShader('saturation');
    saturation.setFloat('sat', 1);
    saturation.setFloat('contrast', 1);

    for (cam in [game.camGame, game.camHUD])
    {
        if (cam != null) cam.setFilters([new ShaderFilter(saturation)]);
    }
}

function onStepHit()
{
    switch (curStep)
    {
        case 1:
            FlxTween.num(1, 0.05, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> saturation.setFloat('sat', num));
        case 191:
            FlxTween.num(0.05, 1, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> saturation.setFloat('sat', num));
        case 704:
            FlxTween.num(1, 0.55, 0.5, {ease: FlxEase.linear}, (num:Float) -> saturation.setFloat('sat', num));
        case 832:
            FlxTween.num(0.55, 1, 0.5, {ease: FlxEase.linear}, (num:Float) -> saturation.setFloat('sat', num));
        case 1086:
            FlxTween.num(1, 1.55, 0.5, {ease: FlxEase.linear}, (num:Float) -> saturation.setFloat('sat', num));
        case 1341:
            FlxTween.num(1.55, 1, 0.5, {ease: FlxEase.linear}, (num:Float) -> saturation.setFloat('sat', num));
        case 1472:
            FlxTween.num(1, 0.05, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> saturation.setFloat('sat', num));
        case 1599:
            FlxTween.num(0.05, 1, 0.1, {ease: FlxEase.quartOut}, (num:Float) -> saturation.setFloat('sat', num));
        case 1854:
            FlxTween.num(1, 1.55, 0.5, {ease: FlxEase.linear}, (num:Float) -> saturation.setFloat('sat', num));
        case 2109:
            FlxTween.num(1.55, 0.55, 0.5, {ease: FlxEase.linear}, (num:Float) -> saturation.setFloat('sat', num));
    }
}