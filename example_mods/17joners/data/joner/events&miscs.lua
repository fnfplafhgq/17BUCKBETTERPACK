local glitchTime = false
offset = 125

local function pause(sec, func)
	local unpause = os.clock() + sec
	while os.clock() < unpause do end -- freezes the game lmao
end

local beat_events = {
	[140] = function()
		runTimer("pause", 0.01)
		
		makeLuaSprite("glitch", "", -1, -1)
		makeGraphic("glitch", 1282, 722, "ff0000")
		setObjectCamera("glitch", "other")
		setBlendMode("glitch", "multiply")
		addLuaSprite("glitch", true)
	end,
	
	[141] = function()
		removeLuaSprite("glitch", true)
	end
}

function onCreate()
    setProperty('camGame.bgColor', getColorFromHex('FFFFFF'))
    
    setProperty('skipArrowStartTween', true)
    runTimer('start',0.01)
end

function onCreatePost()
	setObjectOrder("boyfriendGroup", getObjectOrder("char_RBLXCYC") + 1)
	setObjectOrder("char_krollge", getObjectOrder("boyfriendGroup") + 1)
	setObjectOrder("char_zomb", getObjectOrder("char_krollge") + 1)
	
	runHaxeCode([[
		for (strum in opponentStrums)
		{
			strum.cameras = [camGame];
			strum.scrollFactor.set(1,1);
		}

		for (note in unspawnNotes)
		{
			if (!note.mustPress)
			{
				note.cameras = [camGame];
				note.scrollFactor.set(1,1);
			}
		};
	]])
	
	makeLuaSprite('blackscreen', '', 0, 0);
   makeGraphic('blackscreen',1280,720,'000000')
   addLuaSprite('blackscreen', true);
   setObjectCamera('blackscreen', 'other');
   setProperty('blackscreen.alpha', 0);

   makeLuaSprite('cursor','home/mouse',getMouseX('other')-70,getMouseY('other')-70)
   addLuaSprite('cursor',true)
   setObjectCamera('cursor', 'other')
   scaleObject('cursor', 0.25, 0.25)
   setProperty('cursor.alpha', 0.01);
   
makeLuaSprite('POPEYE', '', -5000, -5000)
setScrollFactor('POPEYE', 0, 0)
scaleObject('POPEYE', 20.0, 20.0)
makeGraphic('POPEYE', 3840, 2160, '000000')
addLuaSprite('POPEYE', true)
screenCenter('POPEYE', 'xy')
end

function onUpdate(e)
for i =0,3 do
        setShaderFloat("opponentStrums.members["..i.."]", "iTime", os.clock())
end

function onUpdatePost(el)
    setProperty('cursor.x',getMouseX('other')-70);
	setProperty('cursor.y',getMouseY('other')-70);


    if getHealth() <= 0.0001 then
        openCustomSubstate('gameover',true)
    end
end

function onSpawnNote(i)
    callMethod('notes.members['..i..'].reloadNote', {''})
    setPropertyFromGroup('notes', i, 'noteSplashData.useRGBShader', false)
end

if glitchTime == true then
initLuaShader("NewGlitch2")
for i=0,3 do
setSpriteShader('opponentStrums.members['..i..']', 'NewGlitch2')
end

elseif glitchTime == false then
for i=0,3 do
removeSpriteShader('opponentStrums.members['..i..']')
        end
    end
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'glitchOn' then
glitchTime = true

elseif v1 == 'glitchOff' then
glitchTime = false
        end
    end
end

function onStepHit()
    random = math.random(1.5,6)
if math.random(1,2) == 1 then
    random = 20
    end
for i=0,3 do
setShaderFloat('opponentStrums.members['..i..']', 'binaryIntensity', random+ 1/math.random(1,3))
    end
end
 
 function onBeatHit()
	if beat_events[curBeat] then
		beat_events[curBeat]()
	end
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
if noteType == 'Alt Animation' then
triggerEvent('Screen Shake', '0.15,0.0035', '0.15,0.0035')
end

if altAnim then
triggerEvent('Screen Shake', '0.15,0.005', '0.15,0.0035')
    end
end

function onSongStart()
	doTweenAlpha('zzz','POPEYE',0.00001,1,'quadInOut')
      triggerEvent('camera_target','gf2',nil)
      triggerEvent('BlackInTheHole','on',0.01)
end

function onTweenCompleted(t)
      if t == 'zzz' then
          removeLuaSprite('POPEYE')
      end
end 

function onTimerCompleted(tag)
if tag == "pause" then
		pause(crochet / 1000)
end

	if tag == 'start' then
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'x',-125 + i*offset)
			if downscroll then
				setPropertyFromGroup('strumLineNotes',i,'y',450)
			else
		setPropertyFromGroup('strumLineNotes', 0, 'y', -100)
		setPropertyFromGroup('strumLineNotes', 1, 'y', -110)
		setPropertyFromGroup('strumLineNotes', 2, 'y', -120)
		setPropertyFromGroup('strumLineNotes', 3, 'y', -130)
end
			setPropertyFromGroup('strumLineNotes',i,'scale.x',0.8)
			setPropertyFromGroup('strumLineNotes',i,'scale.y',0.8)
			setPropertyFromGroup('strumLineNotes',i,'alpha',0.5)
end

		for i = 0,getProperty('unspawnNotes.length')-1 do
			if getPropertyFromGroup('unspawnNotes',i,'mustPress') then else
				setPropertyFromGroup('unspawnNotes',i,'scale.x',0.8)
				setPropertyFromGroup('unspawnNotes',i,'scale.y',0.8)
				if getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then
					setPropertyFromGroup('unspawnNotes',i,'scale.y',2)
				end
			end
		end
		--[[for i = 0,getProperty('notes.length') do
			if getPropertyFromGroup('notes',i,'isSustainNote')  then
				setPropertyFromGroup('notes',i,'scale.y',4)
			end
		end]]
	end
end

function onGameOver()
    return Function_Stop
end


function onCustomSubstateCreatePost(n)
    makeLuaSprite('dc','home/ending/roblox_dissconnected',0,0)
    addLuaSprite('dc',true)
    setObjectCamera('dc','other')
    setObjectOrder('dc', getObjectOrder('cursor') -1 )
    setObjectOrder('blackscreen', getObjectOrder('dc') -1 )
    setProperty('blackscreen.alpha', 0.8);
    playSound('ringing',1,'ringing')
end

function onCustomSubstateUpdate(n,elapsed)
    setProperty('cursor.x',getMouseX('other')-70);
	setProperty('cursor.y',getMouseY('other')-70);

    if mouseClicked('left') then
        if getProperty('cursor.x') > 425 and getProperty('cursor.x') < 597 and getProperty('cursor.y') > 389 and getProperty('cursor.y') < 423 then
            exitSong(false)
        end
        if getProperty('cursor.x') > 611 and getProperty('cursor.x') < 782 and getProperty('cursor.y') > 389 and getProperty('cursor.y') < 423 then
            restartSong(false)
            
             setProperty('blackscreen.alpha', 1);
             setObjectOrder('blackscreen', getObjectOrder('dc') +1 )
             stopSound('ringing')
        end
    end
end

function onSoundFinished(t)
    if t == 'ringing' then
        playSound('ringing',1,'ringing')
    end
end