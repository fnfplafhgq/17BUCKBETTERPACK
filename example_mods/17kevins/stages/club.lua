setProperty('gfGroup.visible', false)

bgStated = {{'musicRoom', 'club/musicRoom', 1510, -1140, 0.75, 0.875},{'elevator', 'club/elevator', -2100, -1250, 0.7, 0.85},{'bar', 'club/bar', -950, -980, 0.85, 0.925},{'clubUpper', 'club/clubUpper', -2500, -2550, 0.8, 0.9},{'clubLower', 'club/clubLower', -2700, -2500, 1.0, 1.0},{'tableCenterRight', 'club/tableCenter', 430, -1500, 0.9, 0.95},{'tableCenterLeft', 'club/tableCenter', -1030, -1500, 0.9, 0.95},{'tableSideRight', 'club/tableCenter', 1580, -2010, 0.9, 0.95},{'tableSideLeft', 'club/tableCenter', -2130, -1810, 0.9, 0.95},{'tableCenter', 'club/clubLower', -2700, -2500, 1.0, 1.0}}
for i = 1, #bgStated do
b = bgStated[i]
makeLuaSprite(b[1], b[2], b[3], b[4])
setScrollFactor(b[1], b[5], b[6])
end

sprites = {{'skid', 'club/crowd/bgUpper/skid', 477, -1583, 0.9, 0.95, 12, false},{'dj', 'club/crowd/bgUpper/dj', 850, -1635, 0.9, 0.95, 8, true},{'gak', 'club/crowd/bgUpper/gak', 1200, -1500, 0.9, 0.95, 12, true},{'jerry', 'club/crowd/bgUpper/jerry', -594, -1655, 0.9, 0.95, 12, false},{'crib', 'club/crowd/bgUpper/crib', 160, -1750, 0.9875, 1.0, 12, false},{'ink', 'club/crowd/bgUpper/ink', -940, -1580, 0.9, 0.95, 12, false},{'gabe', 'club/crowd/bgUpper/gabe', 1320, -2040, 0.9875, 1.0, 12, false},{'krinqle', 'club/crowd/bgUpper/krinqle', 1650, -2240, 0.9875, 1.0, 12, false},{'zibidi', 'club/crowd/bgUpper/zibidi', -170, -1820, 0.9875, 1.0, 12, false},{'binej', 'club/crowd/bgUpper/binej', -2130, -2370, 0.9875, 1, 12, false},{'headdzo', 'club/crowd/bgUpper/headdzo', -2410, -2550, 0.9875, 1, 12, false},{'sinisterbart', 'club/crowd/bgLower/sinisterbart', 250, -840, 0.9625, 1.0, 6, true},{'tvDude', 'club/crowd/bgLower/tvDude', 420, -810, 1.0, 1.0, 24, true},{'tvCat', 'club/crowd/bgLower/tvCat', 20, -725, 1.0, 1.0, 8, true},{'growl', 'club/crowd/bgLower/growl', 680, -950, 1.0, 1.0, 8, false},{'liliy', 'club/crowd/bgLower/liliy', -350, -865, 1, 1, 8, true},{'dog', 'club/crowd/bgLower/dog', 430, -430, 1.0, 1.0, 12, false},{'bunny', 'club/crowd/bgLower/bunny', -595, -760, 1.0, 1.0, 12, false},{'cannon', 'club/crowd/bgLower/cannon', -1300, -1080, 1.0, 1.0, 12, false},{'spacey', 'club/crowd/bgLower/spacey', -1480, -390, 1.0, 1.0, 12, false},{'krink', 'club/crowd/bgLower/krink', 1100, -900, 1.0, 1.0, 24, true},{'blueGhandi', 'club/crowd/bgLower/blueGhandi', 100, -660, 1.0, 1.0, 12, false, 1.1},{'speakersRight', 'club/speakersRight', 1000, -1350, 1.01, 1.01, 12, false, 1.1},{'speakersLeft', 'club/speakersLeft', -1600, -1340, 1.01, 1.01, 12, false, 1.1}}

