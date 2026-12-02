-- guys
isBoping = true
local mode = 'Pico'
-- psych shit
function onCreate()
setProperty('skipCountdown', true)

	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	
	makeLuaSprite('bgfront', 'fonditos/angel/delante', -1250,-550)
	setScrollFactor('bg', 1, 1)
	setScrollFactor('bgfront', 1, 1)
	scaleObject('bg', 1.85, 1.85)
	scaleObject('bgfront', 1.85, 1.85)

	makeAnimatedLuaSprite('guys', 'fonditos/angel/carrotipy', 0, 0)
	scaleObject('guys', 0.9, 0.9)
	addAnimationByPrefix('guys', 'idle', 'caridle', 24, false)
	addAnimationByPrefix('guys', 'shoot', 'carshoot', 24, false)
	setProperty('guys.alpha', 0.00001)
	
	addLuaSprite('bg')
	addLuaSprite('guys')
	addLuaSprite('bgfront', true)
	
	makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
    
    makeLuaSprite('blackShitOther')
    makeGraphic('blackShitOther', 1289*2, 720*2, '000000')
    screenCenter('blackShitOther')
    setObjectCamera('blackShitOther', 'other')
    addLuaSprite('blackShitOther', false)
    setProperty('blackShitOther.alpha', 0)
    
        makeAnimatedLuaSprite('smoke', 'fonditos/angel/smoke', -55, -55)
        addAnimationByPrefix('smoke', 'smoke', 'smoke', 24, false)
        setProperty('smoke.visible', false)
        setObjectCamera('smoke', 'other')
        addLuaSprite('smoke', true)
        scaleObject('smoke', 1.33, 1.3)
        
        makeLuaSprite('flash', 'stages/flash', 0, 0)
        setObjectCamera('flash', 'other')
        addLuaSprite('flash', false)
        setProperty('flash.alpha', 0)
        setBlendMode('flash', 'add')
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

-- boping
function onCountdownTick(tick)
	if tick % 2 == 0 and isBoping then 
		playAnim('guys', 'idle', true)
	end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onBeatHit()
	if curBeat % 2 == 0 and isBoping then 
		playAnim('guys', 'idle', true)
	end
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP2.x', getProperty('bar.x') + 265)
setProperty('iconP2.y', getProperty('bar.y') + 65)

if difficultyName == 'Pico' then
setProperty('iconP1.x', getProperty('bar.x') + 380)
setProperty('iconP1.y', getProperty('bar.y') + 75)
else
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)
    end
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'flash' then
if difficultyName == 'BF' then
setProperty('flash.alpha', 1)
doTweenAlpha('flashAlpha', 'flash', 0, v2, 'linear')
    end
end

if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
end

if v1 == 'smoke' then
if v2 == 'on' then
setProperty('smoke.visible', true)
playAnim('smoke', 'smoke', true)
elseif v2 == 'off' then
doTweenAlpha('smokeAlpha', 'smoke', 0, 0.15, 'linear')
    end
end

if v1 == 'midCam' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.55', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 650, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 450, 1, 'smootherStepInOut')
end

if v1 == 'midCam1' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.69', '1.05,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 660, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 550, 1, 'smootherStepInOut')
end

if v1 == 'bf' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.75', '1.1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 900, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 500, 1, 'smootherStepInOut')
end

if v1 == 'guysCam' then
if rating < 0.98 then
doTweenAlpha('gfAlpha', 'gf', 0.35, 0.5, 'linear')
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.8', '1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 900, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 350, 1, 'smootherStepInOut')
    end
end

if v1 == 'picoCam' then
if rating < 0.98 then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.7', '1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 1050, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 500, 1, 'smootherStepInOut')
    end
end

if v1 == 'picoCamGood' then
if rating > 0.98 then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.8', '1,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 1050, 1, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 520, 1, 'smootherStepInOut')
    end
end

if v1 == 'bfSlow' then
setProperty('isCameraOnForcedPos', true)
triggerEvent('Set Cam Zoom Tween', '0.8', '2.6,smootherStepInOut')
         doTweenX('tweenX', 'camFollow', 950, 2.5, 'smootherStepInOut')
         doTweenY('tweenY', 'camFollow', 550, 2.5, 'smootherStepInOut')
end
 
if v1 == 'blackOn' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 1, 'linear')
elseif v1 == 'blackOnSlow' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 1, 5, 'linear')
elseif v1 == 'blackOff' then
doTweenAlpha('blackShitOtherAlpha', 'blackShitOther', 0, 1, 'linear')
elseif v1 == 'blackOffFast' then
setProperty('blackShitOther.alpha', 0)
end

if v1 == 'igCut' then
startVideo("TYPICALI_CUTSCENE_INGAME", false, true, false, true)
end

if v1 == 'guys' then
		setProperty('guys.alpha', 1)
		setProperty('guys.x', 2100)
		setProperty('guys.y', 150)
		doTweenX('fffg', 'guys', 350, 3, 'quartout') 
end

if v1 == 'guysBack' then
doTweenAlpha('gfAlpha', 'gf', 1, 0.4, 'linear')
end

if v1 == 'picoDies' then
 if rating < 0.98 then
triggerEvent('Screen Shake', 'die', 'BF')
triggerEvent('Play Animation', 'die', 'BF')
    end
end

if v1 == 'picoStayDead' then
 if rating < 0.98 then
triggerEvent('Alt Idle Animation', 'BF', '-alt')
    end
end

if v1 == 'firee' then
	  doTweenAlpha('hudAlpha', 'camHUD', 0, 0.75, 'linear')
if rating < 0.98 then
		isBoping = false
		playAnim('guys', 'shoot', true)
		setProperty('guys.y', 85)
 		   end
        end
    end
end

function onEndSong()
if getAchievementScore('final') == 11 then
setAchievementScore('final', 12)
end

if rating > 0.98 then
unlockAchievement('tipico') 
    end
end