function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))

    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite('blackShit', '', -1100, -500)
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    addLuaSprite('blackShit', false)
    setObjectOrder('blackShit', getObjectOrder('dadGroup') - 1)
    setProperty('blackShit.alpha', 0)
    
    makeLuaSprite("vig", "vignette", 0, 0)
    addLuaSprite("vig", true)
    setObjectCamera('vig', 'other')
    setProperty("vig.alpha", 0)
    
    setProperty('gf.visible', false)
    setProperty('skipArrowStartTween', true)
    setProperty('skipCountdown', true)
end

function onEndSong()
if getAchievementScore('final') == 8 then
setAchievementScore('final', 9)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onCreatePost()
setProperty('dad.x', getProperty('dad.x') - 200)

if downscroll then
setProperty('bar.y', -60)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 375)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 265)
setProperty('iconP2.y', getProperty('bar.y') + 77)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'blackOn' then
doTweenAlpha('blackAlpha', 'blackShit', 0.65, 18, 'quadInOut')
doTweenAlpha('vigAlpha', 'vig', 1, 21, 'quadInOut')
elseif v1 == 'blackOff' then
doTweenAlpha('blackAlpha', 'blackShit', 0, 0.5, 'linear')
doTweenAlpha('vigAlpha', 'vig', 0, 0.5, 'linear')
elseif v1 == 'blackOnFast' then
setObjectCamera('blackShit', 'other')
setProperty('blackShit.alpha', 1)
elseif v1 == 'hudFadeOut' then
doTweenAlpha('camHUDAlpha', 'camHUD', 0.25, 11, 'quadInOut')
elseif v1 == 'hudFadeIn' then
doTweenAlpha('camHUDAlpha', 'camHUD', 1, 1, 'quadOut')
end

if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
elseif v1 == 'midCam' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.6', '1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 180, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 250, 1, 'smootherStepInOut')
elseif v1 == 'midCamBf' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.6', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 0, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 325, 1.1, 'smootherStepInOut')
elseif v1 == 'dad' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', -150, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 350, 1.1, 'smootherStepInOut')
elseif v1 == 'dadSlow' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '1.2,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', -150, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 350, 1.1, 'smootherStepInOut')
elseif v1 == 'bf' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 450, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 300, 1.1, 'smootherStepInOut')
elseif v1 == 'bfHud' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 450, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 300, 1.1, 'smootherStepInOut')
         doTweenAlpha('hudTweenAlpha', 'camHUD', 0, 1.15, 'smootherStepInOut')
elseif v1 == 'bfSlow' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '2.6,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 450, 2.5, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 300, 2.5, 'smootherStepInOut')
        end
    end
end