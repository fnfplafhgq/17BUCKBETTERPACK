function onCreate()
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	setScrollFactor('gf', 0.75, 0.75)
	
	makeLuaSprite('flash', 'stages/flash', 0, 0)
    setObjectCamera('flash', 'other')
    addLuaSprite('flash', false)
    setProperty('flash.alpha', 0)
    setBlendMode('flash', 'add')
    
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
    setProperty('skipCountdown', true)
end

function onCreatePost()
setProperty('boyfriend.x', getProperty('boyfriend.x') +115)
setProperty('boyfriend.y', getProperty('boyfriend.y') +40)

if downscroll then
setProperty('bar.y', -60)
    end
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'zoom' then
setProperty('defaultCamZoom', v2)

elseif v1 == 'camSpeed' then
setProperty('cameraSpeed', v2)

elseif v1 == 'dadCam' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.7', '1,quadOut')
         doTweenX('tweenX', 'camFollow', 700, 1, 'quadOut')
         doTweenY('tweenY', 'camFollow', 600, 1, 'quadOut')
         
elseif v1 == 'dad' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 350, 0.5, 'quadOut')
         doTweenY('tweenY', 'camFollow', 650, 0.5, 'quadOut')
         
elseif v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
runTimer('zoomYey', 0.1)

elseif v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, 0.5, 'linear')
        end
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 300)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onTimerCompleted(tag)
if tag == 'zoomYey' then
setProperty('defaultCamZoom', 0.8)
    end
end