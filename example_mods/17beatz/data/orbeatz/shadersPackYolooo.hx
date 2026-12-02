var highshader:FlxRuntimeShader;
var colorSwap:FlxRuntimeShader;
var chromShader:FlxRuntimeShader;

var colorSwapVal:Array<Float> = [0.025, 0.2, 0.2];

// chatGPT helped me :'(((((
var chromFreq:Int = 4;
var chromAmount:Float = 0;
var chromatic:Float = 0.001;
var chromEnabled:Bool = false;
var chromActivated:Bool = false;

var iTime:Float = 0;

function onCreate()
{
    // Init shaders
    game.initLuaShader('highShader');
    game.initLuaShader('ColorSwap');
    game.initLuaShader('ChromaticAbberationHUD');

    // HighShader
    highshader = game.createRuntimeShader('highShader');
    highshader.setFloat('effectiveness', 0);
    highshader.setInt('focusDetail', 6);

    // ColorSwap
    colorSwap = game.createRuntimeShader('ColorSwap');
    colorSwap.setFloatArray('uTime', [0, 0, 0]);

    // Chromatic Aberration
    chromShader = game.createRuntimeShader('ChromaticAbberationHUD');
    chromShader.setFloat('amount', 0);

    FlxG.camera.setFilters([
        new ShaderFilter(highshader),
        new ShaderFilter(colorSwap),
        new ShaderFilter(chromShader)
    ]);

    game.camHUD.setFilters([
        new ShaderFilter(chromShader)
    ]);

    chromActivated = true;
}

function onEvent(n:String, v1:String, v2:String)
{
    if (n == 'Set GF Speed')
    {
        switch(v1)
        {
            case 'backFlash':
                highshader.setFloat('effectiveness', 5);
                FlxTween.num(5, 0, 0.35, {ease: FlxEase.linear},
                    function(num:Float)
                    {
                        highshader.setFloat('effectiveness', num);
                    }
                );

            case 'cShaderOn':
                chromAmount = 1;

            case 'cShaderOff':
                chromAmount = 0;
        }
    }

    if (n == 'Add Camera Zoom')
    {
        chromBeat();
    }

    if (n == 'change amount chrom')
    {
        chromAmount = Std.parseFloat(v1);
    }
}

function onBeatHit()
{
    if (chromActivated && curBeat % chromFreq == 0)
    {
        chromBeat();
    }
}

function onStepHit()
{
    switch(curStep)
    {
        case 704:
            FlxTween.num(0, 0.5, 0.5, {ease: FlxEase.linear},
                function(num:Float)
                {
                    highshader.setFloat('effectiveness', num);
                }
            );

            FlxTween.num(0, 0.15, 0.5, {ease: FlxEase.linear},
                function(num:Float)
                {
                    colorSwap.setFloatArray('uTime', [
                        num * colorSwapVal[0],
                        num * colorSwapVal[1],
                        num * 10 * colorSwapVal[2]
                    ]);
                }
            );

            gf.visible = true;

        case 960:
            FlxTween.num(0.5, 0, 0.5, {ease: FlxEase.linear},
                function(num:Float)
                {
                    highshader.setFloat('effectiveness', num);
                }
            );

            FlxTween.num(0.15, 0, 0.5, {ease: FlxEase.linear},
                function(num:Float)
                {
                    colorSwap.setFloatArray('uTime', [
                        num * colorSwapVal[0],
                        num * colorSwapVal[1],
                        num * 10 * colorSwapVal[2]
                    ]);
                }
            );

            gf.visible = false;
    }
}

function onUpdate(elapsed:Float)
{
    iTime += elapsed;

    // HighShader update
    if (highshader.getFloat('effectiveness') > 0)
    {
        highshader.setFloat('iTime', iTime);
    }

    // Chromatic update
    if (chromEnabled)
    {
        var currentAmount:Float = chromShader.getFloat('amount');
        chromShader.setFloat('amount', currentAmount);

        if (chromAmount == 0 && currentAmount <= 0.001)
        {
            chromEnabled = false;
        }
    }
}

function chromBeat()
{
    chromEnabled = true;

    chromShader.setFloat('amount', chromAmount);

    FlxTween.num(chromAmount, 0, 0.35, {ease: FlxEase.linear},
        function(num:Float)
        {
            chromShader.setFloat('amount', num);
        }
    );
}