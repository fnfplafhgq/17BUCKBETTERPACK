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
    
    makeLuaSprite('gameFlash', 'stages/flash', 0, 0)
    addLuaSprite('gameFlash', false)
    scaleObject('gameFlash', 7, 5)
    setObjectCamera('gameFlash', 'hud')
    setProperty('gameFlash.alpha', 0)
    setBlendMode('gameFlash', 'add')
    screenCenter('gameFlash', 'XY')
    setScrollFactor('gameFlash', 0.15, 0.15)
    
    makeLuaSprite('whiteShitOther')
    makeGraphic('whiteShitOther', 1289*2, 720*2, 'FFFFFF')
    screenCenter('whiteShitOther')
    setObjectCamera('whiteShitOther', 'other')
    addLuaSprite('whiteShitOther', true)
    setProperty('whiteShitOther.alpha', 0)
    
    makeLuaSprite('blackShit', '',  -900, -350)
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    addLuaSprite('blackShit', false)
    setProperty('blackShit.alpha', 0)
    scaleObject('blackShit', 1.5, 1.5)
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    addLuaSprite('blackShitOther', true)
    setProperty('blackShitOther.alpha', 0)
    
    setProperty('gf.visible', false)
    setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 13 then
setAchievementScore('final', 14)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onSongStart()
startVideo('ORBEATZ_INTRO', false, false, false, true)
end

function onEvent(n,v1,v2)
if n  == 'Set GF Speed' then
if v1 == 'flash' then
setProperty('gameFlash.alpha', 1)
doTweenAlpha('gameFlashAlpha', 'gameFlash', 0, 0.5, 'linear')
elseif v1 == 'dFlash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, 1, 'linear')
elseif v1 == 'otherFlash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, 1.5, 'linear')
elseif v1 == 'blackBackOn' then
setProperty('blackShit.alpha', 0.5)
elseif v1 == 'blackBackOff' then
setProperty('blackShit.alpha', 0)
elseif v1 == 'blackOnSlow' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 14.5, 'linear')
elseif v1 == 'dWhiteFlash' then
setProperty('whiteShitOther.alpha', 1)
doTweenAlpha('whiteShitOtherAlpha', 'whiteShitOther', 0, 1, 'linear')
end

if v1 == 'emoBeatOn' then
doTweenColor('dadColor', 'dad', '000000', 0.01, 'linear')
doTweenColor('bfColor', 'boyfriend', '000000', 0.01, 'linear')
setProperty('defaultCamZoom', 0.4)
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, 1.5, 'linear')
elseif v1 == 'emoBeatOff' then
setProperty('defaultCamZoom', 0.7)
elseif v1 == 'emoBeatYolooo' then
setProperty('defaultCamZoom', 0.7)
doTweenColor('dadColor', 'dad', 'default', 0.5, 'linear')
doTweenColor('bfColor', 'boyfriend', 'default', 0.5, 'linear')
elseif v1 == 'emoBeatColor' then
doTweenColor('dadColor', 'dad', 'default', 0.1, 'linear')
doTweenColor('bfColor', 'boyfriend', 'default', 0.1, 'linear')
end

if v1 == 'barDownSlow' then
if not downscroll then
doTweenY('barY', 'bar', 700, 3, 'quadInOut')
else
doTweenY('barY', 'bar', -300, 3, 'quadInOut')
end

elseif v1 == 'barDown' then
if not downscroll then
doTweenY('barY', 'bar', 700, 1, 'quadInOut')
else
doTweenY('barY', 'bar', -300, 1, 'quadInOut')
end

elseif v1 == 'barUp' then
if not downscroll then
doTweenY('barY', 'bar', 500, 1, 'quadInOut')
else
doTweenY('barY', 'bar', -60, 1, 'quadInOut')
end
        end
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 275)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end