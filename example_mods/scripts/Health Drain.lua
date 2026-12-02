--script made by Held_der_Zeit
--because ShadowMario won't (no offense)

function onCreate()
	gain = 0.030
	loss = 0.0475
	malus = 0.015
	--malus can be modified if you like!
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
	health = getProperty('health')

	setProperty('health', health - 0.023);

	if isSustainNote then
		setProperty('health', health + gain/2);
		--0.023 is default health gain value
		--also, substracting, while it otherwise would stack ontop
	else
		--setProperty('health', health - 0.023);
		setProperty('health', health + gain);
	end
end

function noteMiss(id, noteData, noteType, isSustainNote)
	health = getProperty('health')

	setProperty('health', health + 0.0475);

	if isSustainNote then
		setProperty('health', health - loss/2);
		--0.0475 is default health loss value
		--also, adding, while it otherwise would stack ontop
	else
		--setProperty('health', health + 0.0475);
		setProperty('health', health - loss);
	end
end

function opponentNoteHit(id, noteData, noteType, isSustainNote)
	health = getProperty('health')

		if health > 0.1 then
			if isSustainNote then
				setProperty('health', health - malus/2);
			else
				setProperty('health', health - malus);
			end
 		end
end

--[[

--example of, how to change the hp drain mid-song
-- !!! only works well as a song specific script !!!

function onStepHit()
	if curStep == 512 then
		malus = 0.02
	elseif curStep == 760 then
		malus = 0.03
	end
end
--]]


-- uncomment this for the trail add-on (like in mfm)

--[[
function onEvent(name, v1, v2)
	if name == 'Toggle Trail' then
		if v2 ~= '0' or v2 ~= '' then
			gain = 0.023*2
			loss = 0.0475*2
		else
			gain = 0.023
			loss = 0.0475
		end
	end
end
--]]