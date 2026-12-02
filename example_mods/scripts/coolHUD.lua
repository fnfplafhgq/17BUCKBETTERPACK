local blotOffsets = {
	diesisiete = {x = -100, y = -200},
	armageddon = {x = -280, y = 100},
	orbeatz = {x = -350, y = -150},
	joner = {x = 400, y = -430},
	cortibound = {x = 400, y = -150},
	['17cum'] = {x = -150, y = -250},
	thughead = {x = -540, y = -300},
	p1nkd4mncute = {x = 450, y = -120},
	knockback = {x = -300, y = -250},
	['2groovy'] = {x = -300, y = -150},
	negruras = {x = -350, y = -150},
	['77rings'] = {x = -210, y = -150},
	nether = {x = -350, y = -150},
	sunset = {x = -350, y = -150},
	['buenas-tardes'] = {x = -250, y = -150},
	yonerhead = {x = -500, y = -250},
    huevo = {x = -200, y = -100},
    bodriotastico = {x = -250, y = -150},
    kevinteenbucks = {x = -450, y = -150},
    horse = {x = 200, y = -150},
    ['15lucas'] = {x = 380, y = -150}
}
local defaultBlotOffset = {x = -250, y = -150}

local songKey = (string.lower(tostring(songPath)):gsub('[^%w]', ''))
local blotOffset = blotOffsets[songKey] or defaultBlotOffset

local gameBlotX = getMidpointX('boyfriend') + blotOffset.x
local gameBlotY = getMidpointY('boyfriend') + blotOffset.y
local hudBlotX = -1000
local hudBlotY = 1000

local gameBlotScale = 0.85
local hudBlotScale = 0.7
local blotBaseScale = 0.85
local blotScale = gameBlotScale

local blotCam = 'game'
local posBlotX = gameBlotX
local posBlot = gameBlotY

local noteHits = 0
local anguloRating = 0
local anguloCombo = 0

local blotHue = 0
local targetHue = 0
local hueStep = 1
local smoothSpeed = 5

local blotTags = {'blot', 'rating', 'comboSprite', 'Maxcom1', 'Maxcom2', 'Maxcom3', 'Maxcom4'}
local blotLayerOrder = {'blot', 'rating', 'comboSprite', 'Maxcom4', 'Maxcom3', 'Maxcom2', 'Maxcom1'}

function splitNumberDynamic(num)
    local str = tostring(num)
    local result = {}
    for i = 1, #str do
        table.insert(result, string.sub(str, i, i))
    end
    return result
end

function lerp(a, b, ratio)
    return a + ratio * (b - a)
end

function sendBehindNotes(tag)
    local noteIdx = getObjectOrder('noteGroup')
    if noteIdx < 0 then
        noteIdx = getObjectOrder('strumLineNotes')
    end
    local myIdx = getObjectOrder(tag)
    if noteIdx < 0 or myIdx < 0 then return end
    if myIdx < noteIdx then noteIdx = noteIdx - 1 end
    setObjectOrder(tag, noteIdx)
end

function cancelBlotTweens()
    cancelTimer('blotFadeDelay')
    cancelTween('blotUp')
    cancelTween('blotFade')
    cancelTween('blotFall')
    cancelTween('ratingFade')
    cancelTween('ratingRot')
    cancelTween('comboFade')
    cancelTween('comboRot')
    for i = 1, 4 do
        cancelTween('maxFade' .. i)
        cancelTween('maxRot' .. i)
    end
end

function setBlotCamera(cam)
    cam = string.lower(tostring(cam))
    if string.find(cam, 'hud') then
        blotCam = 'hud'
        posBlotX = hudBlotX
        posBlot = hudBlotY
        blotScale = hudBlotScale
    else
        blotCam = 'game'
        posBlotX = gameBlotX
        posBlot = gameBlotY
        blotScale = gameBlotScale
    end

    applyBlotScale()

    cancelTween('blotUp')
    cancelTween('blotFall')

    for _, tag in ipairs(blotTags) do
        setObjectCamera(tag, blotCam)
        if blotCam == 'hud' then
            setScrollFactor(tag, 0, 0)
        else
            setScrollFactor(tag, 0.85, 0.85)
        end
    end

    setProperty('blot.x', posBlotX)
    setProperty('blot.y', posBlot)

    if blotCam == 'hud' then
        sendBlotBehindNotes()
    else
        bringBlotToFront()
    end
end

function applyBlotScale()
    local f = blotScale / blotBaseScale
    scaleObject('blot', blotScale, blotScale)
    scaleObject('rating', 0.6 * f, 0.6 * f)
    scaleObject('comboSprite', 0.6 * f, 0.6 * f)
end

