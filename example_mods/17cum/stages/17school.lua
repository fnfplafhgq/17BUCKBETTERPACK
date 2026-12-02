function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))

    makeLuaSprite('vigN', 'nightVig', -600, -300)
	setScrollFactor('vigN', 0.9, 0.9)
	scaleObject('vigN', 3, 3)
    addLuaSprite('vigN', true)
    setProperty('vigN.alpha', 0)
    
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    setProperty('bar.y', 700)
    
    setProperty('defaultCamZoom', 1.35)
    setProperty('skipCountdown', true)
    
    makeLuaSprite('flash', 'stages/flash', 0, 0)
    setObjectCamera('flash', 'other')
    addLuaSprite('flash', false)
    setProperty('flash.alpha', 0)
    setBlendMode('flash', 'add')
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -300)
    end
end

function onEndSong()
if getAchievementScore('final') == 2 then
setAchievementScore('final', 3)
end

if misses < 4 then
unlockAchievement('cosmico') 
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onEvent(name, value1, value2)
if name == 'Change_Icon' then
setProperty('iconP2.y', getProperty('iconP2.y') - 40 )
doTweenY('iconP2Y', 'iconP2', getProperty('iconP2.y') + 40, 0.5, 'expoOut')
end
if name == 'Set GF Speed' then
    if value1 == 'b' then
      setProperty('isCameraOnForcedPos', false)
    elseif value1 == 'gf' then
      setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 615, 1, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 325, 1, 'sineInOut')
    elseif value1 == 'dad' then
      setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 450, 1, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 350, 1, 'sineInOut')
    elseif value1 == 'jean' then
      setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 350, 1, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 450, 1, 'sineInOut')
    elseif value1 == 'bf' then
      setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 1050, 1, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 550, 1, 'sineInOut')
        end
    end
end

function onStepHit()
if curStep == 64 then
if not downscroll then
doTweenY('barY', 'bar', 500, 1, 'cubeInOut')
else
doTweenY('barY', 'bar', -60, 1, 'cubeInOut')
    end
end

if curStep == 642 then
doTweenAlpha('vigNAlpha', 'vigN', 0.75, 3.5, 'quartOut')
end

if curStep == 658 then
doTweenAlpha('vigNAlpha', 'vigN', 0, 0.01, 'quartOut')
    end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP2.x', getProperty('bar.x') + 275)

if curStep < 80 then
setProperty('iconP1.y', getProperty('bar.y') + 75)
setProperty('iconP2.y', getProperty('bar.y') + 75)
    end
end