for i = 1, #sprites do
s = sprites[i]
makeAnimatedLuaSprite(s[1], s[2], s[3], s[4])
setScrollFactor(s[1], s[5], s[6])
addAnimationByPrefix(s[1], 'idle', 'idle', s[7], s[8])
if s[1] ~= 'krink' and s[1] ~= 'liliy' and s[1] ~= 'speakersRight' or s[1] ~= 'speakersLeft' then
addAnimationByPrefix(s[1], 'cheerLeft', 'cheerLeft', 12, false)
addAnimationByPrefix(s[1], 'cheerRight', 'cheerRight', 12, false)
end

if s[1] == 'sinisterbart' or s[1] == 'tvDude' or s[1] == 'tvCat' or s[1] == 'growl' or s[1] == 'cannon' or s[1] == 'spacey' or s[1] == 'bunny' or s[1] == 'dog' then
addAnimationByPrefix(s[1], 'cheer', 'cheer', 24, false)
end
end

makeAnimatedLuaSprite('cribwhat', 'club/crowd/bgUpper/crib', 160, -1750)
setScrollFactor('cribwhat', 0.9875, 1.0)
addAnimationByPrefix('cribwhat', 'stare', 'stare', 1, true)
setProperty('cribwhat.visible', false)

makeAnimatedLuaSprite('peacock', 'club/crowd/bgUpper/peacock', -475, -1720)
setScrollFactor('peacock', 0.9875, 1.0)
addAnimationByPrefix('peacock', 'idle', 'idle', 12, false)
addAnimationByPrefix('peacock', 'cheerLeft', 'cheerLeft', 12, false)
addAnimationByPrefix('peacock', 'cheerRight', 'cheerRight', 12, false)
addAnimationByPrefix('peacock', 'whar', 'whar', 1, true)
addAnimationByPrefix('peacock', 'fling', 'fling', 12, false)
addAnimationByPrefix('peacock', 'hit_screen', 'hit_screen', 1, false)

makeAnimatedLuaSprite('peacockfa', 'club/crowd/bgUpper/peacock', -465, -1720)
setScrollFactor('peacockfa', 0.9875, 1)
addAnimationByPrefix('peacockfa', 'whar', 'whar', 1, true)
setProperty('peacockfa.visible', false)

makeAnimatedLuaSprite('peacockfling', 'club/crowd/bgUpper/peacockanim', -943, -2430)
setScrollFactor('peacockfling', 0.9875, 1)
addAnimationByPrefix('peacockfling', 'flinganim', 'flinganim', 26, false)
setProperty('peacockfling.visible', false)
scaleObject('peacockfling', 0.9, 0.9)

makeAnimatedLuaSprite('peacockf', 'club/crowd/bgUpper/peacock', -475, -520)
setScrollFactor('peacockf', 0, 0)
addAnimationByPrefix('peacockf', 'hit_screen', 'hit_screen', 1, false)
setProperty('peacockf.visible', false)
scaleObject('peacockf', 1.1, 1.1)

makeAnimatedLuaSprite('zibidif', 'club/crowd/bgUpper/zibidi', -318, -1912)
setScrollFactor('zibidif', 0.9875, 1)
addAnimationByPrefix('zibidif', 'slap', 'slap', 24, true)
setProperty('zibidif.visible', false)

makeAnimatedLuaSprite('requiem', 'club/crowd/bgUpper/requiem', -1539, -1905)
setScrollFactor('requiem', 0.9875, 1)
addAnimationByPrefix('requiem', 'idle', 'idle', 12, false)
addAnimationByPrefix('requiem', 'cheer', 'cheer', 12, false)

