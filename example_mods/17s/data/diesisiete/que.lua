function onCreate()
            makeAnimatedLuaSprite('overlay', 'stages/diesisiete/juan_bg',-500, -500)
            addAnimationByPrefix('overlay', 'idle', 'idle', 24, true)
            addLuaSprite('overlay', true)
            setBlendMode('overlay', 'add')
            setScrollFactor('overlay', 0.15, 0.15)
            scaleObject('overlay', 8, 6)
            setProperty('overlay.visible', false)
            setProperty('overlay.alpha', 0.35)
            setObjectCamera('overlay', 'hud')
            
        makeLuaSprite('flash', 'stages/flash', 0, 0)
        setObjectCamera('flash', 'other')
        addLuaSprite('flash', false)
        setProperty('flash.alpha', 0)
        setBlendMode('flash', 'add')
        
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    addLuaSprite('blackShitOther', true)
    
    setProperty('skipArrowStartTween', true)
    setProperty('skipCountdown', true)
end

function onCreatePost()
setProperty('gf.visible', false)
setProperty('boyfriend.x', 250)

doTweenColor('dadColor', 'dad', '000000', 0.01, 'linear')
doTweenColor('bfColor', 'boyfriend', '000000', 0.01, 'linear')

setProperty('bar.visible', false)
setProperty('iconP1.visible', false)
setProperty('iconP2.visible', false)
setProperty('actualBar.visible', false)
setProperty('evilBar.visible', false)

if downscroll then
setProperty('bar.y', -60)
    end
end

function onSongStart()
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 1, 'linear')
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 285)
setProperty('iconP2.y', getProperty('bar.y') + 65)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
 if v1 == 'overlayOn' then
setProperty('overlay.visible', true)
elseif v1 == 'overlayOff' then
setProperty('overlay.visible', false)
end

if v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, v2, 'linear')
end

if v1 == 'barOn' then
setProperty('bar.visible', true)
setProperty('iconP1.visible', true)
setProperty('iconP2.visible', true)
setProperty('actualBar.visible', true)
setProperty('evilBar.visible', true)

for i = 0,7 do
setPropertyFromGroup('strumLineNotes', i, 'alpha', 1)
    end
end

if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
elseif v1 == 'midCam' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom', '0.6', '')
         doTweenX('tweenX', 'camFollow', 390, 0.01, 'linear')
         doTweenY('tweenY', 'camFollow', 200, 0.01, 'linear')
elseif v1 == 'farMidCam' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom', '0.55', '')
         doTweenX('tweenX', 'camFollow', 290, 0.01, 'linear')
         doTweenY('tweenY', 'camFollow', 300, 0.01, 'linear')
elseif v1 == 'farMidCamBf' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom', '0.55', '')
         doTweenX('tweenX', 'camFollow', 355, 0.01, 'linear')
         doTweenY('tweenY', 'camFollow', 300, 0.01, 'linear')
elseif v1 == 'dad' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '1.25,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 0, 1.15, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 100, 1.15, 'smootherStepInOut')
elseif v1 == 'dadNormal' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 100, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 100, 1, 'smootherStepInOut')
elseif v1 == 'dadNormalHud' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 100, 0.9, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 100, 0.9, 'smootherStepInOut')
elseif v1 == 'bf' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '0.8', '1.25,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 750, 1.15, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 500, 1.15, 'smootherStepInOut')
elseif v1 == 'bfSlow' then
         setProperty('isCameraOnForcedPos', true)
         triggerEvent('Set Cam Zoom Tween', '1', '1.4,sineInOut')
         doTweenX('tweenX', 'camFollow', 750, 1.3, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 500, 1.3, 'sineInOut')
        end
    end
end

function onStepHit()
if curStep == 1315 then
playAnim('dad', 'laugh', true)
setProperty('dad.specialAnim', true)
end

if curStep == 144 then
doTweenColor('dadColor', 'dad', 'default', 1, 'quartIn')
doTweenColor('bfColor', 'boyfriend', 'default', 1, 'quartIn')
    end
end