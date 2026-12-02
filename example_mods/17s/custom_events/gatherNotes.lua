local TARGET = 0
local RETURN_TIME = 1.25

local orig = {}
local state = 'idle'
local pending = 0
local count = 8

local function storeOriginals()
    count = getProperty('strumLineNotes.length') or 8
    for i = 0, count - 1 do
        orig[i] = {
            x = getPropertyFromGroup('strumLineNotes', i, 'x'),
            y = getPropertyFromGroup('strumLineNotes', i, 'y'),
            angle = getPropertyFromGroup('strumLineNotes', i, 'angle') or 0
        }
    end
end

local function cancelAllTweens()
    cancelTimer('gatherHold')
    for i = 0, count - 1 do
        cancelTween('gX' .. i)
        cancelTween('gY' .. i)
        cancelTween('gA' .. i)
        cancelTween('rX' .. i)
        cancelTween('rY' .. i)
        cancelTween('rA' .. i)
    end
end

function onEvent(name, value1, value2)
    if name ~= 'gatherNotes' then return end

    local gatherTime = tonumber(value1) or 0.5
    local holdTime = tonumber(value2) or 0.5

    if state == 'idle' then storeOriginals() end

    cancelAllTweens()
    state = 'gathering'

    local targetX = orig[TARGET].x
    local targetY = orig[TARGET].y

    for i = 0, count - 1 do
        noteTweenX('gX' .. i, i, targetX, gatherTime, 'quadOut')
        noteTweenY('gY' .. i, i, targetY, gatherTime, 'quadOut')
        noteTweenAngle('gA' .. i, i, 0, gatherTime, 'quadOut')
    end

    runTimer('gatherHold', gatherTime + holdTime)
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag ~= 'gatherHold' or state ~= 'gathering' then return end

    state = 'returning'
    pending = count * 3

    for i = 0, count - 1 do
        noteTweenX('rX' .. i, i, orig[i].x, RETURN_TIME, 'elasticOut')
        noteTweenY('rY' .. i, i, orig[i].y, RETURN_TIME, 'elasticOut')
        noteTweenAngle('rA' .. i, i, orig[i].angle + 720, RETURN_TIME, 'quadInOut')
    end
end

function onTweenCompleted(tag)
    if state ~= 'returning' then return end

    local kind, idx = string.match(tag, '^r([XYA])(%d+)$')
    if not kind then return end
    idx = tonumber(idx)

    if kind == 'X' then
        setPropertyFromGroup('strumLineNotes', idx, 'x', orig[idx].x)
    elseif kind == 'Y' then
        setPropertyFromGroup('strumLineNotes', idx, 'y', orig[idx].y)
    else
        setPropertyFromGroup('strumLineNotes', idx, 'angle', orig[idx].angle)
    end

    pending = pending - 1
    if pending <= 0 then state = 'idle' end
end