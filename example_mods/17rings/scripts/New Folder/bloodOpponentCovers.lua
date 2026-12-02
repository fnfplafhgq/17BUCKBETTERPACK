local COVER_PREFIX = "ncOppCover_"
local TIMER_PREFIX = "ncOppTimer_"

local COVER_IMAGE = "noteSplashes/holds/BloodSplashHOLD"

local ANIM_START = "sustain cover intro"
local ANIM_LOOP  = "sustain cover loop"
local ANIM_END   = "sustain cover end"

local COVER_SCALE = 1
local STRUM_OFFSET_X = 1
local STRUM_OFFSET_Y = 0

local OPP_COVER_SCALE = 1
local OPP_OFFSET_X = 1
local OPP_OFFSET_Y = 0

local OFFSET_START_X, OFFSET_START_Y = 0, 0
local OFFSET_LOOP_X,  OFFSET_LOOP_Y  = 0, 0
local OFFSET_END_X,   OFFSET_END_Y   = 0, 0

local frameRate = 24
local HSpashes = {}

local oppAlphaMult = 1

function ncOppHoldCoverAlpha(alpha)
    oppAlphaMult = alpha
    for i = 0, 4 do
        setProperty(COVER_PREFIX..tostring(i)..'.alpha', alpha)
    end
end

function onCreatePost()
    for i = 0, 7 do
        local i_s = tostring(i)
        local tag = COVER_PREFIX..i_s

        makeAnimatedLuaSprite(tag, COVER_IMAGE, 0, 0)

        if i < 4 then
            setObjectCamera(tag, "camGame")
            setScrollFactor(tag, 1, 1)
        else
            setObjectCamera(tag, "camHUD")
        end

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
    local tag = COVER_PREFIX..i_s

    setProperty(tag..".visible", true)
    runTimer(TIMER_PREFIX..i_s, stepCrochet / 1000)

    if not HSpashes[i_s].isPlaying then
        playAnim(tag, "start", true)
        setProperty(tag..'.offset.x', OFFSET_START_X)
        setProperty(tag..'.offset.y', OFFSET_START_Y)
        HSpashes[i_s].isPlaying = true
        HSpashes[i_s].isEnding = false
    end
end

function opponentNoteHit(id, noteData, noteType, isSustainNote)
    if isSustainNote then
        startCover(noteData)
    end
end

function onTimerCompleted(tag)
    if string.sub(tag, 1, #TIMER_PREFIX) == TIMER_PREFIX then
        local i_s = string.sub(tag, #TIMER_PREFIX + 1)
        if HSpashes[i_s] == nil then return end
        HSpashes[i_s].isPlaying = false

        if tonumber(i_s) < 4 then
            HSpashes[i_s].isEnding = false
            setProperty(COVER_PREFIX..i_s..'.visible', false)
            return
        end

        HSpashes[i_s].isEnding = true
        playAnim(COVER_PREFIX..i_s, "end", true)
        setProperty(COVER_PREFIX..i_s..'.offset.x', OFFSET_END_X)
        setProperty(COVER_PREFIX..i_s..'.offset.y', OFFSET_END_Y)
    end
end

function onUpdatePost(elapsed)
    for i = 0, 7 do
        local i_s = tostring(i)
        local tag = COVER_PREFIX..i_s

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

            local cScale = COVER_SCALE
            local offX   = STRUM_OFFSET_X
            local offY   = STRUM_OFFSET_Y
            if i < 4 then
                cScale = OPP_COVER_SCALE
                offX   = OPP_OFFSET_X
                offY   = OPP_OFFSET_Y

                local strumAlpha = getPropertyFromGroup('strumLineNotes', i, 'alpha')
                setProperty(tag..'.alpha', strumAlpha * oppAlphaMult)
            end

            setProperty(tag..'.scale.x', sScaleX * cScale)
            setProperty(tag..'.scale.y', sScaleY * cScale)

            local cWidth  = getProperty(tag..'.width')
            local cHeight = getProperty(tag..'.height')

            setProperty(tag..'.x', strumX + offX + (sWidth - cWidth) * 0.5)
            setProperty(tag..'.y', strumY + offY + (sHeight - cHeight) * 0.5)
        end
    end
end

local function cancelCover(i)
    local i_s = tostring(i)
    if getProperty(COVER_PREFIX..i_s..'.visible') and not HSpashes[i_s].isEnding then
        cancelTimer(TIMER_PREFIX..i_s)
        setProperty(COVER_PREFIX..i_s..'.visible', false)
        HSpashes[i_s].isPlaying = false
    end
end

function onKeyRelease(key)
    cancelCover(key + 4)
end

function noteMiss(id, noteData, noteType, isSustainNote)
    cancelCover(noteData + 4)
end