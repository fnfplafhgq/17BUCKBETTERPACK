local segments = {
    {startStep = 144, endStep = 640, height = 20, period = 4},
    {startStep = 672, endStep = 784, height = 20, period = 4},
    {startStep = 944, endStep = 1200, height = 20, period = 4}
}

local targets = {
    {tag = 'bar'},
    {group = 'playerStrums'},
    {tag = 'camGame'}
}

local keyCount = 4
local lastOffset = 0

local function getPadding()
    local maxHeight = 0
    for _, segment in ipairs(segments) do
        if segment.height > maxHeight then
            maxHeight = segment.height
        end
    end
    return maxHeight
end

function onCreatePost()
    setProperty('camGame.height', screenHeight + getPadding())
end

local function getOffset()
    for _, segment in ipairs(segments) do
        if curDecStep >= segment.startStep and curDecStep < segment.endStep then
            local phase = (curDecStep - segment.startStep) / segment.period
            return -math.abs(math.sin(math.pi * phase)) * segment.height
        end
    end
    return 0
end

local function moveTarget(target, delta)
    if target.group then
        for i = 0, keyCount - 1 do
            local y = getPropertyFromGroup(target.group, i, 'y')
            if y then
                setPropertyFromGroup(target.group, i, 'y', y + delta)
            end
        end
    else
        local y = getProperty(target.tag .. '.y')
        if y then
            setProperty(target.tag .. '.y', y + delta)
        end
    end
end

function onUpdate(elapsed)
    local offset = getOffset()
    local delta = offset - lastOffset
    if delta == 0 then return end
    for _, target in ipairs(targets) do
        moveTarget(target, delta)
    end
    lastOffset = offset
end