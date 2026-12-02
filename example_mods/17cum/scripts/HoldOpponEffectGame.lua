local offsetX     = -15
local offsetY     = 55
local coverScale  = 1.2
local alphaMult   = 1
local frameRate   = 24
local playEndAnim = false
local holdTimeout = 1.5

local colors  = {"Purple", "Blue", "Green", "Red"}
local holding = {}
local ending  = {}

local function coverTag(i)
    return 'holdCoverCam'..i
end

function onCreatePost()
    for i = 0, 3 do
        local tag = coverTag(i)
        local color = colors[i + 1]
        makeAnimatedLuaSprite(tag, 'HoldNoteEffect/holdCover'..color)
        addAnimationByPrefix(tag, 'loop', 'holdCover'..color, frameRate, true)
        addAnimationByPrefix(tag, 'end', 'holdCoverEnd'..color, frameRate, false)
        setObjectCamera(tag, 'camGame')
        setScrollFactor(tag, 1, 1)
        scaleObject(tag, coverScale, coverScale, false)
        setProperty(tag..'.visible', false)
        addLuaSprite(tag, true) -- criado no onCreatePost: fica acima das strums/notas
        holding[i] = false
        ending[i] = false
    end
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
    if not isSustainNote then return end
    if noteData < 0 or noteData > 3 then return end
    if noteType == 'char_jean' or getPropertyFromGroup('notes', membersIndex, 'gfNote') then return end

    local tag = coverTag(noteData)
    ending[noteData] = false
    setProperty(tag..'.visible', true)

    if not holding[noteData] then
        holding[noteData] = true
        playAnim(tag, 'loop', true)
    end

    runTimer('holdCoverCamEnd'..noteData, (stepCrochet / 1000) * holdTimeout)
end

function onTimerCompleted(tag)
    for i = 0, 3 do
        if tag == 'holdCoverCamEnd'..i then
            holding[i] = false
            if playEndAnim then
                ending[i] = true
                playAnim(coverTag(i), 'end', true)
            else
                setProperty(coverTag(i)..'.visible', false)
            end
        end
    end
end

function onUpdatePost()
    for i = 0, 3 do
        local tag = coverTag(i)

        -- centro da strum do oponente (já está no camGame)
        local cx = getPropertyFromGroup('opponentStrums', i, 'x') + getPropertyFromGroup('opponentStrums', i, 'width') / 2
        local cy = getPropertyFromGroup('opponentStrums', i, 'y') + getPropertyFromGroup('opponentStrums', i, 'height') / 2

        setProperty(tag..'.x', cx - getProperty(tag..'.frameWidth') / 2 + offsetX)
        setProperty(tag..'.y', cy - getProperty(tag..'.frameHeight') / 2 + offsetY)
        setProperty(tag..'.alpha', getPropertyFromGroup('opponentStrums', i, 'alpha') * alphaMult)

        if ending[i] and getProperty(tag..'.animation.curAnim.finished') then
            setProperty(tag..'.visible', false)
            ending[i] = false
        end
    end
end
