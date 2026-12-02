--my abuela
local stepRanges = {
    {1424, 1936}
}

local clonesPerDirection = 2
local spreadDistance = 240
local cloneDuration = 0.7
local startAlpha = 0.85
local endScaleMultiplier = 0.25
local spinAmount = 200
local moveEase = 'cubeOut'
local fadeEase = 'sineIn'
local useAdditiveBlend = true
local shakeOnHit = false
local shakeIntensity = 0.004
local ignoreSustains = true
local cloneCamera = 'camGame'

local directions = {
    {x = 0,  y = -1},
    {x = 0,  y = 1},
    {x = -1, y = 0},
    {x = 1,  y = 0}
}

local colorNames = {'purple', 'blue', 'green', 'red'}
local cloneId = 0
local activeClones = {}

local function isInsideRange()
    for _, range in ipairs(stepRanges) do
        if curStep >= range[1] and curStep < range[2] then
            return true
        end
    end
    return false
end

local function spawnClone(noteData, texture, startX, startY, baseScale, dirIndex, order)
    cloneId = cloneId + 1
    local id = cloneId
    local tag = 'noteClone' .. id
    local dir = directions[dirIndex]

    local progress = order / clonesPerDirection
    local distance = spreadDistance * progress
    local duration = cloneDuration * (0.7 + 0.3 * progress)
    local alpha = startAlpha * (1 - 0.5 * (order - 1) / math.max(clonesPerDirection, 1))

    makeAnimatedLuaSprite(tag, texture, startX, startY)
    addAnimationByPrefix(tag, 'idle', colorNames[noteData + 1] .. '0', 24, true)
    playAnim(tag, 'idle', true)
    scaleObject(tag, baseScale, baseScale)
    setObjectCamera(tag, cloneCamera)
    setScrollFactor(tag, 1, 1)
    setProperty(tag .. '.alpha', alpha)
    if useAdditiveBlend then
        setBlendMode(tag, 'add')
    end
    addLuaSprite(tag, true)
    activeClones[id] = tag

    local spinDir = (dirIndex % 2 == 0) and -1 or 1

    doTweenX('cloneMoveX' .. id, tag, startX + dir.x * distance, duration, moveEase)
    doTweenY('cloneMoveY' .. id, tag, startY + dir.y * distance, duration, moveEase)
    doTweenX('cloneScaleX' .. id, tag .. '.scale', baseScale * endScaleMultiplier, duration, moveEase)
    doTweenY('cloneScaleY' .. id, tag .. '.scale', baseScale * endScaleMultiplier, duration, moveEase)
    doTweenAngle('cloneSpin' .. id, tag, spinAmount * spinDir, duration, moveEase)
    doTweenAlpha('cloneFade' .. id, tag, 0, duration, fadeEase)
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
    if ignoreSustains and isSustainNote then return end
    if not isInsideRange() then return end

    local startX = getPropertyFromGroup('opponentStrums', noteData, 'x')
    local startY = getPropertyFromGroup('opponentStrums', noteData, 'y')
    local baseScale = getPropertyFromGroup('opponentStrums', noteData, 'scale.x')
    local texture = getPropertyFromGroup('opponentStrums', noteData, 'texture')

    for dirIndex = 1, #directions do
        for order = 1, clonesPerDirection do
            spawnClone(noteData, texture, startX, startY, baseScale, dirIndex, order)
        end
    end

    if shakeOnHit then
        cameraShake(cloneCamera, shakeIntensity, 0.1)
    end
end

function onUpdatePost(elapsed)
    local topOrder = getProperty('members.length')
    for _, tag in pairs(activeClones) do
        setObjectOrder(tag, topOrder)
    end
end

function onTweenCompleted(tag)
    local id = tag:match('^cloneFade(%d+)$')
    if id then
        activeClones[tonumber(id)] = nil
        removeLuaSprite('noteClone' .. id, true)
    end
end