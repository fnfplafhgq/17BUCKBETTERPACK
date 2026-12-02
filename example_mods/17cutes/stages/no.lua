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
    
    makeLuaSprite('arbol', 'gatoarbol', 150, -125)
    scaleObject("arbol", 0.85, 0.85)
    setScrollFactor('arbol',0.65,0.65)
    addLuaSprite('arbol', false)
    
    makeLuaSprite('blackShit', '', -1200, -450)
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    scaleObject('blackShit', 1.5, 1.5)
    addLuaSprite('blackShit', false)
    setProperty('blackShit.alpha', 0)
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    addLuaSprite('blackShitOther', true)
    setProperty('blackShitOther.alpha', 1)
    
    makeLuaSprite('que', 'feo qliao')
    screenCenter('que')
    addLuaSprite('que')
    setObjectCamera('que', 'other')
    setProperty('que.alpha', 0)
    
    setProperty('gf.visible', false)
    setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 12 then
setAchievementScore('final', 13)
    end
end

function onStepHit()
    if curStep == 2240 then
        setProperty('camGame.alpha', 0)
        setProperty('camHUD.alpha', 0)
        setProperty('que.alpha', 1)
        doTweenAlpha('queout', 'que', 0, 3, 'quadOut')
        --setProperty('camOther.alpha', 0)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 265)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onSongStart()
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 9, 'quadInOut')
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
elseif v1 == 'bf' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 375, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 450, 1, 'smootherStepInOut')
         triggerEvent('Set Cam Zoom Tween', '0.7', '1,smootherStepInOut')
elseif v1 == 'midCam' then
         setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 200, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 330, 1, 'smootherStepInOut')
         triggerEvent('Set Cam Zoom Tween', '0.6', '1,smootherStepInOut')
end

if v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, v2, 'linear')
end

if v1 == 'blackOn' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 1, 'linear')
elseif v1 == 'blackOnFast' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 0.85, 'linear')
elseif v1 == 'blackOnInst' then
setProperty('blackShitOther.alpha', 1)
elseif v1 == 'blackOff' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 17, 'quartOutIn')
elseif v1 == 'blackOff2' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 16, 'quartOutIn')
elseif v1 == 'blackOffInst' then
cancelTween('blackShitOtherAlpha')
setProperty('blackShitOther.alpha', 0)
end

if v1 == 'blackEmoOn' then
doTweenAlpha('blackShitAlpha', 'blackShit', 0.5, 0.5, 'linear')
elseif v1 == 'blackEmoOff' then
doTweenAlpha('blackShitAlpha', 'blackShit', 0, 0.5, 'linear')
        end
    end
end