makeAnimatedLuaSprite('requiemjump', 'club/crowd/bgUpper/requiem', -1579, -2135)
setScrollFactor('requiemjump', 0.9875, 1)
addAnimationByPrefix('requiemjump', 'drop_down', 'drop_down', 12, false)
setProperty('requiemjump.visible',false)

makeAnimatedLuaSprite('alien', 'club/crowd/bgUpper/alien', 1880, -2690)
setScrollFactor('alien', 0.9875, 1)
addAnimationByPrefix('alien', 'idle', 'idle', 12, false)
addAnimationByPrefix('alien', 'cheer', 'cheer', 12, false)

makeAnimatedLuaSprite('guy', 'objects/guy', 2100, -700)
addAnimationByPrefix('guy', '1', '1', 24, true)
setProperty('guy.flipX', true)
setProperty('guy.alpha', 0)
scaleObject('guy', 4.5, 4.5)

makeAnimatedLuaSprite('fgCrowd', 'club/crowd/fgCrowd', -2880, 880)
addAnimationByPrefix('fgCrowd', 'idle', 'idle', 4,true)
addAnimationByPrefix('fgCrowd', 'cheer1', 'cheer1', 1, true)
addAnimationByPrefix('fgCrowd', 'cheer', 'cheer', 1, true)
scaleObject('fgCrowd', 1.1, 1.1)
setScrollFactor('fgCrowd', 1.55, 1.3)
setProperty('fgCrowd.visible',false)

makeAnimatedLuaSprite('perro', 'club/cyn', 0,-4000)
addAnimationByPrefix('perro', 'i', 'idle', 24,true)
scaleObject('perro',1.3,1.3)
setProperty('perro.visible',false)

for _, k in pairs({'musicRoom','elevator','bar','clubUpper','tableCenterRight','tableCenterLeft','tableSideRight','tableSideLeft','dj','gak','skid','jerry','ink','crib','cribwhat','zibidif','peacock','peacockfa','gabe','krinqle','zibidi','requiem','alien','binej','headdzo','requiemjump','clubLower','speakersRight','speakersLeft','sinisterbart','liliy','tvDude','tvCat','bunny','growl','dog','blueGhandi','cannon','krink','spacey','guy'}) do
addLuaSprite(k)
end
for _, j in pairs({'perro','fgCrowd','peacockf','white'}) do
addLuaSprite(j, true)
end
addLuaSprite('peacockfling', true)
setProperty('camHUD.alpha', 0)

spriteX, spriteY = getProperty('krink.x'), getProperty('krink.y')
function onUpdatePost()
setObjectOrder('fgCrowd', getProperty('members.length'))

setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 275)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end
function onUpdate()
setProperty('healthBar.visible', false)
callMethod('krink.setPosition', {spriteX + (math.cos(getSongPosition() / 1000) * 30), spriteY + (math.sin(getSongPosition() / 1000) * 30)})
end

function onCreate()
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
end

function onCreatePost()
hby, scry, ic1y, ic2y = getProperty('healthBar.y'), getProperty('scoreTxt.y'), getProperty('iconP1.y'), getProperty('iconP2.y')
end

function onBeatHit()
isBeat2 = (curBeat % 2 == 0)
isBeat1 = (curBeat % 1 == 0)
if isBeat2 then
playAnim('speakersLeft', 'idle', true)
playAnim('speakersRight', 'idle', true)
setProperty('cutsceneOverlayevent.alpha', 0.2)
doTweenAlpha('wow', 'cutsceneOverlayevent', 0, crochet / 1000 * 1.5, 'expoOut')
end

if supersuperzoomshit and isBeat1 then
triggerEvent('Add Camera Zoom', '0.01', '0.02')
end

if superzoomshit and isBeat2 then
triggerEvent('Add Camera Zoom', '0.06', '0.08')
end

