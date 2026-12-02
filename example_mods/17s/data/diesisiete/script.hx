var blackShit:FlxSprite;
var bgShit:FlxSprite;

function onCreatePost(){
    bgShit = new FlxSprite();
    bgShit.frames = Paths.getSparrowAtlas('stages/diesisiete/juan_bg');
    bgShit.animation.addByPrefix('idle', 'idle', 24);
    bgShit.animation.play('idle');
    bgShit.scale.set(9, 7);
    bgShit.updateHitbox();
    bgShit.scrollFactor.set(0.15, 0.15);
    bgShit.screenCenter();
    game.addBehindDad(bgShit);

    blackShit = new FlxSprite().makeGraphic(1280*3, 720*3, 0xFF000000);
    blackShit.scrollFactor.set();
    blackShit.screenCenter();
    blackShit.alpha = 0;
    game.addBehindDad(blackShit);
}

function onEvent(n,v1,v2){
if (n == 'Set GF Speed'){
 if (v1 == 'bgOff'){
  bgShit.alpha = 0;
}
if (v1 == 'bgOn'){
  bgShit.alpha = 1;
}
if (v1 == 'blackGameOn'){
  FlxTween.tween(blackShit, {alpha: 0.75}, 1.4, {ease: FlxEase.linear});
}
if (v1 == 'blackGameOff'){
  blackShit.alpha = 0;
}
}
}