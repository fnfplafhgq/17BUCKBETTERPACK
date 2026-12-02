function onSpawnNote(id, noteData, noteType, isSustainNote, strumTime)
    if middlescroll and not getPropertyFromGroup('notes', id, 'mustPress') then
        setPropertyFromGroup('notes', id, 'multAlpha', 0)
    end
end

function onUpdatePost(elapsed)
if middlescroll and not getPropertyFromGroup('notes', id, 'mustPress') then
        setPropertyFromGroup('notes', id, 'multAlpha', 0)
end
    
    setProperty('botplayTxt.visible', false)
    for d = 0, 3 do
        local currentAnimStrum = getPropertyFromGroup('playerStrums', d, 'animation.curAnim.name')

        if currentAnimStrum == 'confirm' then
            if getPropertyFromGroup('playerStrums', d, 'animation.curAnim.finished') then
                callMethod('playerStrums.members[' .. d .. '].playAnim', {'pressed', true})
            end
        elseif currentAnimStrum == 'pressed' then
            if getPropertyFromGroup('playerStrums', d, 'animation.curAnim.finished') then
                if not pressedTimers[d] then
                    pressedTimers[d] = 0 
                end

                pressedTimers[d] = pressedTimers[d] + elapsed

                if pressedTimers[d] >= 0.25 then
                    callMethod('playerStrums.members[' .. d .. '].playAnim', {'static', true})
                    boyfriendhot()
                    pressedTimers[d] = nil 
                end
            end
        end
    end
end