if (crowdbounce and isBeat2) or (crowdbouncesecond and isBeat1) then
crowdY = getProperty('fgCrowd.y')
setProperty('fgCrowd.y', crowdY + 50)
doTweenY('fgCrowdBounce', 'fgCrowd', crowdY, 0.5, 'quartOut')
end

if cheer then
playAnim('tvCat', 'cheer')
if isBeat2 then
for _, c in pairs({'alien','sinisterbart','tvDude','bunny','growl','dog','cannon','spacey'}) do
playAnim(c, 'cheer',true)
end
for _, l in pairs({'dj','binej','skid','jerry','ink','crib','peacock','gabe','krinqle','zibidi','headdzo','blueGhandi'}) do
playAnim(l, 'cheerLeft', true)
end
playAnim('fgCrowd', 'cheer')
else
for _, r in pairs({'dj','binej','skid','jerry','ink','crib','peacock','gabe','krinqle','zibidi','headdzo','blueGhandi'}) do
playAnim(r, 'cheerRight', true)
end
playAnim('fgCrowd', 'cheer1')
end
elseif isBeat2 then
for _, idl in pairs({'skid','jerry','ink','crib','peacock','gabe','krinqle','zibidi','requiem','alien','binej','headdzo','sinisterbart','tvDude','tvCat','bunny','growl','dog','blueGhandi','cannon','spacey','fgCrowd'}) do
playAnim(idl, 'idle')
end
end
end

setProperty('camGame.visible',false)
function onSongStart()
setProperty('camGame.visible',true)
cameraFlash('game','000000',6)
end

function onStepHit()
if curStep == 20 then
doTweenAlpha('camHUDf', 'camHUD', 1, 4)

elseif curStep == 64 then
setProperty('isCameraOnForcedPos', false)
cancelTween('camDownTween')
cancelTween('camDownTweenZoom')

elseif curStep == 304 then
setProperty('defaultCamZoom', 0.45)

elseif curStep == 320 then
setProperty('defaultCamZoom', 0.38)
supersuperzoomshit = true
setProperty('cameraSpeed', 2.5)

elseif curStep == 448 then
setProperty('defaultCamZoom', 0.4)
supersuperzoomshit = false
setProperty('cameraSpeed', 1)

elseif curStep == 440 then
doTweenY('crowdY', 'fgCrowd', -780, 3.2, 'quintOut')
setProperty('fgCrowd.visible',true)

elseif curStep == 463 then
cancelTween('crowdY')
crowdbounce = true

elseif curStep == 704 then
setProperty('defaultCamZoom', 0.42)

elseif curStep == 864 or curStep==866 or curStep==992 or curStep==994 then
setProperty('camGame.zoom',getProperty('camGame.zoom')+0.15)
setProperty('defaultCamZoom',getProperty('defaultCamZoom')+0.15)

elseif curStep == 868 or curStep==996 then
setProperty('defaultCamZoom',getProperty('defaultCamZoom')-0.3)

elseif curStep == 896 then
setProperty('defaultCamZoom', 0.48)
doTweenZoom('zoomTween', 'camGame', 0.48, 3, 'quadInOut')

elseif curStep == 928 then
setProperty('defaultCamZoom', 0.38)

elseif curStep == 1026 then
setProperty('defaultCamZoom', 0.48)
doTweenZoom('zoomTween', 'camGame', 0.48, 3, 'quadInOut')

elseif curStep == 1056 then
setProperty('defaultCamZoom', 0.38)

elseif curStep == 1175 then
setProperty('isCameraOnForcedPos', true)
startTween('sitdownpls', 'camFollow', {x =-1000, y = -1600},2.1, {ease = 'quadInOut'})

elseif curStep == 1201 then
playAnim('requiemjump','drop_down')
setProperty('requiemjump.visible',true)
setProperty('requiem.visible',false)

elseif curStep == 1204 then
startTween('sitdownpls', 'camFollow', {x =-400, y = -300},1.3, {ease = 'quadInOut'})

