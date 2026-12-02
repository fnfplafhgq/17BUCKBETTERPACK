function onCreate()
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	
	makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
    setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 280)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'midCamOn' then
setProperty('cameraSpeed', 3)
runTimer('trueMoveOn', 0.1)

elseif v1 == 'midCamOff' then
setProperty('cameraSpeed', 1)
runTimer('trueMoveOff', 0.1)
        end
    end
end

function onTimerCompleted(tag)
if tag == 'trueMoveOn' then
triggerEvent('Camera Follow Pos', '575', '475')
setProperty('defaultCamZoom', 0.55)

elseif tag == 'trueMoveOff' then
triggerEvent('Camera Follow Pos', '', '')
setProperty('defaultCamZoom', 0.65)
    end
end
