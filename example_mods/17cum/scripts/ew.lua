local function isTarget(id, noteType)
    return getPropertyFromGroup('notes', id, 'gfNote') or noteType == 'char_jean'
end

local function resetStrum(group, id, data, noteType)
    if isTarget(id, noteType) then
        callMethod(group .. '.members[' .. data .. '].playAnim', {'static', true})
        setPropertyFromGroup(group, data, 'resetAnim', 0)
    end
end

function onSpawnNote(id, noteData, noteType, isSustainNote, strumTime)
    setPropertyFromGroup('notes', id, 'visible', not isTarget(id, noteType))
end

function opponentNoteHit(id, data, noteType, isSustainNote)
    resetStrum('opponentStrums', id, data, noteType)
end