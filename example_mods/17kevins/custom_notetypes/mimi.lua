noAnimation=true
ignoreNote=true

function onCreatePost()
	for i = 0, getProperty('unspawnNotes.length') - 1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'mimi' then
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
		end
	end
end