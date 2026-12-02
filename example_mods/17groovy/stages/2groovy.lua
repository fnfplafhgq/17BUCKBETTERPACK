function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))
setProperty('gf.visible', false)
setProperty('defaultCamZoom', 2)

    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
    makeLuaSprite('blackShit', nil, -800, -300)
    makeGraphic('blackShit', 1289*3, 720*3, '000000')
    addLuaSprite('blackShit', false)
    setProperty('blackShit.alpha', 0)
    
    makeLuaSprite("vig", "vignette", 0, 0)
    addLuaSprite("vig", true)
    setObjectCamera('vig', 'other')
    setProperty("vig.alpha", 1)
    
    makeLuaSprite('blackShitOther', nil, -800, -300)
    makeGraphic('blackShitOther', 1289*3, 720*3, '000000')
    addLuaSprite('blackShitOther', true)
    setObjectCamera('blackShitOther', 'other')
    setProperty('blackShitOther.alpha', 1)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 280)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onSongStart()
doTweenAlpha('vigAlpha', 'vig', 0, 20, 'quadInOut')
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 17, 'quadInOut')
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onEvent(n,v1,v2)
if n == 'hudZoom' then
atlas = v1
steve = v2
end

if n == 'Set GF Speed' then
if v1 == 'blackFadeOn' then
doTweenAlpha('blackAlpha', 'blackShit', 0.5, v2, 'cubeOut')
doTweenAlpha('vigAlpha', 'vig', 1, v2, 'cubeOut')
elseif v1 == 'blackFadeOff' then
doTweenAlpha('blackAlpha', 'blackShit', 0, v2, 'cubeOut')
doTweenAlpha('vigAlpha', 'vig', 0, v2, 'cubeOut')
elseif v1 == 'blackOn' then
setProperty('blackShitOther.alpha', 1)
setProperty('vig.alpha', 1)
triggerEvent('Set Cam Zoom Tween', '2', '0.01,linear')
elseif v1 == 'blackOtherFade' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, v2, 'quadInOut')
doTweenAlpha('vigAlpha', 'vig', 0, v2 + 5, 'quadInOut')
triggerEvent('Set Cam Zoom Tween', '0.7', '12,quadInOut')
setProperty('defaultCamZoom', 0.7)

elseif v1 == 'dadCam' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', getMidpointX('dad'), 0.75, 'quadInOut')
         doTweenY('tweenY', 'camFollow', getMidpointY('dad'), 0.75, 'quadInOut')
         triggerEvent('Set Cam Zoom Tween', '0.7', '0.75, quadInOut')
elseif v1 == 'midCam' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', getMidpointX('dad') + 380, 0.75, 'quadInOut')
         doTweenY('tweenY', 'camFollow', getMidpointY('dad') + 100, 0.75, 'quadInOut')
         triggerEvent('Set Cam Zoom Tween', '0.6', '0.75, quadInOut')
elseif v1 == 'dadCam2' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', getMidpointX('dad'), 0.75, 'quadInOut')
         doTweenY('tweenY', 'camFollow', getMidpointY('dad'), 0.75, 'quadInOut')
         triggerEvent('Set Cam Zoom Tween', '0.6', '0.75, quadInOut')
elseif v1 == 'bfCam' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', getMidpointX('boyfriend'), 0.75, 'sineInOut')
         doTweenY('tweenY', 'camFollow', getMidpointY('boyfriend') + 150, 0.75, 'sineInOut')
         triggerEvent('Set Cam Zoom Tween', '0.8', '0.75, quadInOut')
elseif v1 == 'bfCamSlow' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', getMidpointX('boyfriend') + 150, 10, 'sineInOut')
         doTweenY('tweenY', 'camFollow', getMidpointY('boyfriend') + 150, 10, 'sineInOut')
         triggerEvent('Set Cam Zoom Tween', '1', '10, quadInOut')
         doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 13, 'quadInOut')
         doTweenAlpha('vigAlpha', 'vig', 1, 8, 'quadInOut')
elseif v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
        end
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
doTweenZoom('hudZoomTween', 'hud', atlas, steve, 'elasticOut')
end