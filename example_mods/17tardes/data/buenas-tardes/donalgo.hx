import psychlua.FunkinLua;
import StringTools;

var donalgo:Character;
var snastiLose:FlxSprite;

function onCreate() {
    donalgo = new Character(-70, 15, 'donpensar');
    donalgo.alpha = 0.00001;
    addBehindDad(donalgo);
    setVar('donalgo', donalgo);

    snastiLose = new FlxSprite(gf.x + 200, gf.y + 225).loadGraphic(Paths.image('fonditos/manzanin/snas_lose'));
    snastiLose.alpha = 0.00001;
    add(snastiLose);

    setVar('pensar', function() {
        snastiLose.alpha = 1;
        new FlxTimer().start(0.5, function(tmr:FlxTimer) {
            snastiLose.velocity.y = -1500;
            snastiLose.acceleration.y = 3700;
        });
    });
}

function onBeatHit() {
    if (getVar('donSinging')) {
        if (curBeat % getVar('donalgo').danceEveryNumBeats == 0 && !StringTools.startsWith(getVar('donalgo').getAnimationName(), 'sing')) {
            getVar('donalgo').dance();
        }
    }
}

var singAnimations = ['singLEFT', 'singDOWN', 'singUP', 'singRIGHT'];
function opponentNoteHitPre(note) {
    if (getVar('donSinging')) {
        if (!note.gfNote) {
            note.noAnimation = true;
            getVar('donalgo').playAnim(singAnimations[note.noteData]);
            getVar('donalgo').holdTimer = 0;
        }
    }
}

var time:Float = 0;
var flickerNum:Int = 0;
function onUpdate(elapsed) {
    if (getVar('donCanFlick') && getVar('donalgo').animation.curAnim.name == 'muerte' && getVar('donalgo').animation.curAnim.finished) {
        time += elapsed;
        while (time >= (1/18)) {
            flickerNum++;
            getVar('donalgo').visible = !getVar('donalgo').visible;
            if (flickerNum >= 18 && !getVar('donalgo').visible) setVar('donCanFlick', false);
            time = 0;
        }
    }
}