function sendBlotBehindNotes()
    for _, tag in ipairs(blotLayerOrder) do
        local limit = getObjectOrder('noteGroup')
        if limit < 0 then
            limit = getObjectOrder('strumLineNotes')
        end
        if limit < 0 then
            return
        end
        local current = getObjectOrder(tag)
        if current > limit then
            setObjectOrder(tag, limit)
        else
            setObjectOrder(tag, limit - 1)
        end
    end
end

function bringBlotToFront()
    for _, tag in ipairs(blotLayerOrder) do
        removeLuaSprite(tag, false)
        addLuaSprite(tag, true)
    end
end

function onCreatePost()
    setPropertyFromClass('ClientPrefs', 'comboOffset', {0, 9999, 0})
    setProperty('showComboNum', false)
    setProperty('comboGroup.visible', false)
    setProperty('ratingGroup.visible', false)
    setProperty('scoreTxt.visible', false)
    setProperty('healthBar.visible', false)

    local scoreBaseX = 1085
    local scoreBaseY = downscroll and 60 or 530

    makeAnimatedLuaSprite('scoreStatic', 'ui/ratings/GAMEPLAY_UI_ASSETS', scoreBaseX, scoreBaseY)
    addAnimationByPrefix('scoreStatic', 'idle', (downscroll and 'downscroll score' or 'score'), 24, true)
    scaleObject('scoreStatic', 0.6, 0.6)
    setObjectCamera('scoreStatic', 'hud')
    addLuaSprite('scoreStatic', false)

    for i = 1, 10 do
        local tag = 'ScoreNum' .. i
        makeAnimatedLuaSprite(tag, 'ui/ratings/GAMEPLAY_UI_ASSETS', 0, 0)
        for n = 0, 9 do addAnimationByPrefix(tag, n .. 'anim', n .. ' d num', 24, true) end
        setObjectCamera(tag, 'hud')
        setProperty(tag .. '.visible', false)
        addLuaSprite(tag, false)
    end

    sendBehindNotes('scoreStatic')
    for i = 10, 1, -1 do sendBehindNotes('ScoreNum' .. i) end

    makeAnimatedLuaSprite('blot', 'ui/ratings/GAMEPLAY_UI_ASSETS', posBlotX, posBlot)
    addAnimationByPrefix('blot', '1', 'blot0', 24, false)
    addAnimationByPrefix('blot', '2', 'blot 2', 24, false)
    addLuaSprite('blot', true)
    scaleObject('blot', 0.85, 0.85)
    setProperty('blot.alpha', 0)
    setProperty('blot.color', getColorFromHex('FF0000'))

    initLuaShader('adjustColorBLOT')
    setSpriteShader('blot', 'adjustColorBLOT')

    makeAnimatedLuaSprite('rating', 'ui/ratings/GAMEPLAY_UI_ASSETS', 0, 0)
    addAnimationByPrefix('rating', 'sick', 'sick', 24, false)
    addAnimationByPrefix('rating', 'good', 'good', 24, false)
    addAnimationByPrefix('rating', 'bad', 'bad', 24, false)
    addAnimationByPrefix('rating', 'shit', 'shit', 24, false)
    addLuaSprite('rating', true)
    scaleObject('rating', 0.6, 0.6)
    setProperty('rating.alpha', 0)

    makeAnimatedLuaSprite('comboSprite', 'ui/ratings/GAMEPLAY_UI_ASSETS', 0, 0)
    addAnimationByPrefix('comboSprite', 'combo', 'combo', 24, false)
    addLuaSprite('comboSprite', true)
    scaleObject('comboSprite', 0.6, 0.6)
    setProperty('comboSprite.alpha', 0)

    for i = 1, 4 do
        local tag = 'Maxcom' .. i
        makeAnimatedLuaSprite(tag, 'ui/ratings/GAMEPLAY_UI_ASSETS', 0, 0)
        for n = 0, 9 do addAnimationByPrefix(tag, n .. 'numComb', n .. ' num', 24, false) end
        addLuaSprite(tag, true)
        setProperty(tag .. '.alpha', 0)
        scaleObject(tag, 0.6, 0.6)
    end

    setBlotCamera(blotCam)
end

function onStepHit()
if songKey == 'kevinteenbucks' then
if curStep == 1330 then
setBlotCamera('hud')
elseif curStep == 1600 then
setBlotCamera('game')
        end
    end
if songKey == 'bodriotastico' then
if curStep == 912 then
hudBlotX = 600
hudBlotY = 200
setBlotCamera('hud')
elseif curStep == 1424 then
setBlotCamera('game')
        end
    end
end

