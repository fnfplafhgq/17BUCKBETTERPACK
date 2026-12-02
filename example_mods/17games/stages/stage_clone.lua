function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))

    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite('flash', 'stages/flash', 0, 0)
    setObjectCamera('flash', 'other')
    addLuaSprite('flash', false)
    setProperty('flash.alpha', 0)
    setBlendMode('flash', 'add')
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    addLuaSprite('blackShitOther', true)
    
    setProperty('gf.visible', false)
    setProperty('skipArrowStartTween', true)
    setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onSongStart()
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 1, 'linear')
end

function onEndSong()
if getAchievementScore('final') == 14 then
setAchievementScore('final', 15)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 390)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 285)
setProperty('iconP2.y', getProperty('bar.y') + 65)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, v2, 'linear')
end

if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
elseif v1 == 'midCam' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.55', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 590, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 460, 1, 'smootherStepInOut')
elseif v1 == 'bf1' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.6', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 490, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 500, 1, 'smootherStepInOut')
elseif v1 == 'dad' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.7', '1.6,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 350, 1.5, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 470, 1.5, 'smootherStepInOut')
elseif v1 == 'dadFast' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.8', '0.52,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 350, 0.5, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 470, 0.5, 'smootherStepInOut')
elseif v1 == 'bf' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.7', '1.4,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 800, 1.3, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 550, 1.3, 'smootherStepInOut')
elseif v1 == 'bf2' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.8', '2.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 800, 2, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 550, 2, 'smootherStepInOut')
        end
    end
end
