import StringTools;

var cortiboo = new Character(400, -250, "cortiboo", true);
game.startCharacterPos(cortiboo, false);
game.add(cortiboo, false);
setVar('cortiboo', cortiboo);

var kevinboo = new Character(650, 100, "kevinboo", true);
game.startCharacterPos(kevinboo, true);
game.add(kevinboo, true);
setVar('kevinboo', kevinboo);

var a4blox = new Character(925, 150, "a4blox", true);
game.startCharacterPos(a4blox, true);
game.add(a4blox, true);
setVar('a4blox', a4blox);

var chars = [
	"char_cortiboo" => cortiboo
	"char_kevinboo" => kevinboo
	"char_a4blox" => a4blox
];

for (name in chars.keys()) {
	game.variables.set(name, chars[name]);
}

function onCreatePost() {
	for (note in game.unspawnNotes) {
		for (name in chars.keys()) {
			if (note.noteType == name) {
				note.noAnimation = true;
				note.noMissAnimation = true;
			}
		}
	}
}

function onCountdownStarted() {
	new FlxTimer().start(Conductor.crochet / 1000 / game.playbackRate, function(tmr) {
		for (char in chars) {
			if (tmr.loopsLeft % char.danceEveryNumBeats == 0 && char.animation.curAnim != null && !StringTools.startsWith(char.animation.curAnim.name, "sing") && !char.stunned) {
				char.dance();
			}
		}
	}, 5);
}

function onBeatHit(){
	for (char in chars) {
		if (curBeat % char.danceEveryNumBeats == 0 && char.animation.curAnim != null && !StringTools.startsWith(char.animation.curAnim.name, "sing") && !char.stunned) {
				char.dance();
			}
		}
	}

function goodNoteHit(note) {
	if (chars[note.noteType] != null) {
		var char = chars[note.noteType];
		var anim = ["singLEFT", "singDOWN", "singUP", "singRIGHT"][note.noteData % 4];
		char.playAnim(anim, true);
		char.holdTimer = 0;
	}
}

function noteMiss(note) {
	if (chars[note.noteType] != null) {
		var char = chars[note.noteType];
		var anim = ["singLEFT", "singDOWN", "singUP", "singRIGHT"][note.noteData % 4] + "miss";
		if (!char.animOffsets.exists(anim)) {
			char.playAnim("idle", true);
		} else {
			char.playAnim(anim, true);
		}
		char.holdTimer = 0;
	}
}

function onUpdatePost(elapsed) {
	if (game.generatedMusic && !game.inCutscene && game.startedCountdown) {
		for (char in chars) {
			if (!char.stunned && char.animation.curAnim != null && char.holdTimer > Conductor.stepCrochet * (0.0011 / FlxG.sound.music.pitch) * char.singDuration && StringTools.startsWith(char.animation.curAnim.name, "sing") && !StringTools.endsWith(char.animation.curAnim.name, "miss")) {
					char.dance();
				}
			}
		}
}