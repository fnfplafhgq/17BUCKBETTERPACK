var colorSwapVal:Array<Float> = [0.025, 0.2, 0.2];

function onCreate()
{
highshader = game.createRuntimeShader('highShader');
    highshader.setFloat('effectiveness', 0);
    highshader.setInt('focusDetail', 6);

    colorSwap = game.createRuntimeShader('ColorSwap');
    colorSwap.setFloatArray('uTime', [0, 0, 0]);

    FlxG.camera.setFilters([new ShaderFilter(highshader), new ShaderFilter(colorSwap)]);

    earthbound_bg = new FlxSprite();
    earthbound_bg.frames = Paths.getSparrowAtlas('stages/cortibound/earthbound_bg');
    earthbound_bg.animation.addByPrefix('idle', 'idle', 12, true);
    earthbound_bg.animation.stop();
    earthbound_bg.scale.set(8, 6);
    earthbound_bg.alpha = 0;
    earthbound_bg.updateHitbox();
    earthbound_bg.scrollFactor.set(0.15, 0.15);
    earthbound_bg.screenCenter();
    game.addBehindDad(earthbound_bg);

    azcortinitas = new FlxSprite(game.gf.x + 230, game.gf.y-255);
    azcortinitas.antialiasing = ClientPrefs.data.antialiasing;
    azcortinitas.frames = Paths.getSparrowAtlas('azcortinitas');
    azcortinitas.animation.addByPrefix('idle', 'az idle', 24, false);
    azcortinitas.scale.set(0.8, 0.8);
    azcortinitas.updateHitbox();
    azcortinitas.scrollFactor.set(0.75, 0.75);
    game.addBehindDad(azcortinitas);

}

function onStepHit()
{
    switch(curStep)
    {
    case 1088:
            FlxTween.num(FlxG.camera.angle , 360, (Conductor.stepCrochet/1000)*(1152-curStep), {ease: FlxEase.quartInOut}, (num:Float) -> FlxG.camera.angle = num);
            FlxTween.num(1, 0.5, (Conductor.stepCrochet/1000)*(1149-curStep), {ease: FlxEase.quartOut}, (num:Float) -> highshader.setFloat('effectiveness', num));
            FlxTween.num(0.1, -100, (Conductor.stepCrochet/1000)*(1149-curStep), {ease: FlxEase.quartInOut}, (num:Float) -> colorSwap.setFloatArray('uTime', [colorSwapVal[0]*num, colorSwapVal[1], colorSwapVal[2]]));
            game.triggerEvent('Set Cam Zoom Tween', 1.5, 5);
         case 1152:
            game.triggerEvent('Set Cam Zoom', 0.7, '');
            FlxG.camera.angle = 0;
            earthbound_bg.alpha = 0;
            FlxTween.num(-100, 1, 0.5, {ease: FlxEase.linear}, (num:Float) -> colorSwap.setFloatArray('uTime', [colorSwapVal[0]*num, colorSwapVal[1], colorSwapVal[2]]));
        case 630:
            FlxTween.num(0, 180, (Conductor.stepCrochet/1000)*(640-curStep), {ease: FlxEase.quartIn}, (num:Float) -> FlxG.camera.angle = num);
FlxTween.num(0, 3.5, (Conductor.stepCrochet/1000)*(640-curStep), {ease: FlxEase.quartIn}, (num:Float) -> highshader.setFloat('effectiveness', num));
FlxTween.num(0, 1, (Conductor.stepCrochet/1000)*(640-curStep), {ease: FlxEase.quartIn}, (num:Float) -> colorSwap.setFloatArray('uTime', [num*colorSwapVal[0], num*colorSwapVal[1], num*10*colorSwapVal[2]]));
        case 640:
            FlxTween.num(180, 0, 1.7, {ease: FlxEase.quartOut, onComplete: (twn:FlxTween) -> FlxG.camera.angle = 0}, (num:Float) -> FlxG.camera.angle = num);
            FlxTween.num(1, 0.5, 1.7, {ease: FlxEase.quartOut}, (num:Float) -> highshader.setFloat('effectiveness', num));
            FlxTween.num(1, 0.1, 1.7, {ease: FlxEase.quartOut}, (num:Float) -> colorSwap.setFloatArray('uTime', [colorSwapVal[0], colorSwapVal[1], num*10*colorSwapVal[2]]));
earthbound_bg.alpha = 1;
            earthbound_bg.animation.play('idle');

        case 896:
earthbound_bg.alpha = 0;
    highshader.setFloat('effectiveness', 0);
    colorSwap.setFloatArray('uTime', [0, 0, 0]);
        case 1400:
FlxTween.num(0, 3.5, (Conductor.stepCrochet/1000)*(1408-curStep), {ease: FlxEase.quartIn}, (num:Float) -> highshader.setFloat('effectiveness', num));
FlxTween.num(0, 1, (Conductor.stepCrochet/1000)*(1408-curStep), {ease: FlxEase.quartIn}, (num:Float) -> colorSwap.setFloatArray('uTime', [num*colorSwapVal[0], num*colorSwapVal[1], num*10*colorSwapVal[2]]));
            FlxTween.num(FlxG.camera.angle , 180, (Conductor.stepCrochet/1000)*(1408-curStep), {ease: FlxEase.quartIn}, (num:Float) -> FlxG.camera.angle = num);
            FlxTween.num(1, -100, (Conductor.stepCrochet/1000)*(1408-curStep), {ease: FlxEase.quartIn}, (num:Float) -> colorSwap.setFloatArray('uTime', [colorSwapVal[0]*num, colorSwapVal[1], colorSwapVal[2]]));
            game.triggerEvent('game_zoom', 1.5, (Conductor.stepCrochet/1000)*(1408-curStep));
FlxTween.tween(earthbound_bg, {alpha: 1},(Conductor.stepCrochet/1000)*(1408-curStep));
        case 1408:
FlxTween.num(FlxG.camera.angle, 0, 1.7, {ease: FlxEase.quartOut, onComplete: (twn:FlxTween) -> FlxG.camera.angle = 0}, (num:Float) -> FlxG.camera.angle = num);
            FlxTween.num(-100, 1, 1.7, {ease: FlxEase.quartOut}, (num:Float) -> colorSwap.setFloatArray('uTime', [colorSwapVal[0]*num, colorSwapVal[1], colorSwapVal[2]]));
            game.triggerEvent('game_zoom', 0.7, 0.9);
            FlxTween.num(1, 0.5, 1.7, {ease: FlxEase.quartOut}, (num:Float) -> highshader.setFloat('effectiveness', num));
            FlxTween.num(1, 0.1, 1.7, {ease: FlxEase.quartOut}, (num:Float) -> colorSwap.setFloatArray('uTime', [colorSwapVal[0], colorSwapVal[1], num*10*colorSwapVal[2]]));
    }
}

function onBeatHit()
{
    if (curBeat % 2 == 1)
        azcortinitas.animation.play('idle');
}

function onCountdownTick(t, sc)
{
    if (sc % 2 == 1)
        azcortinitas.animation.play('idle');
}

var iTime:Float = 0;

function onUpdate(elapsed)
{
    iTime += elapsed;

    if (highshader.getFloat('effectiveness') > 0)
        highshader.setFloat('iTime', iTime);

    earthbound_bg.angle = -FlxG.camera.angle;
}