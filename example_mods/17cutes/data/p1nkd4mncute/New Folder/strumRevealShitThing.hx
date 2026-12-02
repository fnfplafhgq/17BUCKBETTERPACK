var REVEAL_STEP = 320;
var STAGGER_STEPS = 0.5;
var ORDER = [0, 1, 2, 3];
var RISE = 90;
var SPIN = false;
var GLOW = false;
var revealed = false;
var shown = [false, false, false, false];
var baseScale = [1, 1, 1, 1];

function onCreatePost()
{
	for (i in 0...4)
	{
		var s = game.playerStrums.members[i];
		baseScale[i] = s.scale.x;
		s.alpha = 0;
	}
}

function onUpdatePost(elapsed:Float)
{
	for (i in 0...4)
		if (!shown[i])
			game.playerStrums.members[i].alpha = 0;
}

function onStepHit()
{
	if (!revealed && game.curStep >= REVEAL_STEP)
	{
		revealed = true;
		var stepSec = Conductor.stepCrochet / 1000;
		for (n in 0...ORDER.length)
			revealStrum(ORDER[n], n * STAGGER_STEPS * stepSec);
	}
}

function revealStrum(idx:Int, delay:Float)
{
	var s = game.playerStrums.members[idx];
	FlxTween.cancelTweensOf(s);
	var targetY = s.y;
	var dir = ClientPrefs.data.downScroll ? -1 : 1;

	new FlxTimer().start(delay, function(tmr:FlxTimer)
	{
		shown[idx] = true;

		s.alpha = 0;
		s.y = targetY + RISE * dir;
		s.scale.set(0, 0);
		if (SPIN) s.angle = -270;

		FlxTween.tween(s, {alpha: 1}, 0.15, {ease: FlxEase.sineOut});
		FlxTween.tween(s, {y: targetY}, 0.7, {ease: FlxEase.elasticOut});
		if (SPIN) FlxTween.tween(s, {angle: 0}, 0.7, {ease: FlxEase.circOut});
		FlxTween.tween(s.scale, {x: baseScale[idx], y: baseScale[idx]}, 0.6, {
			ease: FlxEase.backOut,
			onComplete: function(t:FlxTween)
			{
				if (GLOW)
				{
					s.playAnim('confirm', true);
					s.resetAnim = 0.25;
				}
			}
		});
	});
}