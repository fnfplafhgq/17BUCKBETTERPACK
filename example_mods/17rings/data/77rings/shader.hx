var highshader:FlxRuntimeShader;
var iTime:Float = 0;

var chromShader:FlxRuntimeShader;
var chromTween:FlxTween;
var chromFreq:Int = 4;
var chromAmount:Float = 0.4;
var chromActive:Bool = false;

function onCreatePost()
{
	if (!ClientPrefs.data.shaders) return;

	highshader = game.createRuntimeShader('highShader');
	highshader.setFloat('effectiveness', 0);
	highshader.setInt('focusDetail', 6);

	chromShader = game.createRuntimeShader('ChromaticAbberationHUD');
	chromShader.setFloat('amount', 0);

	game.camGame.setFilters([new ShaderFilter(highshader), new ShaderFilter(chromShader)]);
	game.camHUD.setFilters([new ShaderFilter(chromShader), new ShaderFilter(highshader)]);

	chromActive = true;
}

function onUpdate(elapsed:Float)
{
	if (highshader == null) return;

	iTime += elapsed;

	if (highshader.getFloat('effectiveness') > 0)
		highshader.setFloat('iTime', iTime);
}

function onStepHit()
{
	if (highshader == null) return;

	switch (curStep)
	{
		case 528:
			tweenHigh(0, 0.4);
		case 784:
			tweenHigh(0.4, 0);
		case 1040:
			tweenHigh(0, 0.4);
		case 1168:
			tweenHigh(0.4, 0);
	}
}

function onBeatHit()
{
	if (chromActive && curBeat % chromFreq == 0)
		chromBeat();
}

function onEvent(eventName, value1, value2, strumTime)
{
	if (eventName == 'Add Camera Zoom')
		chromBeat();

	if (eventName == 'change amount chrom')
	{
		var parsed = Std.parseFloat(value1);
		if (!Math.isNaN(parsed))
			chromAmount = parsed;
	}
}

function tweenHigh(from:Float, to:Float)
{
	FlxTween.num(from, to, 0.5, {ease: FlxEase.quartOut}, (num:Float) -> highshader.setFloat('effectiveness', num));
}

function chromBeat()
{
	if (!chromActive) return;

	if (chromTween != null)
		chromTween.cancel();

	chromTween = FlxTween.num(chromAmount, 0, 0.35, {ease: FlxEase.linear}, (num:Float) -> chromShader.setFloat('amount', num));
}