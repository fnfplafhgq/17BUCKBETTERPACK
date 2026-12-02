local COVER_IMAGE = "noteSplashes/holds/BloodSplashHOLD"

local ANIM_START = "sustain cover intro"
local ANIM_LOOP  = "sustain cover loop"
local ANIM_END   = "sustain cover end"

local COVER_SCALE = 1
local STRUM_OFFSET_X = 1
local STRUM_OFFSET_Y = 0

local OFFSET_START_X, OFFSET_START_Y = 0, 0
local OFFSET_LOOP_X,  OFFSET_LOOP_Y  = 0, 0
local OFFSET_END_X,   OFFSET_END_Y   = 0, 0

local frameRate = 24
local HSpashes = {}

function onCreatePost()
    for i = 0, 7 do
        local i_s = tostring(i)
        local tag = 'cover'..i_s

        makeAnimatedLuaSprite(tag, COVER_IMAGE, 0, 0)
        setObjectCamera(tag, "camHUD")

        addAnimationByPrefix(tag, "start", ANIM_START, frameRate, false)
        addAnimationByPrefix(tag, "loop",  ANIM_LOOP,  frameRate, true)
        addAnimationByPrefix(tag, "end",   ANIM_END,   frameRate, false)

        addLuaSprite(tag, true)
        setProperty(tag..".visible", false)

        HSpashes[i_s] = {isPlaying = false, isEnding = false}
    end
end

local function startCover(i)
    local i_s = tostring(i)
    local tag = 'cover'..i_s

    setProperty(tag..".visible", true)
    runTimer('timer'..i_s, stepCrochet / 1000)

    if not HSpashes[i_s].isPlaying then
        playAnim(tag, "start", true)
        setProperty(tag..'.offset.x', OFFSET_START_X)
        setProperty(tag..'.offset.y', OFFSET_START_Y)
        HSpashes[i_s].isPlaying = true
        HSpashes[i_s].isEnding = false
    end
end

function goodNoteHit(id, noteData, noteType, isSustainNote)
    if isSustainNote then
        startCover(noteData + 4)
    end
end

function onTimerCompleted(tag)
    if string.sub(tag, 1, 5) == 'timer' then
        local i_s = string.sub(tag, 6)
        HSpashes[i_s].isPlaying = false

        if tonumber(i_s) < 4 then
            HSpashes[i_s].isEnding = false
            setProperty('cover'..i_s..'.visible', false)
            return
        end

        HSpashes[i_s].isEnding = true
        playAnim('cover'..i_s, "end", true)
        setProperty('cover'..i_s..'.offset.x', OFFSET_END_X)
        setProperty('cover'..i_s..'.offset.y', OFFSET_END_Y)
    end
end

function onUpdatePost(elapsed)
    for i = 0, 7 do
        local i_s = tostring(i)
        local tag = 'cover'..i_s

        if getProperty(tag..'.visible') then
            local animName = getProperty(tag..'.animation.curAnim.name')
            local finished = getProperty(tag..'.animation.curAnim.finished')

            if finished then
                if animName == 'start' then
                    playAnim(tag, 'loop', true)
                    setProperty(tag..'.offset.x', OFFSET_LOOP_X)
                    setProperty(tag..'.offset.y', OFFSET_LOOP_Y)
                elseif animName == 'end' then
                    setProperty(tag..'.visible', false)
                    HSpashes[i_s].isEnding = false
                end
            end

            setObjectOrder(tag, getObjectOrder('strumLineNotes') + 999)

            local strumX  = getPropertyFromGroup('strumLineNotes', i, 'x')
            local strumY  = getPropertyFromGroup('strumLineNotes', i, 'y')
            local sScaleX = getPropertyFromGroup('strumLineNotes', i, 'scale.x')
            local sScaleY = getPropertyFromGroup('strumLineNotes', i, 'scale.y')
            local sWidth  = getPropertyFromGroup('strumLineNotes', i, 'width')
            local sHeight = getPropertyFromGroup('strumLineNotes', i, 'height')

            setProperty(tag..'.scale.x', sScaleX * COVER_SCALE)
            setProperty(tag..'.scale.y', sScaleY * COVER_SCALE)

            local cWidth  = getProperty(tag..'.width')
            local cHeight = getProperty(tag..'.height')

            setProperty(tag..'.x', strumX + STRUM_OFFSET_X + (sWidth - cWidth) * 0.5)
            setProperty(tag..'.y', strumY + STRUM_OFFSET_Y + (sHeight - cHeight) * 0.5)
        end
    end
end

local function cancelCover(i)
    local i_s = tostring(i)
    if getProperty('cover'..i_s..'.visible') and not HSpashes[i_s].isEnding then
        cancelTimer('timer'..i_s)
        setProperty('cover'..i_s..'.visible', false)
        HSpashes[i_s].isPlaying = false
    end
end

function onKeyRelease(key)
    cancelCover(key + 4)
end

function noteMiss(id, noteData, noteType, isSustainNote)
    cancelCover(noteData + 4)
end