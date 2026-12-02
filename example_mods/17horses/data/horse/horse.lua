setProperty('camHUD.alpha', 0)
setScrollFactor('gfGroup', 0.8, 0.8)

makeLuaSprite('blackScreen',nil, -1000, -700)
makeGraphic('blackScreen',1,1,'000000')
scaleObject('blackScreen',1980*2.1,1080*2.1)
setScrollFactor('blackScreen', 0, 0)
addLuaSprite('blackScreen', true)

makeLuaText('texto', 'asfijkrba', 600,0, 660)
setTextSize('texto', 30)                     
setTextAlignment('texto', 'center')
screenCenter('texto','x')
setScrollFactor('texto', 0, 0)
setTextColor('texto', '6F9100')
addLuaText('texto')
setObjectCamera('texto','other')
setProperty('texto.visible', false)

makeAnimatedLuaSprite('slideskull','songs/horse/slideskull',-1300)
addAnimationByPrefix('slideskull','slideskull','slideskull', 27, false)
setScrollFactor('slideskull',0, 0)
setProperty('slideskull.visible', false)
addLuaSprite('slideskull', true)

makeAnimatedLuaSprite('slidegrowl','songs/horse/slidegrowl',900)
addAnimationByPrefix('slidegrowl','slidegrowl','slidegrowl', 27, false)
setScrollFactor('slidegrowl',0, 0)
setProperty('slidegrowl.visible', false)
addLuaSprite('slidegrowl', true)

makeLuaSprite('cutsceneBarBottom',nil, 1880, 720)
makeGraphic('cutsceneBarBottom', 1, 1, '000000') 
addLuaSprite('cutsceneBarBottom', true)
setScrollFactor('cutsceneBarBottom', 0, 0)
scaleObject('cutsceneBarBottom',1580*1.5,199*1.5)

makeLuaSprite('benjaesputo','gowl',-270,-50)
addLuaSprite('benjaesputo',true)
setProperty('benjaesputo.visible',false)

function onCreate()
makeLuaSprite('gradient',nil,0,-400)
loadGraphic(createGrad(2,800,808080,808080))
screenCenter('gradient','X')
scaleObject('gradient',2000,1,false)
setScrollFactor('gradient',0,0)
addLuaSprite('gradient')
end

function createGrad(width,height,leftColor,rightColor)
runHaxeCode([[
import flixel.util.FlxGradient;
getLuaObject('gradient').pixels = FlxGradient.createGradientBitmapData(]]..tonumber(width)..[[, ]]..tonumber(height)..[[, [0xFF]]..leftColor..[[, 0x00]]..rightColor..[[], 1,90);
]])
end

function onSongStart()
setProperty('defaultCamZoom',0.6)
doTweenAlpha('h','blackScreen', 0 , 0.533,'expoOut')
end

function onStepHit()
if curStep == 14 then
doTweenX('cutsceneBarBottomt','cutsceneBarBottom', -480, 0.49, 'expoOut')

elseif curStep == 16 then
doTweenAlpha('q','blackScreen', 0.677, 0.533,'expoOut')
playAnim('slidegrowl','slidegrowl', true)
setProperty('slidegrowl.visible', true)
setProperty('texto.visible', true)

elseif curStep == 32 then
playAnim('slideskull','slideskull', true)
setProperty('slideskull.visible', true)
setTextString('texto','Turn this one UP')
setTextColor('texto', 'FFFFFF')

elseif curStep == 46 then
setTextString('texto','asfijkrba')
setTextColor('texto', '6F9100')

elseif curStep == 54 then
doTweenX('slidingG','slideskull', -1900, 0.59, 'quartIn')
doTweenX('slidingS','slidegrowl', 1500, 0.57, 'quartIn')

elseif curStep == 64 then
setProperty('isCameraOnForcedPos', false)
doTweenAlpha('s','blackScreen', 0 , 0.533,'expoOut')
doTweenX('r','cutsceneBarBottom', 1880, 0.49, 'expoOut')
doTweenAlpha('j','camHUD', 1, 0.333)
removeLuaSprite('texto')
doTweenAlpha('grd','gradient',0,1,'quadOut')

elseif curStep == 256 then
setProperty('defaultCamZoom', 0.67)
superzoomshit = true
doTweenAlpha('grcd','gradient',0.67,1.2,'quadOutIn')

elseif curStep == 384 then
setProperty('defaultCamZoom', 0.57)
supersuperzoomshit = true
superzoomshit = false
doTweenAlpha('rd','gradient',0.9,1,'quadOutIn')

elseif curStep == 480 then
doTweenAlpha('rd','gradient',0.2,1.2,'expoIn')

elseif curStep == 512 then
doTweenAlpha('rdd','gradient',1,1.42,'expoIn')

elseif curStep == 640 then
doTweenAlpha('rdd','gradient',0,12,'circIn')
setProperty('defaultCamZoom', 0.67)
supersuperzoomshit = false
superzoomshit = false

elseif curStep == 948 then
setProperty('gradient.alpha',0.35)

elseif curStep == 950 then
setProperty('gradient.alpha',0.7)

elseif curStep == 956 then
setProperty('gradient.alpha',1)

elseif curStep == 960 then
doTweenAlpha('rdd','gradient',0.5,1,'circInOut')

elseif curStep == 768 then
setProperty('defaultCamZoom', 0.69)
superzoomshit = true

elseif curStep == 768 then
setProperty('defaultCamZoom', 0.62)
superzoomshit = false

elseif curStep == 690 then
superzoomshit = true

elseif curStep == 1016 then
setProperty('dad.visible',false)
setProperty('boyfriend.visible',false)
setProperty('benjaesputo.visible',true)
setProperty('gradient.alpha',1)
setProperty('camGame.zoom',getProperty('camGame.zoom')+0.5)
superzoomshit = false

elseif curStep == 1024 then
removeLuaSprite('benjaesputo')
setProperty('dad.visible',true)
setProperty('boyfriend.visible',true)
setProperty('defaultCamZoom', 0.59)
supersuperzoomshit = true
doTweenAlpha('rddbo','gradient',0.5,1,'circInOut')

elseif curStep == 1152 then
setProperty('defaultCamZoom', 0.69)
superzoomshit = true
supersuperzoomshit = false

elseif curStep == 1408 then
doTweenAlpha('radd','gradient',0,8,'expoOut')

elseif curStep == 1536 then
setProperty('gradient.alpha',1)
cameraFlash('game','000000',0.25)

elseif curStep == 1568 then
doTweenAlpha('rddd','gradient',0,1,'expoInOut')
end
end

function onBeatHit()
if supersuperzoomshit then 
if curBeat % 1 == 0 then 
triggerEvent('Add Camera Zoom', '0.012', '0.035')
end
end

if superzoomshit then 
if curBeat % 2 == 0 then 
triggerEvent('Add Camera Zoom', '0.012', '0.035')
end
end
end

function onTweenCompleted(t)
if t== 'slidingG' then
removeLuaSprite('slideskull')
removeLuaSprite('slidegrowl')

elseif t== 's' then
removeLuaSprite('blackScreen')
removeLuaSprite('cutsceneBarBottom')
end
end

function onStartCountdown()
if not pl then
pl = true
startVideo('intro')
return Function_Stop
end
end