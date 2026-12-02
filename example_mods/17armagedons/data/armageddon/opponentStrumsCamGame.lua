offset = 125
function onCreatePost()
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
end

function onCreate()
	runTimer('start',0.01)
end

function onUpdatePost()
for i =0,3 do
setPropertyFromGroup('strumLineNotes',i,'alpha',0.5)
end
end

function onSpawnNote(id, noteData, noteType, isSustainNote, strumTime)
	if isSustainNote then return end
	runHaxeCode("var n = notes.members[" .. id .. "]; if (n != null) { notes.remove(n, true); notes.add(n); }")
end

function onTimerCompleted(tag)
	if tag == 'start' then
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'x',-520 + i*offset)
			if downscroll then
				setPropertyFromGroup('strumLineNotes',i,'y',700)
			else
		setPropertyFromGroup('strumLineNotes', 0, 'y', -30)
		setPropertyFromGroup('strumLineNotes', 1, 'y', -20)
		setPropertyFromGroup('strumLineNotes', 2, 'y', -10)
		setPropertyFromGroup('strumLineNotes', 3, 'y', 0)
			end
			setPropertyFromGroup('strumLineNotes',i,'scale.x',0.8)
			setPropertyFromGroup('strumLineNotes',i,'scale.y',0.8)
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
		runHaxeCode([[
			for (note in unspawnNotes)
			{
				if (note.mustPress) continue;

				var oldScale = note.scale.x;
				note.scale.x = 0.8;

				if (!note.isSustainNote)
				{
					note.scale.y = 0.8;
				}
				else if (note.animation.curAnim != null && note.animation.curAnim.name.indexOf('end') != -1)
				{
					note.scale.y *= 0.8 / oldScale;
				}
			}
		]])
	end
end
