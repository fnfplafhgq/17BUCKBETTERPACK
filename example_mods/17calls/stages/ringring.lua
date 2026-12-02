local dir = 'RINGTONE/'

--ASSET NAMES: AWESOMELINES, bg_phase1, blackbfbg, fallbars, HEART, heartloop, heartloop4, separate (bar/outlinebar), whitebfbg, windowcity, windowtree
--12

function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))
makeLuaSprite('bg_phase1', dir .. 'bg_phase1', 250, 0)

    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)

--setProperty('bg_phase1.alpha',0.5)
scaleObject('bg_phase1',1.2,1.2)
setScrollFactor('bg_phase1', 1, 1)

makeLuaSprite('whitebfbg', dir .. 'whitebfbg2', 1230, 145)
setScrollFactor('whitebfbg', 1, 1)

makeLuaSprite('blackbfbg', dir .. 'blackbfbg', 1250, 600)
setScrollFactor('blackbfbg', 1, 1)

makeLuaSprite('windowcity', dir .. 'windowcity', 980, 130)
setScrollFactor('windowcity', 0.3, 0.3)

makeLuaSprite('windowtree', dir .. 'windowtree', 1350, 140)
setScrollFactor('windowtree', 0.75, 0.75)

makeLuaSprite('HEART', dir .. 'HEART', 0, 0)
setScrollFactor('HEART', 1, 1)

makeAnimatedLuaSprite('AWESOMELINES', dir .. 'AWESOMELINES', 537, -20)
addAnimationByPrefix('AWESOMELINES', 'bop', 'AWESOMELINES', 24, false)
setScrollFactor('AWESOMELINES', 1, 1)

makeAnimatedLuaSprite('separate', dir .. 'separate', 1200, -75)
addAnimationByPrefix('separate', 'bop', 'bar', 24, true)
setScrollFactor('separate', 1, 1)

makeAnimatedLuaSprite('separate2', dir .. 'separate', 1200, -75)
addAnimationByPrefix('separate2', 'bop', 'outlinebar', 24, true)
setScrollFactor('separate2', 1, 1)
scaleObject('separate2',1,1.3)
scaleObject('separate',1,1.3)

makeAnimatedLuaSprite('fallbars', dir .. 'fallbars', 60, 0)
addAnimationByPrefix('fallbars', 'bop', 'fallbars', (flashingLights and 48 or 9), true)
setScrollFactor('fallbars', 0.6, 0.6)

makeAnimatedLuaSprite('fallbars2', dir .. 'fallbars', 380, 0)
addAnimationByPrefix('fallbars2', 'bop', 'fallbars', (flashingLights and 24 or 7), true)
setProperty('fallbars2.alpha',0.5)
setScrollFactor('fallbars2', 1.2, 1.2)

scaleObject('fallbars',3.2,2.6)
scaleObject('fallbars2',2.4,2.4)

makeAnimatedLuaSprite('heartloop', dir .. 'heartloop', 640, -600)
scaleObject('heartloop',4,4)
addAnimationByPrefix('heartloop', 'bop', 'heartloop', (flashingLights and 60 or 20), true)
setScrollFactor('heartloop', 1, 1)

makeAnimatedLuaSprite('heartloop4', dir .. 'heartloop4', 480, -600)
scaleObject('heartloop4',2,2)
addAnimationByPrefix('heartloop4', 'bop', 'heartloop4', (flashingLights and 45 or 15), true)
setScrollFactor('heartloop4', 1, 1)

addLuaSprite('windowcity',false)
addLuaSprite('windowtree',false)
addLuaSprite('bg_phase1',false)

addLuaSprite('heartloop',false)
addLuaSprite('fallbars2',false)
addLuaSprite('fallbars',true)
addLuaSprite('HEART',false)

addLuaSprite('AWESOMELINES',false)
addLuaSprite('heartloop4',false)
addLuaSprite('blackbfbg',false)
addLuaSprite('separate2',true)

addLuaSprite('whitebfbg',false)
addLuaSprite('separate',true)

makeLuaSprite('flash', 'stages/flash', 0, 0)
setObjectCamera('flash', 'other')
addLuaSprite('flash', false)
setProperty('flash.alpha', 0)
setBlendMode('flash', 'add')

makeLuaSprite('border','',0,0)
makeGraphic('border',screenWidth,350,'000000')
addLuaSprite('border',true)
setProperty('border.alpha', 0)
setObjectCamera('border','other')

makeLuaSprite('border2','',0,350)
makeGraphic('border2',screenWidth,400,'000000')
addLuaSprite('border2',true)
setProperty('border2.alpha', 0)
setObjectCamera('border2','other')

setProperty('gf.visible', false)
setProperty('skipArrowStartTween', true)
setProperty('skipCountdown', true)
setProperty('camHUD.alpha', 0)

for i,v in next, {'heartloop', 'fallbars2', 'fallbars', 'HEART', 'AWESOMELINES', 'heartloop4', 'blackbfbg', 'separate2', 'whitebfbg', 'separate'} do
setProperty(v .. '.visible', false)
end
end

