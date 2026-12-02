function onCreate()
	-- original finifi background shit
	makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
	makeLuaSprite('stageback', 'stageback', -600, -300)
	setScrollFactor('stageback', 0.9, 0.9)
	
	makeLuaSprite('stagefront', 'stagefront', -650, 600)
	setScrollFactor('stagefront', 1, 1)
	scaleObject('stagefront', 1.1, 1.1)

		makeLuaSprite('stagelight_left', 'stage_light', -125, -100)
		setScrollFactor('stagelight_left', 0.9, 0.9)
		scaleObject('stagelight_left', 1.1, 1.1)
		
		makeLuaSprite('stagelight_right', 'stage_light', 1225, -100)
		setScrollFactor('stagelight_right', 0.9, 0.9)
		scaleObject('stagelight_right', 1.1, 1.1)
		setProperty('stagelight_right.flipX', true)

		makeLuaSprite('stagecurtains', 'stagecurtains', -430, -300)
		setScrollFactor('stagecurtains', 1.3, 1.3)
		scaleObject('stagecurtains', 0.9, 0.9)

	addLuaSprite('stageback', false)
	addLuaSprite('stagefront', false)
	addLuaSprite('stagelight_left', false)
	addLuaSprite('stagelight_right', false)
	addLuaSprite('stagecurtains', false)
	
	makeLuaSprite('blackShit')
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    setScrollFactor('blackShit')
    screenCenter('blackShit')
    setProperty('blackShit.alpha', 0)
    addLuaSprite('blackShit', false)
    
    makeLuaSprite('flash', 'stages/flash', 0, 0)
    setObjectCamera('flash', 'other')
    addLuaSprite('flash', false)
    setProperty('flash.alpha', 0)
    setBlendMode('flash', 'add')
	
	setProperty('gf.visible', false)
	setProperty('skipCountdown', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 285)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'blackShitOn' then
doTweenAlpha('blackSAlpha', 'blackShit', 0.5, 0.5, 'linear')
elseif v1 == 'blackShitOff' then
setProperty('blackShit.alpha', 0)
elseif v1 == 'flash' then
setProperty('flash.alpha', 0.5)
doTweenAlpha('flashAlpha', 'flash', 0, 0.5, 'linear')
end
end
end