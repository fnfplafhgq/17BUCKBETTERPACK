function onCreate()
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	setProperty('gf.visible', false)
	
	makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
    makeLuaSprite('blackShit', '', -800, -300)
    makeGraphic('blackShit', 1289*3, 720*3, '000000')
    addLuaSprite('blackShit', false)
    setProperty('blackShit.alpha', 0)
    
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
if v1 == 'blackFadeOn' then
doTweenAlpha('blackAlpha', 'blackShit', 0.5, v2, 'quadOut')
elseif v1 == 'blackFadeOff' then
doTweenAlpha('blackAlpha', 'blackShit', 0, v2, 'quadOut')
elseif v1 == 'dadCam' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 400, 0.75, 'quadOut')
         doTweenY('tweenY', 'camFollow', 450, 0.75, 'quadOut')
         triggerEvent('Set Cam Zoom Tween', '0.6', '0.75, quadOut')
elseif v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
        end
    end
end