function onUpdate(elapsed)
    blotHue = lerp(blotHue, targetHue, math.min(1, elapsed * smoothSpeed))

    setShaderFloat('blot', 'hue', blotHue)
    setShaderFloat('blot', 'saturation', 1.0)
    setShaderFloat('blot', 'brightness', 50)
    setShaderFloat('blot', 'contrast', 70)

    updateHUDNumbers('ScoreNum', score, 'scoreStatic', 135, (downscroll and -50 or 90), 0.7, 55)

    local comboVal = getProperty('combo')
    local f = blotScale / blotBaseScale
    updateHUDNumbers('Maxcom', comboVal, 'blot', 230 * f, 185 * f, 0.6 * f, 40 * f)

    setProperty('rating.x', getProperty('blot.x') - 5 * f)
    setProperty('rating.y', getProperty('blot.y') + 85 * f)
    setProperty('comboSprite.x', getProperty('blot.x') - 35 * f)
    setProperty('comboSprite.y', getProperty('blot.y') + 175 * f)
end

function updateHUDNumbers(tagPrefix, value, parentTag, offX, offY, baseScale, spacing)
    local strVal = tostring(value)
    local numDigits = #strVal
    local anchorX = getProperty(parentTag .. '.x') + offX
    local anchorY = getProperty(parentTag .. '.y') + offY
    local reorder = (tagPrefix == 'Maxcom' and blotCam ~= 'hud')
    local parentOrder = reorder and getObjectOrder(parentTag) or 0

    for i = 1, 10 do
        local tag = tagPrefix .. i
        if i <= numDigits then
            local charIdx = numDigits - i + 1
            local digit = string.sub(strVal, charIdx, charIdx)
            setProperty(tag .. '.visible', true)
            local anim = (tagPrefix == 'ScoreNum') and digit .. 'anim' or digit .. 'numComb'
            objectPlayAnimation(tag, anim, true)
            if reorder then
                setObjectOrder(tag, parentOrder + 20 - i)
            end
            local dynamicScale = baseScale * (0.85 ^ (i - 1))
            scaleObject(tag, dynamicScale, dynamicScale)
            local stepX = (i - 1) * (spacing * (0.9 ^ (i - 1)))
            setProperty(tag .. '.x', anchorX - stepX)
            if downscroll and tagPrefix == 'ScoreNum' then
                setProperty(tag .. '.y', anchorY)
            else
                setProperty(tag .. '.y', anchorY + ((baseScale - dynamicScale) * 115))
            end
        else
            setProperty(tag .. '.visible', false)
        end
    end
end

function goodNoteHit(id, dir, type, sustain)
    if not sustain then
        noteHits = noteHits + 1
        targetHue = targetHue + hueStep

        local possiveis = {10, -10}
        anguloRating = possiveis[getRandomInt(1, 2)]
        anguloCombo = possiveis[getRandomInt(1, 2)]

        cancelBlotTweens()

        setProperty('rating.angle', 0)
        setProperty('comboSprite.angle', 0)
        for i = 1, 4 do
            setProperty('Maxcom' .. i .. '.angle', 0)
        end

        setProperty('blot.alpha', 1)
        setProperty('blot.y', posBlot)
        doTweenY('blotUp', 'blot', posBlot - 55, 0.3, 'quadOut')

        objectPlayAnimation('blot', (noteHits % 2 == 0 and '2' or '1'), true)
        setProperty('comboSprite.alpha', 1)
        objectPlayAnimation('comboSprite', 'combo')

        local rating = getProperty('notes.members[' .. id .. '].rating')
        objectPlayAnimation('rating', rating)
        setProperty('rating.alpha', 1)

        for i = 1, 4 do setProperty('Maxcom' .. i .. '.alpha', 1) end

        runTimer('blotFadeDelay', 1)
    end
end

function onTimerCompleted(tag)
    if tag == 'blotFadeDelay' then
        local fallDistance = getProperty('blot.y') + 200
        doTweenAlpha('blotFade', 'blot', 0, 0.8, 'cubeIn')
        doTweenY('blotFall', 'blot', fallDistance, 0.7, 'cubeIn')
        doTweenAlpha('ratingFade', 'rating', 0, 0.6, 'cubeIn')
        doTweenAngle('ratingRot', 'rating', anguloRating, 0.6, 'quadOut')
        doTweenAlpha('comboFade', 'comboSprite', 0, 0.6, 'cubeIn')
        doTweenAngle('comboRot', 'comboSprite', anguloCombo, 0.6, 'quadOut')
        for i = 1, 4 do
            doTweenAlpha('maxFade' .. i, 'Maxcom' .. i, 0, 0.6, 'cubeIn')
            doTweenAngle('maxRot' .. i, 'Maxcom' .. i, anguloCombo, 0.6, 'quadOut')
        end
    end
end

function noteMiss()
    noteHits = 0
    setProperty('comboSprite.alpha', 0)
    for i = 1, 4 do setProperty('Maxcom' .. i .. '.alpha', 0) end
end