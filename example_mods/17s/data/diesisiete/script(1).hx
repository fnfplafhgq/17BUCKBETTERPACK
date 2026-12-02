var noteSin:Bool = false;
var defaultNoteY:Array<Float> = [];
var defaultNoteX:Array<Float> = [];


function onCreatePost()
{
    bgShit = new FlxSprite();
    bgShit.frames = Paths.getSparrowAtlas('stages/diesisiete/juan_bg');
    bgShit.animation.addByPrefix('idle', 'idle', 24);
    bgShit.animation.play('idle');
    bgShit.scale.set(8, 6);
    bgShit.updateHitbox();
    bgShit.scrollFactor.set(0.15, 0.15);
    bgShit.screenCenter();
    game.addBehindDad(bgShit);

    blackShit = new FlxSprite().makeGraphic(1280*3, 720*3, 0xFF000000);
    blackShit.scrollFactor.set();
    blackShit.screenCenter();
    blackShit.alpha = 0;
    game.addBehindDad(blackShit);


    distortShader = game.createRuntimeShader('DistortionAberration');
    fishEye = game.createRuntimeShader('Fisheye');
    pixelate = game.createRuntimeShader('pixelate');
    colorSwap = game.createRuntimeShader('ColorSwap');

    distortShader.setFloat('dist', 0.3);
    fishEye.setBool('invert', true);
    pixelate.setFloatArray('uBlocksize', [1, 1]);
    colorSwap.setFloatArray('uTime', [0, 0.15, 0.4]);

    game.camGame.setFilters([new ShaderFilter(pixelate), new ShaderFilter(distortShader), new ShaderFilter(fishEye), new ShaderFilter(colorSwap)]);
}

function onUpdate(elapsed)
{
 bgShit.angle = -FlxG.camera.angle;
}

var fovTween:FlxTween;
var giroCamaraTwn:FlxTween;
function onStepHit()
{
    switch(curStep)
    {
        case 144:
 FlxTween.num(1, 30, (Conductor.stepCrochet/1000) * (160-curStep), {ease: FlxEase.quartIn}, (num:Float) -> colorSwap.setFloatArray('uTime', [0, 0.15, 0.4*num]));
        case 160:
FlxTween.num(15, 0, 2.75, {ease: FlxEase.quartOut}, (num:Float) -> colorSwap.setFloatArray('uTime', [0, 0, 0.4*num]));
            bgShit.alpha = 0;
        case 912:
            fovTween = FlxTween.num(2, 175, ((Conductor.stepCrochet/1000) * (80 - 64)), {ease: FlxEase.quartIn}, (num:Float) -> fishEye.setFloat('fov', num));
            FlxTween.num(1, 40, ((Conductor.stepCrochet/1000) * (80 - 64)), {ease: FlxEase.quartIn}, (num:Float) -> pixelate.setFloatArray('uBlocksize', [num, num]));
            FlxTween.num(0.3, 2, 1, {ease: FlxEase.quadOut}, (num:Float) -> {distortShader.setFloat('dist', num);});
FlxTween.num(0, 1, ((Conductor.stepCrochet/1000) * (80 - 64)), {ease: FlxEase.quartIn}, (num:Float) -> colorSwap.setFloatArray('uTime', [num, 0, num*2]));
            FlxTween.tween(blackShit, {alpha: 0.15}, 0.8, {ease: FlxEase.quadOut});
        case 920:
            FlxTween.num(2, 1, 1, {ease: FlxEase.quadOut}, (num:Float) -> {distortShader.setFloat('dist', num);});
FlxTween.tween(blackShit, {alpha: 0.5}, 0.8, {ease: FlxEase.quadOut});
        case 928:
            if (fovTween != null) fovTween.cancel();
FlxTween.num(40, 1, 3, {ease: FlxEase.quadOut}, (num:Float) -> pixelate.setFloatArray('uBlocksize', [num, num]));
FlxTween.num(4, 0, 2, {ease: FlxEase.quadOut}, (num:Float) -> colorSwap.setFloatArray('uTime', [num, 0, num]));
FlxTween.tween(blackShit, {alpha: 0}, 1, {ease: FlxEase.quadOut});
fishEye.setFloat('fov', 2);
        case 1040:
            FlxTween.tween(blackShit, {alpha: 0.3}, 0.75, {ease: FlxEase.quadOut});
        case 1056:
            FlxTween.tween(blackShit, {alpha: 0}, 0.8, {ease: FlxEase.quadOut});
        case 1168:
            FlxTween.tween(blackShit, {alpha: 0.2}, 0.75, {ease: FlxEase.quadOut});
        case 1176:
            FlxTween.tween(blackShit, {alpha: 0.5}, 0.75, {ease: FlxEase.quadOut});
        case 1184:
FlxTween.tween(blackShit, {alpha: 0}, 0.75, {ease: FlxEase.quadOut});
    }
}

function giroCamara()
{
    FlxG.camera.angle = -360;
    giroCamaraTwn = FlxTween.tween(FlxG.camera, {angle: 0}, 2.25, {ease: FlxEase.quartOut, onComplete: (twn:FlxTween) -> FlxG.camera.angle = 0});
}

function onEvent(eventName, value1, value2, strumTime)
{
    switch(eventName)
    {
        case 'giro':
            var bullShit:Int = 3;
    
            game.playerStrums.forEach(function(note:Note) {
                FlxTween.tween(note, {angle: 360*2}, 1.3, {ease: FlxEase.quadOut, startDelay: bullShit/64, onComplete: (twn:FlxTween) -> note.angle = 0});
                bullShit--;
            });
        case 'giro camara':
            giroCamara();
    }
}