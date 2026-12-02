function onCreate()
    setPropertyFromClass('states.PlayState', 'SONG.splashSkin', 'ui/noteSplashes')
    setPropertyFromClass('states.PlayState', 'SONG.disableNoteRGB', true)
end

function onUpdatePost()
    for i = 0, getProperty('grpNoteSplashes.length') - 1 do
        setPropertyFromGroup('grpNoteSplashes', i, 'offset.x', 5)
        setPropertyFromGroup('grpNoteSplashes', i, 'offset.y', 0)
        setPropertyFromGroup('grpNoteSplashes', i, 'scale.x', 1.3)
        setPropertyFromGroup('grpNoteSplashes', i, 'scale.y', 1.3)

        local strumAlpha = getPropertyFromGroup('grpNoteSplashes', i, 'babyArrow.alpha')
        if strumAlpha ~= nil then
            setPropertyFromGroup('grpNoteSplashes', i, 'alpha', strumAlpha)
        end
    end
end