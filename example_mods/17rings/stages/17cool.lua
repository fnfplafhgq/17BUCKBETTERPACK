function onCreate() 
setProperty('camGame.bgColor', getColorFromHex('ffffff'))

precacheImage('sonicLoad')
	
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite('flash', 'stages/flash', 0, 0)
    setObjectCamera('flash', 'other')
    addLuaSprite('flash', true)
    setProperty('flash.alpha', 0)
    setBlendMode('flash', 'add')
    
    setProperty('dad.alpha', 0)
    setProperty('camHUD.alpha', 0)
    
    setProperty('skipArrowStartTween', true)
    setProperty('gf.visible', false)
    setProperty('skipCountdown', true)
end

function onEndSong()
if getAchievementScore('final') == 5 then
setAchievementScore('final', 6)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onStepHit()
    if curStep == 12 then	
	noteTweenAlpha("leftAlpha", 0, 0.5, 0.35, "linear")
	noteTweenAlpha("downAlpha", 1, 0.5, 0.35, "linear")
	noteTweenAlpha("upAlpha", 2, 0.5, 0.35, "linear")
	noteTweenAlpha("rightAlpha", 3, 0.5, 0.35, "linear")
	end
	if curStep == 528 then	
	setProperty('camGame.bgColor', getColorFromHex('000000'))
	end
	if curStep == 784 then
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	end
	if curStep == 1040 then
	setProperty('camGame.bgColor', getColorFromHex('000000'))
	end
	if curStep == 1168 then
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
    end
    if curStep == 1178 then
	noteTweenAlpha("leftAlpha", 0, 0, 2.25, "linear")
	noteTweenAlpha("downAlpha", 1, 0, 2.25, "linear")
	noteTweenAlpha("upAlpha", 2, 0, 2.25, "linear")
	noteTweenAlpha("rightAlpha", 3, 0, 2.25, "linear")
    end
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
end

for i = 0,3 do
    setPropertyFromGroup('strumLineNotes', i, 'alpha', 0)
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 390)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 280)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'flash' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, v2, 'linear')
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
    end
end