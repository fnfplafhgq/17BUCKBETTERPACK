function onCreate()
	makeLuaSprite("bg", "joner_ref", -1050, -932)
	scaleObject("bg", 1.45, 1.45)
	addLuaSprite("bg", false)
	setProperty("bg.alpha", 1)
	
    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite("vig", "vignette", 0, 0)
    addLuaSprite("vig", true)
    setObjectCamera('vig', 'other')
    setProperty("vig.alpha", 0.9)
    
    setProperty("skipCountdown", true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 0 then
setAchievementScore('final', 1)
    end
end

function onSongStart()
triggerEvent('Set GF Speed', 'group', '')
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', 630)
setProperty('iconP2.x', 505)
end

function onEvent(eventName,value1,value2)
if eventName == 'Set GF Speed' then
    if value1 == 'b' then
      setProperty('isCameraOnForcedPos', false)
    elseif value1 == 'group' then
      setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 1200, 0.01, 'linear')
    elseif value1 == 'door' then
      setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 1050, 0.01, 'linear')
    elseif value1 == 'showDad' then
      setProperty('isCameraOnForcedPos', true)
         doTweenX('tweenX', 'camFollow', 200, 1, 'sineOut')
        end
    end
end