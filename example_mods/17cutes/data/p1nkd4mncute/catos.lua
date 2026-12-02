local IMAGES = {'cats/cat1', 'cats/cat2', 'cats/cat3', 'cats/cat4', 'cats/cat5', 'cats/cat6', 'cats/cat7', 'cats/cat8', 'cats/cat9', 'cats/cat10', 'cats/cat11'}

local START_STEP = 1088 or 1856
local END_STEP   = 1344 or 2102

local SPAWN_EVERY = 0.15
local MAX_CATS    = 100

local MIN_SF, MAX_SF       = 0.3, 1.6
local MIN_SPEED, MAX_SPEED = 800, 1300
local BASE_HEIGHT          = 180

local FLIP_WHEN_GOING_RIGHT = true
local WOBBLE = true
local MARGIN = 500

local cats = {}
local counter = 0
local active = false
local timer = 0

function onCreatePost()
for i = 1, 13 do
    precacheImage('cats/cat' .. i)
end
end

local function spawnCat()
    if #cats >= MAX_CATS then return end

    counter = counter + 1
    local tag = 'gatoVoador' .. counter
    local img = IMAGES[getRandomInt(1, #IMAGES)]
    local sf  = getRandomFloat(MIN_SF, MAX_SF)
    local dir = getRandomBool(50) and -1 or 1

    makeLuaSprite(tag, img, 0, 0)

    local h = getProperty(tag .. '.height')
    if h <= 0 then h = BASE_HEIGHT end
    local targetH = BASE_HEIGHT * (0.6 + sf * 0.4)
    local s = targetH / h
    scaleObject(tag, s, s)

    setScrollFactor(tag, sf, sf)
    setProperty(tag .. '.antialiasing', true)
    if dir == 1 and FLIP_WHEN_GOING_RIGHT then
        setProperty(tag .. '.flipX', true)
    elseif dir == -1 and not FLIP_WHEN_GOING_RIGHT then
        setProperty(tag .. '.flipX', true)
    end

    local w = getProperty(tag .. '.width')

    local scrollX = getProperty('camGame.scroll.x')
    local scrollY = getProperty('camGame.scroll.y')
    local screenX = (dir == -1) and (screenWidth + MARGIN) or (-w - MARGIN)
    local screenY = getRandomFloat(-60, screenHeight - targetH * 0.6)

    local x = screenX + scrollX * sf
    local y = screenY + scrollY * sf

    setProperty(tag .. '.x', x)
    setProperty(tag .. '.y', y)

    addLuaSprite(tag, sf >= 1)

    table.insert(cats, {
        tag = tag,
        x = x,
        y = y,
        w = w,
        sf = sf,
        speed = getRandomFloat(MIN_SPEED, MAX_SPEED) * (0.5 + sf * 0.5) * dir,
        t = 0,
        phase = getRandomFloat(0, 6.28)
    })
end

function onCreate()
    cats = {}
    counter = 0
    active = false
    timer = 0
end

function onStepHit()
if curStep >= 1088 and curStep < 1344 then
active = true
elseif curStep == 1344 then
active = false

elseif curStep >= 1856 and curStep < 2102 then
active = true
elseif curStep == 2102 then
active = false
    end
end

function onUpdate(elapsed)
    if active then
        timer = timer + elapsed
        while timer >= SPAWN_EVERY do
            timer = timer - SPAWN_EVERY
            spawnCat()
        end
    end

    local scrollX = getProperty('camGame.scroll.x')
    for i = #cats, 1, -1 do
        local c = cats[i]
        c.x = c.x + c.speed * elapsed
        c.t = c.t + elapsed

        setProperty(c.tag .. '.x', c.x)
        if WOBBLE then
            setProperty(c.tag .. '.y', c.y + math.sin(c.t * 3 + c.phase) * 12)
            setProperty(c.tag .. '.angle', math.sin(c.t * 2 + c.phase) * 8)
        end

        local screenX = c.x - scrollX * c.sf
        if (c.speed < 0 and screenX < -c.w - MARGIN - 100)
        or (c.speed > 0 and screenX > screenWidth + MARGIN + 100) then
            removeLuaSprite(c.tag, true)
            table.remove(cats, i)
        end
    end
end