elseif curStep == 1209 then
removeLuaSprite('requiemjump')
setProperty('gfGroup.visible', true)
triggerEvent('Play Animation', 'drop', 'gf')

elseif curStep == 1278 then
setProperty('defaultCamZoom', 0.4)
doTweenZoom('zoomTween', 'camGame', 0.4, 4, 'cubeInOut')

elseif curStep == 1280 then
setProperty('isCameraOnForcedPos', false)

elseif curStep == 1328 then
doTweenZoom('zoomTween', 'camGame', 0.8, 1.4, 'cubeInOut')
setProperty('defaultCamZoom', 0.8)
if not middlescroll then
for i = 0, 3 do
noteTweenX('playerNote' .. i, i + 4, getPropertyFromGroup('playerStrums', i, 'x') - 315, stepCrochet / 1000 * 14, 'quartInOut')
end
end

elseif curStep == 1332 then
setProperty('blackBG.alpha', 1)
setProperty('blackBG.y', -1320)
doTweenY('blackBGEnter', 'blackBG', 0, crochet / 1000, 'cubeOut')

doTweenAlpha('barAlpha', 'bar', 0, crochet / 1000, 'cubeOut')
doTweenAlpha('iconP1Alpha', 'iconP1', 0, crochet / 1000, 'cubeOut')
doTweenAlpha('iconP2Alpha', 'iconP2', 0, crochet / 1000, 'cubeOut')
doTweenAlpha('fgCrowdAlpha', 'fgCrowd', 0, 0.25, 'quadOut')

elseif curStep == 1338 then
for i = 1, #bgStated do
cmamo = bgStated[i]
setProperty(cmamo[1]..'.visible',false)
end

setProperty('mimiColorized.visible',true)
setProperty('mimiColorizedBG.visible',true)
doTweenX('mimiEnter', 'mimiColorized', getProperty('mimiColorized.x') + 25, stepCrochet / 1000 * 2.5, 'expoOut')

elseif curStep == 1340 then
setProperty('kevinColorized.visible',true)
setProperty('kevinColorizedBG.visible',true)
setProperty('cutsceneBarBottom.visible',true)
setProperty('cutsceneBarTop.visible',true)

elseif curStep == 1342 then
setProperty('requiemColorizedBG.visible',true)
setProperty('requiemColorized.visible',true)
doTweenX('requiemEnter', 'requiemColorized', getProperty('requiemColorized.x') - 25 , stepCrochet / 1000 * 2.5, 'expoOut')

elseif curStep == 1344 then
setProperty('cutsceneOverlayevent.visible', true)

elseif curStep == 1592 then
targetY = downscroll and -100 or 780
targetYIcon = downscroll and -200 or 768
targetYScore = downscroll and -100 or 780
doTweenAlpha('cxon','timeTxt',0,crochet / 1000 * 2,'sineInOut')
doTweenAlpha('cdomn','timeBar',0,crochet / 1000 * 2,'sineInOut')
doTweenY('hb', 'healthBar', targetY, crochet / 1000 * 2, 'sineInOut')
doTweenY('ic1', 'iconP1', targetYIcon, crochet / 1000 * 2, 'sineInOut')
doTweenY('score', 'scoreTxt', targetYScore, crochet / 1000 * 2, 'sineInOut')
doTweenY('ic2', 'iconP2', targetYIcon, crochet / 1000 * 2, 'sineInOut')
doTweenY('barTopTween', 'cutsceneBarTop', -310, crochet / 1000 * 2, 'sineOut')
doTweenY('barBottomTween', 'cutsceneBarBottom', 720, crochet / 1000 * 2, 'sineOut')
doTweenAlpha('overlayBottomAlphaTween', 'cutsceneOverlayBottom', 1, crochet / 1000 * 1.9, 'expoIn')
for i = 0, 3 do
doTweenAlpha('playerNoteTween'..i, 'playerStrums.members['..i..']', 0, crochet / 1000 * 2, 'quartIn')
end

