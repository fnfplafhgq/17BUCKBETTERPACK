function onCreate()
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite("vig", "vignette", 0, 0)
    addLuaSprite("vig", true)
    setObjectCamera('vig', 'other')
    setProperty("vig.alpha", 1)
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    setProperty('blackShitOther.alpha', 1)
    addLuaSprite('blackShitOther', true)
    
    setProperty('skipArrowStartTween', true)
    setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 4 then
setAchievementScore('final', 5)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)

setObjectOrder('boyfriend', getObjectOrder('cortiboo') + 1)
end

local sinSpeed, sinPower = 1, 1
local meow = 1
function onUpdatePost(elapsed)
setProperty('iconP1.x', 620)
setProperty('iconP2.x', 525)

    meow = meow + elapsed
    setProperty('cortiboo.x', getProperty('cortiboo.x') + math.sin(meow * sinSpeed)^sinPower)
    setProperty('cortiboo.y', getProperty('cortiboo.y') + math.cos(meow * 2 * sinSpeed)^sinPower)
    setProperty('cortiboo.angle', getProperty('cortiboo.angle') + math.cos(meow * sinSpeed)^sinPower/15)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'blackOn' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 0.65, 'linear')
elseif v1 == 'blackOff' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 0.25, 'linear')
elseif v1 == 'blackOffSlow' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 5, 'linear')
elseif v1 == 'blackOffSlowStart' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 11, 'quadInOut')
elseif v1 == 'blackOffFast' then
setProperty('blackShitOther.alpha', 0)
elseif v1 == 'blackOnFast' then
setProperty('blackShitOther.alpha', 1)
end

if v1 == 'vigLowFade' then
doTweenAlpha('vigAlpha', 'vig', 0.5, 1, 'linear')
elseif v1 == 'vigLowUltraFade' then
doTweenAlpha('vigAlpha', 'vig', 0.1, 1, 'linear')
        end
    end
end