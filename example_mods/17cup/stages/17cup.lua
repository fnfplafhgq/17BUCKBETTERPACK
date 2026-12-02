function onCreate()
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite('censor', 'thugWords', 215, 515)
    addLuaSprite('censor', true)
    setProperty('censor.visible', false)
    
    makeAnimatedLuaSprite('readyW', 'readyW', 0, 0)
	scaleObject('readyW', 2.5, 2.5)
	setObjectCamera('readyW', 'other')
	addAnimationByPrefix('readyW', 'ready', 'ready', 24, false)
	setProperty('readyW.visible', false)
	addLuaSprite('readyW', true)
    
    makeLuaSprite('flash', 'stages/flash', 0, 0)
    setObjectCamera('flash', 'other')
    addLuaSprite('flash', false)
    setProperty('flash.alpha', 0)
    setBlendMode('flash', 'add')
    
    makeLuaSprite('blackShit')
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    screenCenter('blackShit')
    setObjectCamera('blackShit', 'other')
    addLuaSprite('blackShit', true)
    
    setProperty('skipArrowStartTween', true)
    setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 3 then
setAchievementScore('final', 4)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onStepHit()
if curStep == 124 then
addAchievementScore('cup', 1)
if getAchievementScore('cup') == 10 then
unlockAchievement('cup')
        end
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 380)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 253)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onSongStart()
startVideo('cup', false, false, false, true)
end

function onEvent(eventName,value1,value2)
if eventName == 'Set GF Speed' then
if value1 == 'ready' then
setProperty('readyW.visible', true)
playAnim('readyW', 'ready', true)
elseif value1 == 'readyKill' then
setProperty('readyW.visible', false)
end

if value1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, value2, 'linear')
end

if value1 == 'b' then
      setProperty('isCameraOnForcedPos', false)
      triggerEvent('Set Cam Zoom Tween', '0.85', '1,sineInOut')
elseif value1 == 'bf' then
      setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 600, 1, 'sineInOut')
         triggerEvent('Set Cam Zoom Tween', '0.7', '1,sineInOut')
elseif value1 == 'bfSlow' then
      setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 1050, 5, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 550, 5, 'sineInOut')
         triggerEvent('Set Cam Zoom Tween', '1', '5,sineInOut')
         
elseif value1 == 'censorCupShow' then
      setProperty('censor.visible', true)
      setProperty('censor.x', 300)
      setProperty('censor.y', 475)
      doTweenY('censorTweenY', 'censor', 480, 0.25, 'expoOut')
elseif value1 == 'censorCupKill' then
      setProperty('censor.visible', false)
      
elseif value1 == 'censorMugShow' then
      setProperty('censor.visible', true)
      setProperty('censor.x', 1155)
      setProperty('censor.y', 585)
      doTweenY('censorTweenY', 'censor', 590, 0.25, 'expoOut')
elseif value1 == 'censorMugKill' then
      setProperty('censor.visible', false)
      
elseif value1 == 'blackGoes' then
      doTweenAlpha('blackAlpha', 'blackShit', 0, 1, 'linear')
        end
    end
end