elseif curStep == 1599 then
startVideo('midsong_2',false,true)
setObjectCamera('videoCutscene','hud')
setObjectOrder('videoCutscene')

elseif curStep == 1600 then
setProperty('cutsceneOverlayevent.visible', false)
setProperty('isCameraOnForcedPos', false)
removeLuaSprite('requiemColorized')
removeLuaSprite('kevinColorized')
removeLuaSprite('mimiColorized')
removeLuaSprite('requiemColorizedBG')
removeLuaSprite('kevinColorizedBG')
removeLuaSprite('mimiColorizedBG')
setProperty('cutsceneOverlayBottom.alpha', 1)
cancelTween('overlayBottomAlphaTween') 
doTweenAlpha('overlayBottomFade', 'cutsceneOverlayBottom', 0, crochet / 1000 * 3, 'quartOut')
for i = 0, 3 do
setPropertyFromGroup('playerStrums', i, 'alpha', 0.0001)
end

elseif curStep == 1624 then
doTweenAlpha('overlayBottomTween', 'cutsceneOverlayBottom', 1, crochet / 1000 * 2, 'quartIn')

elseif curStep == 1632 then
doTweenAlpha('overlayBottomTween', 'cutsceneOverlayBottom', 0.0001, crochet / 1000 * 3, 'quartOut')
elseif curStep == 1714 then
if middlescroll then
for i = 0, 3 do
doTweenAlpha('xd'..i, 'playerStrums.members['..i..']', 1, crochet / 1000 * 5, 'quintOut')
end
else
for i = 0, 3 do 
note = getPropertyFromGroup('playerStrums', i, 'x') + 315 + 500
offset = middlescroll and 1000 or 500
setPropertyFromGroup('playerStrums', i, 'x', note) 
doTweenX('playerNoteTween'..i, 'playerStrums.members['..i..']', note - offset, crochet / 1000 * 5, 'quintOut')
setPropertyFromGroup('playerStrums', i, 'alpha', 1)
end
end

elseif curStep == 1720 then
for i = 1, #bgStated do
cmamo = bgStated[i]
setProperty(cmamo[1]..'.visible',true)
end

elseif curStep == 1728 then
doTweenAlpha('barAlpha', 'bar', 1, crochet / 1000, 'cubeOut')
doTweenAlpha('iconP1Alpha', 'iconP1', 1, crochet / 1000, 'cubeOut')
doTweenAlpha('iconP2Alpha', 'iconP2', 1, crochet / 1000, 'cubeOut')
doTweenAlpha('fgCrowdAlpha', 'fgCrowd', 1, crochet / 1000, 'cubeOut')

setProperty('defaultCamZoom', 0.65)
doTweenZoom('zoomSmooth', 'camGame', 0.65, 0.004, 'cubeInOut')
cancelTween('overlayTopTween') 
setProperty('cutsceneOverlayTop.alpha', 1)
removeLuaSprite('cutsceneBarTop')
removeLuaSprite('cutsceneBarBottom')
doTweenAlpha('overlayTopFade', 'cutsceneOverlayTop', 0, crochet / 1000 * 3, 'quartOut')
setProperty('blackBG.alpha', 0)
doTweenAlpha('con','timeTxt',1,crochet / 1000 * 4,'cubeOut')
doTweenAlpha('comn','timeBar',1,crochet / 1000 * 4,'cubeOut')
doTweenY('hb', 'healthBar',hby, crochet / 1000 * 4, 'cubeOut')
doTweenY('ic1', 'iconP1', ic1y, crochet / 1000 * 4, 'cubeOut')
doTweenY('score', 'scoreTxt', scry, crochet / 1000 * 4, 'cubeOut')
doTweenY('ic2', 'iconP2', ic2y, crochet / 1000 * 4, 'cubeOut')

