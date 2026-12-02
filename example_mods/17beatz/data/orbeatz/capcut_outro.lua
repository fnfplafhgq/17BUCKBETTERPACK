bullshit={'cc_txt','cc_icon','bgbl','hide1','hide2'}
canEnd=false
isEndingEnabled=true

local function tweenIcon()
	doTweenY('rrttgf', 'cc_icon', 100, 1.3, 'quintout')
end

local function startTweens()
	doTweenY('ccdf', 'cc_txt', 200, 1.5, 'quintout')
	runTimer('tweenIcon', 0.35)
	runTimer('finallyEnd', 3)
end

function onCreate()
	-- black graphics
	makeLuaSprite('bgbl', nil, 0, 0)
    makeGraphic('bgbl', screenWidth * 2, screenHeight * 2, '000000')
	
	makeLuaSprite('hide1', nil, 0, 280)
	makeGraphic('hide1', screenWidth * 2, 100, '000000')
	
	makeLuaSprite('hide2', nil, 0, 190)
	makeGraphic('hide2', screenWidth * 2, 120, '000000')
	
	-- capcut shit
	makeLuaSprite('cc_icon', 'capcut_icon', 0, 175)
	makeLuaSprite('cc_txt', 'capcut_text', 0, 270)
	
	-- hiding everything so it preloads and doesnt cause a lag spike
	for _,name in next, bullshit do
		setProperty(name .. '.alpha', 0.00001)
	end
	
	-- camera and positions
	for _,name in next, bullshit do
		setObjectCamera(name, 'camOther');
	end
	
	screenCenter('cc_icon', 'X');
	screenCenter('cc_txt', 'X');
	screenCenter('hide1', 'X');
	screenCenter('hide2', 'X');
	screenCenter('bgbl');
	
	-- adding em
	addLuaSprite('bgbl', true);
	addLuaSprite('cc_icon', true);
	addLuaSprite('hide2', true);
	addLuaSprite('cc_txt', true);
	addLuaSprite('hide1', true);
end

function onEndSong()
	if (isEndingEnabled) then
		if (not canEnd) then
			for _,name in next, bullshit do
				setProperty(name .. '.alpha', 1)
			end
			runTimer('startTweens', 0.2)
			return Function_Stop
		else
			return Function_Continue
		end
	else
		return Function_Continue
	end
end

function onTimerCompleted(t)
	if (t == 'startTweens') then
		startTweens()
	end
	if (t == 'tweenIcon') then
		tweenIcon()
	end
	if (t == 'finallyEnd') then
		canEnd = true
		endSong()
		setPropertyFromClass('backend.Mods', 'currentModDirectory', '')
    setPropertyFromClass('backend.Difficulty', 'list', {'Easy', 'Normal', 'Hard'})
    loadSong('MENU', 1)
		if ratingFC == 'FC' or ratingFC == 'GFC' or ratingFC == 'SFC' then
unlockAchievement('meusolhos')
        end
	end
end