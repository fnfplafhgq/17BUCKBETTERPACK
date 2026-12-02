var adjustColor:FlxRuntimeShader;
var adjustColorOpp:FlxRuntimeShader;

function onCreatePost(){
game.initLuaShader('adjustColor');
    adjustColor = game.createRuntimeShader('adjustColor');
    adjustColor.setFloat('hue', 0);
    adjustColor.setFloat('saturation', 0);
    adjustColor.setFloat('brightness', 0);
    adjustColor.setFloat('contrast', 0);

    adjustColorOpp = game.createRuntimeShader('adjustColor');
    adjustColorOpp.setFloat('hue', 0);
    adjustColorOpp.setFloat('saturation', 0);
    adjustColorOpp.setFloat('brightness', 0);
    adjustColorOpp.setFloat('contrast', 0);
    adjustColorOpp.setFloat('transparency', 0.5);

pixelate = game.createRuntimeShader('pixelate');
pixelate.setFloatArray('uBlocksize', [1, 1]);

game.camHUD.setFilters([new ShaderFilter(pixelate), new ShaderFilter(adjustColor)]);

    for (strum in game.opponentStrums.members) {
        strum.shader = adjustColorOpp;
    }

    for (note in game.unspawnNotes) {
        if (!note.mustPress) note.shader = adjustColorOpp;
    }
}

var coverTags = ['holdCoverCam0', 'holdCoverCam1', 'holdCoverCam2', 'holdCoverCam3'];
var coversShaded:Bool = false;

function applyCoverShader() {
    var found = 0;
    for (tag in coverTags) {
        var spr = game.variables.get(tag);
        if (spr != null) {
            spr.shader = adjustColorOpp;
            found++;
        }
    }
    if (found == coverTags.length) coversShaded = true;
}

function onUpdatePost(elapsed:Float) {
    if (!coversShaded) applyCoverShader();
}

function onStepHit(){
switch(curStep){
case 445:
FlxTween.num(100, 1, 0.35, {ease: FlxEase.quartIn}, (num:Float) -> pixelate.setFloatArray('uBlocksize', [num, num]));

case 1024:
silhuet(0.25);
tweenAdjust('hue', 70, 0.25, FlxEase.linear);
case 1264:
silhuet(1, true);
tweenAdjust('hue', 0, 1, FlxEase.linear);
   }
}

function silhuet(dur:Float, ?vol:Bool = false) {
    for (char in [game.dad, game.boyfriend]) {
        FlxTween.num(0, 1, dur, {ease: FlxEase.linear}, function(v:Float) {
            if (vol) v = 1 - v;
            var m = 1 - v;
            char.setColorTransform(m, m, m, 1, 90 * v, 0, 250 * v, 0);
        });
    }
}

function tweenAdjust(param:String, to:Float, time:Float, ease:Dynamic)
{
    var from = adjustColor.getFloat(param);
    if (from == null) from = 0;

    FlxTween.num(from, to, time, {ease: ease}, function(v:Float)
    {
        adjustColor.setFloat(param, v);
        adjustColorOpp.setFloat(param, v);
    });
}