elseif curStep == 1729 then
doTweenZoom('zoomSmooth', 'camGame', 0.45, 2, 'cubeOut')
setProperty('defaultCamZoom', 0.45)

elseif curStep == 1790 then
doTweenZoom('zoomSmooth', 'camGame', 0.6, 1.2, 'cubeIn')
setProperty('defaultCamZoom', 0.6)

elseif curStep == 1792 then
doTweenAlpha('blackFadeTo1', 'blackBG1', 1, (60 / 150), 'expoIn')

elseif curStep == 1798 then
callMethod('camFollow.setPosition', {-1500, -2000})

elseif curStep == 1799 then
cheer = true
setProperty('camGame.zoom', 0.65)
setProperty('defaultCamZoom', 0.65)

elseif curStep == 1800 then
setProperty('cameraSpeed', 1900)
setProperty('isCameraOnForcedPos', true)
cancelTween('zoomSmooth')
cancelTween('camDownTween')
setProperty('blackBG1.alpha', 0)
doTweenAlpha('blackFadeTo1', 'blackBG1', 1, (60 / 150), 'expoIn')

elseif curStep == 1804 then
setProperty('blackBG1.alpha', 1)
setProperty('defaultCamZoom', 0.7)
doTweenZoom('zoomSmooth', 'camGame', 0.7, 0.0004)

elseif curStep == 1807 then
callMethod('camFollow.setPosition', {1350, -1800})

elseif curStep == 1808 then
setProperty('blackBG1.alpha', 0)
doTweenAlpha('blackFadeTo1_2', 'blackBG1', 1, (60 / 150), 'expoIn') 

elseif curStep == 1812 then
setProperty('blackBG1.alpha', 1)
setProperty('camGame.zoom',0.75)
setProperty('defaultCamZoom', 0.75)

elseif curStep == 1815 then
callMethod('camFollow.setPosition', {0, -1550})

elseif curStep == 1816 then
setProperty('blackBG1.alpha', 0.0001)
doTweenAlpha('blackFadeTo1_3', 'blackBG1', 1, (60 / 150), 'expoIn')

elseif curStep == 1820 then
setProperty('blackBG1.alpha', 1)
cheer = false
callMethod('camFollow.setPosition', {500, -275})

elseif curStep == 1824 then
doTweenAlpha('blackFadeOut', 'blackBG1', 0.0001, (60 / 150) * 2, 'quartOut')
doTweenZoom('zoomSmooth1', 'camGame', 0.65, 1, 'quartOut')
setProperty('defaultCamZoom', 0.65)
startTween('camMove', 'camGame.scroll', {x = 150, y = -450}, ((1856 - 1825) * getPropertyFromClass('backend.Conductor', 'stepCrochet')) / 1000, {ease = 'sineInOut'})
setProperty('cameraSpeed', 1)
setProperty('isCameraOnForcedPos', true)

elseif curStep == 1831 then
cancelTween('zoomSmooth1')
doTweenZoom('zoomSmooth', 'camGame', 1.05, 4, 'cubeInOut')
setProperty('defaultCamZoom', 1.05)

elseif curStep == 1840 then
setProperty('guy.alpha', 1)
doTweenX('guyguy', 'guy', -2000, 0.666)

elseif curStep == 1855 then
cheer = true
crowdbounce = false
crowdbouncesecond = true
removeLuaSprite('guy')
removeLuaSprite('blackBG1')
cancelTween('zoomSmooth')

elseif curStep == 1856 then
yPositions = {tvCat = -790, tvDude = -770, dog = -420, growl = -930, bunny = -790, blueGhandi = -680, cannon = -1200}
for k, v in pairs(yPositions) do
setProperty(k .. '.y', v)
end
setProperty("bunny.x", -640) 
setProperty("cannon.x", -1400)
cancelTween('zoomSmooth')
cancelTween('zoomSmooth1')
elseif curStep == 1870 then
setProperty('isCameraOnForcedPos', true)

