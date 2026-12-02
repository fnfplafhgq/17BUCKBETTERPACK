local colors = {'purple', 'blue', 'green', 'red'}
local colorsUpper = {'Purple', 'Blue', 'Green', 'Red'}

local normalOfs = {x = -20, y = 60}

local playerIsHolding = {false, false, false, false}
local prefix = 'holdCover'

function onCreatePost()
    precacheImage('holdCovers/strum-holds')
    for i = 1, 4 do
        local colorUpper = colorsUpper[i]
        createSprite(colorUpper, 'BF')
        createSprite(colorUpper, 'DAD')
    end
end

function onCountdownStarted()
    local noteLayer = getObjectOrder('noteGroup') - 1
    if noteLayer < 0 then noteLayer = 0 end

    for i = 1, 4 do
        local colorUpper = colorsUpper[i]
        setObjectOrder(prefix..colorUpper..'BF', noteLayer)
        setObjectOrder(prefix..colorUpper..'DAD', noteLayer)
    end
end

function onUpdatePost(elapsed)
    local offX, offY = normalOfs.x, normalOfs.y

    for i = 0, 3 do
        local colorUpper = colorsUpper[i+1]
        
        local cpuTag = prefix..colorUpper..'DAD'
        if getProperty(cpuTag..'.visible') then
            if getPropertyFromGroup('strumLineNotes', i, 'animation.curAnim.name') == 'static' then
                setProperty(cpuTag..'.visible', false)
            else
                setProperty(cpuTag..'.x', getPropertyFromGroup('strumLineNotes', i, 'x') + offX)
                setProperty(cpuTag..'.y', getPropertyFromGroup('strumLineNotes', i, 'y') + offY)
                setProperty(cpuTag..'.alpha', getPropertyFromGroup('strumLineNotes', i, 'alpha'))
            end
        end

        local bfTag = prefix..colorUpper..'BF'
        if getProperty(bfTag..'.visible') then
            local bfAnim = getProperty(bfTag..'.animation.curAnim.name')
            local animFinished = getProperty(bfTag..'.animation.curAnim.finished')

            if bfAnim == 'end' and animFinished then
                setProperty(bfTag..'.visible', false)
            else
                local bfStrumIndex = i + 4
                setProperty(bfTag..'.x', getPropertyFromGroup('strumLineNotes', bfStrumIndex, 'x') + offX)
                setProperty(bfTag..'.y', getPropertyFromGroup('strumLineNotes', bfStrumIndex, 'y') + offY)
                setProperty(bfTag..'.alpha', getPropertyFromGroup('strumLineNotes', bfStrumIndex, 'alpha'))
            end
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
if curStep >= 144 and curStep <= 1199 then
    if isSustainNote then
        local dirIndex = direction + 1
        local tag = prefix..colorsUpper[dirIndex]..'BF'
        playerIsHolding[dirIndex] = true

        if not getProperty(tag..'.visible') or getProperty(tag..'.animation.curAnim.name') == 'end' then
            setProperty(tag..'.visible', true)
            playAnim(tag, 'hold', true)
        end
        
        local animName = getPropertyFromGroup('notes', id, 'animation.curAnim.name')
        if string.find(animName, 'end') ~= nil or stringEndsWith(animName, 'end') then
            playAnim(tag, 'end', true)
            playerIsHolding[dirIndex] = false
            end
        end
    end
end

function onKeyRelease(direction)
    local dirIndex = direction + 1
    local tag = prefix..colorsUpper[dirIndex]..'BF'
    if playerIsHolding[dirIndex] and getProperty(tag..'.animation.curAnim.name') == 'hold' then
        setProperty(tag..'.visible', false)
        playerIsHolding[dirIndex] = false
    end
end

function noteMiss(id, direction, noteType, isSustainNote)
    local dirIndex = direction + 1
    setProperty(prefix..colorsUpper[dirIndex]..'BF.visible', false)
    playerIsHolding[dirIndex] = false
end

function onSpawnNote(id, direction, noteType, isSustainNote)
    if isSustainNote then
        setPropertyFromGroup('notes', id, 'alpha', 0.65)
        setPropertyFromGroup('notes', id, 'multAlpha', 0.65)
    end
end

function createSprite(colorUpper, suffix)
    local tag = prefix..colorUpper..suffix
    local colorLower = string.lower(colorUpper)
    
    makeAnimatedLuaSprite(tag, 'holdCovers/strum-holds', 0, 0)
    addAnimationByPrefix(tag, 'hold', 'hold splash '..colorLower..' 1', 24, true)
    if suffix == 'BF' then
        addAnimationByPrefix(tag, 'end', 'note splash '..colorLower..' end 1', 24, false)
    end
    scaleObject(tag, 0.7, 0.7)
    setProperty(tag..'.antialiasing', getPropertyFromClass('backend.ClientPrefs', 'data.antialiasing'))
    
    addLuaSprite(tag, false)
    setProperty(tag..'.visible', false)
    setObjectCamera(tag, 'camHUD')
end
