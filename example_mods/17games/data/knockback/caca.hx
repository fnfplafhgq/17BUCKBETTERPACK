import hxvlc.flixel.FlxVideoSprite;
import backend.Paths;
var finalizado:Bool=false;
var terminar:Bool=false;
var firstVideo:FlxVideoSprite;
var finalVideo:FlxVideoSprite;

function cargarVideo(klk:String) {
	var vid = new FlxVideoSprite();
	vid.cameras = [camOther];
	vid.alpha = 0.0001;
	add(vid);
	vid.bitmap.onFormatSetup.add(() -> {
		vid.alpha = 1;
		FlxG.sound.play(Paths.sound(klk), 1);
	});
	vid.load(Paths.video(klk));
	return vid;
}

function onCreate() {
	firstVideo = cargarVideo('MILL3R_CUTSCENE_INGAME');
	firstVideo.bitmap.onEndReached.add(() -> {
		finalizado=true;
		game.startCountdown();
		firstVideo.destroy();
		remove(firstVideo);
	});
}

function onStartCountdown() {
	if (finalizado) {
		FlxTween.tween(game.camHUD, {alpha: 1}, 1.2, {
			ease: FlxEase.cubeInOut
		});
		return Function_Continue;
	}
	game.camHUD.alpha = 0.0001;
	new FlxTimer().start(1, function(tmr:FlxTimer) { // demosle tiempo para q cargue vdd
		firstVideo.play();
	});
	return Function_Stop;
}

function onEndSong() {
	if (terminar) {
		return Function_Continue;
	}
	FlxTween.tween(game.camGame, {alpha: 0}, 1.2, {ease: FlxEase.cubeInOut});
	FlxTween.tween(game.camHUD, {alpha: 0}, 1.2, {
		ease: FlxEase.cubeInOut,
		onComplete: function(twn:FlxTween) {
			finalVideo.play();
		}
	});
	return Function_Stop;
}