elseif curStep == 1920 then
setProperty('isCameraOnForcedPos', false)

elseif curStep == 2047 then
setProperty('isCameraOnForcedPos', true)
doTweenZoom('zoomSmooth', 'camGame', 0.58, 3, 'cubeInOut')
startTween('camDownTweenA', 'camFollow', {x = -10, y = -1600}, 3.5, {ease = 'quadInOut'})
setProperty('defaultCamZoom', 0.58)

elseif curStep == 2070 then
cancelTween('zoomSmooth')
doTweenZoom('zoomSmooth1', 'camGame', 0.42, 3, 'cubeInOut')
setProperty('defaultCamZoom', 0.42)

elseif curStep == 2100 then
setProperty('zibidi.visible', false)
setProperty('zibidif.visible', true)
playAnim('zibidif','slap', true)

elseif curStep == 2103 then
setProperty("peacock.visible", false)
setProperty("peacockfa.visible", true)

elseif curStep == 2107 then
setProperty("peacockfa.visible", false)
setProperty('peacockfling.visible', true)
playAnim("peacockfling", "flinganim", false)

elseif curStep == 2112 then
setProperty('peacockfling.visible', false)
setProperty("peacockf.visible", true)
camon = true
setProperty('cribwhat.visible', true)
setProperty('crib.visible', false)
triggerEvent('Screen Shake', '0.25, 0.025', '0.43')
supersuperzoomshit = true
setProperty("zibidi.visible", true)
setProperty("zibidif.visible", false)

elseif curStep == 2118 then
doTweenY('c', 'peacockf', 1900, 6, 'quadIn')
doTweenAngle('ca', 'peacockf', -40, 4.2, 'quadIn')

elseif curStep == 2134 then
cancelTween('c')
cancelTween('ca')
doTweenY('caa', 'peacockf', 3900, 0.9, 'quadIn')
doTweenAngle('caaa', 'peacockf', -40, 0.75, 'quadIn')

elseif curStep == 2144 then
doTweenY('perrito miau', 'perro', -1600, 3.5, 'quadInOut')
setProperty('perro.visible',true)
doTweenY('camDownTween', 'camFollow', -300, 3.5, 'quadInOut')
doTweenZoom('camDownTweenZoom', 'camGame', 0.38, 3.5, 'quadInOut')
setProperty('defaultCamZoom', 0.38)

elseif curStep == 2176 then
setProperty('cameraSpeed', 1)
cancelTween('camDownTweenZoom')
setProperty('defaultCamZoom', 0.38)

elseif curStep == 2192 then
setProperty('defaultCamZoom', 0.41)

elseif curStep == 2208 then
setProperty('defaultCamZoom', 0.44)

elseif curStep == 2228 then
doTweenX('camDownTweenaaa', 'camFollow', 500, 1, 'cubeIn')
setProperty('defaultCamZoom', 0.36)

elseif curStep == 2234 then
doTweenZoom('zoomTween', 'camGame', 0.7, 1, 'cubeIn')
setProperty('defaultCamZoom', 0.7)
doTweenAlpha('overlayBottomTween', 'cutsceneOverlayTop', 1.0, crochet / 1000 * 1.3, 'quartIn')

elseif curStep == 2239 then
setProperty('camZooming', false)
startVideo('outrocuthd',false,true)
supersuperzoomshit = false
cancelTween('zoomTween')
setProperty('cutsceneOverlayTop.alpha', 1)
doTweenAlpha('overlayTopFade', 'cutsceneOverlayTop', 0, crochet / 1000 * 4, 'quartOut')
setProperty('camHUD.alpha', 0)
end
end

function onPause()
if getProperty('videoCutscene') == nil then return end
callMethod('videoCutscene.pause')
end

function onResume()
if getProperty('videoCutscene') == nil then return end
callMethod('videoCutscene.resume')
end