function onEndSong()
if getAchievementScore('final') == 15 then
setAchievementScore('final', 16)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)

if curStep < 800 then
setObjectOrder('dadGroup', 50)
end
if curStep > 800 and curStep < 1600 then
setObjectOrder('dadGroup', 5)
end
if curStep == 1599 then
setProperty('border.y', 0)
setProperty('border2.y', 350)
end
if curStep > 1600 then
setObjectOrder('dadGroup', 50)
    end
end

function onSongStart()
startVideo('RINGTONE_CUTSCENE', false, false, false, true)
end

function byebye()
doTweenY('mdmwg', 'border', -600, 0.8, 'cubeinout')
doTweenY('mdmg', 'border2', 900, 0.8, 'cubeinout')
end

function onBeatHit()
if curBeat % 1 == 0 then
objectPlayAnimation('AWESOMELINES', 'bop', true)
end

if curBeat == 1 then
setProperty('border.alpha', 1)
setProperty('border2.alpha', 1)
end

if curBeat == 69 then
byebye()
end

if curBeat == 200 then -- FALLING PHASE
setProperty('strumBarC.alpha', 0)
setProperty('camGame.bgColor', getColorFromHex('000000'))
setObjectCamera('boyfriend','camGame')
setProperty('windowcity.visible',false)
setProperty('windowtree.visible',false)
setProperty('bg_phase1.visible',false)

for i,v in next, {'heartloop', 'fallbars2', 'fallbars', 'HEART'} do
setProperty(v .. '.visible', true)
end

doTweenAlpha('heartbye','HEART',0.001,0.6,'linear')
end

if curBeat == 271 then -- HEART FLASH
setProperty('HEART.alpha',1)
end

if curBeat == 272 then -- orbeatz type shit PHASE
--setProperty('boyfriend.x',1170)
--setProperty('boyfriend.y',60)
removeLuaSprite('heartloop')
removeLuaSprite('fallbars')
removeLuaSprite('fallbars2')

removeLuaSprite('HEART')
for i,v in next, {'AWESOMELINES','heartloop4','blackbfbg','separate2'} do
setProperty(v .. '.visible', true)
end
end

if curBeat == 336 then -- sideview PHASE
--setProperty('boyfriend.x',1170)
--setProperty('boyfriend.y',60)
setProperty('camGame.bgColor', getColorFromHex('FFFFFF'))
removeLuaSprite('separate2')
removeLuaSprite('blackbfbg')
removeLuaSprite('AWESOMELINES')
removeLuaSprite('heartloop4')

for i,v in next, {'whitebfbg', 'separate'} do
setProperty(v .. '.visible', true)
end
end

if curBeat == 401 then -- normal PHASE
doTweenY('mdmwg', 'border', -600, 0.5, 'cubeinout')
doTweenY('mdmg', 'border2', 900, 0.5, 'cubeinout')
setProperty('strumBarC.alpha', 0.15)
setProperty('windowcity.visible',true)
setProperty('windowtree.visible',true)
setProperty('bg_phase1.visible',true)
setProperty('boyfriend.x',500)
setProperty('boyfriend.y',-55)
setObjectCamera('boyfriend','camOther')
removeLuaSprite('whitebfbg')
removeLuaSprite('separate')
end

if curBeat == 528 then -- black
setObjectCamera('boyfriend','camGame')
setProperty('camGame.alpha',0.001)
end
end

function onDestroy()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onCreatePost()
setProperty('camFollow.x', 1055)
setProperty('camFollow.y', 350)
setProperty('boyfriend.x',500)
setProperty('boyfriend.y',-55)
noteTweenX('byebye1',0,-545,0.001,'linear')
noteTweenX('byebye2',1,-545,0.001,'linear')
noteTweenX('byebye3',2,-545,0.001,'linear')
noteTweenX('byebye4',3,-545,0.001,'linear')
setObjectCamera('boyfriend','camOther')
setObjectCamera('HEART','other')
screenCenter('HEART')

if downscroll then
setProperty('bar.y', -60)
    end
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 275)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onEvent(n,v1,params)
if n  == 'Set GF Speed' then
if v1 == 'strumPos' then
local offset = 125
local X, Y = params:match("([^,]+),([^,]+)");
for i = 0,3 do
			setPropertyFromGroup('strumLineNotes',i,'x',X + i*offset)
setPropertyFromGroup('strumLineNotes', i, 'y', Y)
    end
end

if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
elseif v1 == 'midCam' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 1055, 0.01, 'linear')
         doTweenY('tweenY', 'camFollow', 350, 0.01, 'linear')
elseif v1 == 'midCam1' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '0.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 1150, 0.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 600, 0.1, 'smootherStepInOut')
elseif v1 == 'midCam2' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 1280, 0.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 400, 0.1, 'smootherStepInOut')
end

if v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, params, 'linear')
end

if v1 == 'hudBack' then
doTweenAlpha('camHUDAlpha', 'camHUD', 1, 0.5, 'linear')
        end
    end
end