var satShader:FlxRuntimeShader;
var chromaShader:FlxRuntimeShader;

// intensidade do chromatic (0 = desligado)
var chromaAmount:Float = 0.15;

function onCreate()
{
    game.initLuaShader('saturation');
    game.initLuaShader('ChromaticAbberationHUD');

    satShader = game.createRuntimeShader('saturation');
    chromaShader = game.createRuntimeShader('ChromaticAbberationHUD');

    // shaders desativados nas opções -> não faz nada
    if (satShader == null || chromaShader == null) return;

    satShader.setFloat('sat', 1);      // 1 = normal, 0 = preto e branco
    satShader.setFloat('contrast', 1); // 1 = neutro (0 deixaria tudo cinza)
    chromaShader.setFloat('amount', chromaAmount);

    // saturation primeiro, chromatic por último (mantém as franjas coloridas mesmo em P&B)
    for (cam in [game.camGame, game.camHUD])
    {
        if (cam != null)
            cam.setFilters([new ShaderFilter(satShader), new ShaderFilter(chromaShader)]);
    }
}

function tweenSat(from:Float, to:Float, time:Float, ease:Dynamic)
{
    FlxTween.num(from, to, time, {ease: ease}, (num:Float) -> satShader.setFloat('sat', num));
}

function onStepHit()
{
    if (satShader == null) return;

    switch(curStep)
    {
        case 1:
            tweenSat(1, 0, 0.1, FlxEase.quartOut);
        case 128:
            tweenSat(0, 1, 0.1, FlxEase.quartOut);
        case 252:
            tweenSat(1, 0, 0.5, FlxEase.quartOut);
        case 256:
            tweenSat(0, 1, 0.5, FlxEase.quartOut);
        case 574:
            tweenSat(1, 0, 0.5, FlxEase.linear);
        case 580:
            tweenSat(0, 1, 0.5, FlxEase.linear);
        case 702:
            tweenSat(1, 0, 0.5, FlxEase.linear);
        case 708:
            tweenSat(0, 1, 0.5, FlxEase.linear);
        case 761:
            tweenSat(1, 0, 0.25, FlxEase.linear);
        case 768:
            tweenSat(0, 1, 0.25, FlxEase.linear);
    }
}
