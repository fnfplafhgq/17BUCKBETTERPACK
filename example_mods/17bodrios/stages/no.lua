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
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    addLuaSprite('blackShitOther', true)
    
    setProperty('gf.visible', false)
    setProperty('skipCountdown', true)
    setProperty('skipArrowStartTween', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 10 then
setAchievementScore('final', 11)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onEvent(n,v1,v2)
if v1 == 'bfGoes' then
setProperty('boyfriend.x', getProperty('boyfriend.x') - 350)
setProperty('boyfriend.y', getProperty('boyfriend.y') + 125)
end

if v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, v2, 'linear')
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 400)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 275)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onSongStart()
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 1, 'linear')
end