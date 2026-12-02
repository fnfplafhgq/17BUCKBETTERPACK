function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))

    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite('blackShit')
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    screenCenter('blackShit')
    setObjectCamera('blackShit', 'other')
    addLuaSprite('blackShit', true)
    
    setProperty('skipCountdown', true)
end

function onEndSong()
if getAchievementScore('final') == 7 then
setAchievementScore('final', 8)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
unlockAchievement('tube') 
end

function onCreatePost()
setScrollFactor('gf', 0.75, 0.75)

if downscroll then
setProperty('bar.y', -60)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 390)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 279)
setProperty('iconP2.y', getProperty('bar.y') + 50)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'blackBye' then
doTweenAlpha('blackAlpha', 'blackShit', 0, 10, 'quadInOut')
triggerEvent('Set Cam Zoom Tween', '0.7', '7,quadInOut')
end

if v1 == 'barDown' then
if downscroll then
doTweenY('barY', 'bar', -300, 1, 'quadInOut')
else
doTweenY('barY', 'bar', 700, 1, 'quadInOut')
    end
end
        
if v1 == 'barUp' then
if downscroll then
doTweenY('barY', 'bar', -60, 1, 'quadInOut')
else
doTweenY('barY', 'bar', 500, 1, 'quadInOut')
    end
end

if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
elseif v1 == 'midCam' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom', '0.6', '')
         doTweenX('tweenX', 'camFollow', 280, 0.01, 'linear')
         doTweenY('tweenY', 'camFollow', 250, 0.01, 'linear')
elseif v1 == 'dad' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '1.2,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 0, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 300, 1.1, 'smootherStepInOut')
elseif v1 == 'bf' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '1.2,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 600, 1.1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 375, 1.1, 'smootherStepInOut')
        end
    end
end