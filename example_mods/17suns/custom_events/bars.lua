--[[
	MESSY CODE!!
]]

luaDebugMode = true

local names = {'bar', 'scoreTxt', 'iconP1', 'iconP2', 'timeBar', 'timeTxt', 'scorebg'}
local positions = {}

local function getClientPref(setting)
	return getPropertyFromClass('backend.ClientPrefs', 'data.' .. setting)
end

local function doFlash(...)
	if (getClientPref('flashing')) then
		cameraFlash(...)
	end
end

function onCreate()
	makeLuaSprite("bar_upper", nil, 0, -140)
	makeGraphic("bar_upper", 1480, 128.95, "000000")
	setObjectCamera("bar_upper", "hud")
	setObjectOrder('bar_upper', getObjectOrder('bar') -1)
		
	makeLuaSprite("bar_lower", nil, 0, 740)
	makeGraphic("bar_lower", 1480, 128.95, "000000")
	setObjectCamera("bar_lower", "hud")
	setObjectOrder('bar_lower', getObjectOrder('bar') -1)
	
	makeLuaSprite('blackShit', '',  -900, -350)
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    addLuaSprite('blackShit', false)
    setProperty('blackShit.alpha', 0)
    scaleObject('blackShit', 1.5, 1.5)

	addLuaSprite("bar_upper", false)
	addLuaSprite("bar_lower", false)
end

function onTweenCompleted(tag)
    if (tag == 'bar_upper_false') then
        setProperty('bar_upper.alpha', 0)
        setProperty('bar_lower.alpha', 0) 
    end
end

function onCreatePost()
    for _, name in next, names do
        positions[name] = getProperty(name .. '.y')
    end
end

function onEvent(name, params, flash)
    if (name == 'bars') then
		local enabled, duration = params:match("([^,]+),([^,]+)");
		duration = (duration and tonumber(duration) or 1.5);
	
        local y1 = (enabled == 'true' and 0 or -140);
        local y2 = (enabled == 'true' and 596 or 740);

        setProperty('bar_upper.alpha', 1)
        setProperty('bar_lower.alpha', 1) 
		
		doTweenY("bar_upper_" .. enabled, "bar_upper", y1, duration, "cubeinout")
        doTweenY("bar_lower_" .. enabled, "bar_lower", y2, duration, "cubeinout")
		
		for uiElement, oldPosition in next, positions do
			if (uiElement:find('time')) then
				local yVal = (enabled == 'true' and (downscroll and 1000 or -1000) or oldPosition);
				doTweenY(uiElement, uiElement, yVal, duration, 'cubeinout');
			else
				local yVal = (enabled == 'true' and (downscroll and -1000 or 1000) or oldPosition);
				if curStep <= 1904 then
				doTweenY(uiElement, uiElement, yVal, duration, 'cubeinout');
				elseif curStep >= 2010 then
				doTweenY(uiElement, uiElement, yVal, duration, 'cubeout');
				end
			end
		end
		
		if (curStage == 'stage_clone' or curStage == 'stage_typ') then
			local col = (enabled == 'true' and 0.5 or 0)
			doTweenAlpha('cfd','blackShit',col,duration,'cubeinout') 
		end
		
		if (flash == 'true') then
			doFlash('camGame', 'ffffff', 1.6, true)
		end
    end
end