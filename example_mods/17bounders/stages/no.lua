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
    
setProperty('gf.visible', false)
setProperty('skipCountdown', true)
end

function onCreatePost()
setProperty('camGame.height', screenHeight + getPadding('height'))
setProperty('camGame.width', screenWidth + getPadding('width'))
    
if downscroll then
setProperty('bar.y', -60)
    end
end

local function getPadding(field)
    local maxValue = 0
    for _, segment in ipairs(segments) do
        local value = segment[field] or segment.height
        if value > maxValue then
            maxValue = value
        end
    end
    return maxValue
end

function onEndSong()
if getAchievementScore('final') == 9 then
setAchievementScore('final', 10)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onSongStart()
precacheImage('stages/cortibound/earthbound_bg', true)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 400)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 275)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onStepHit()
if curStep == 1088 then
        doTweenAngle('camGameAngle', 'camGame', 360, (stepCrochet / 1000) * (1152 - curStep), 'quartInOut')
triggerEvent('Set Cam Zoom Tween', 1.5, 5)
    end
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
         triggerEvent('Set Cam Zoom Tween', '0.6', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 180, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 375, 1, 'smootherStepInOut')
elseif v1 == 'midCamBf' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.6', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 250, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 375, 1, 'smootherStepInOut')
elseif v1 == 'dad' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 100, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 400, 1, 'smootherStepInOut')
elseif v1 == 'dadSlow' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 100, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 400, 1.1, 'smootherStepInOut')
elseif v1 == 'dadZoom' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.7', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 100, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 400, 1.1, 'smootherStepInOut')
elseif v1 == 'bf' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 350, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 450, 1, 'smootherStepInOut')
         triggerEvent('Set Cam Zoom Tween', '0.7', '1.1,smootherStepInOut')
elseif v1 == 'bfSlow' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.7', '1.2,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 350, 1.2, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 450, 1.2, 'smootherStepInOut')
         triggerEvent('Set Cam Zoom Tween', '0.7', '1.3,smootherStepInOut')
        end
    end
end