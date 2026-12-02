-- shitiest thing i do lol
local blockImage    = 'minecraft_block'
local blockSize     = 150
local scrollFactor  = 0.8
local floorY        = 800
local minX          = -800
local maxX          = 1900
local spawnMin      = 0.25
local spawnMax      = 0.9
local gravity       = 1400
local snapToGrid    = true
local maxBlocks     = 50
local fadeTime      = 0.1
local frontOfChars  = false

local blocks = {}
local idCounter = 0
local spawnTimer = 0
local nextSpawn = 0.5
local clearing = false
local clearAlpha = 1

local function surfaceY(x)
    local y = floorY - blockSize
    for i = 1, #blocks do
        local b = blocks[i]
        if b.settled and math.abs(b.x - x) < blockSize - 1 then
            local top = b.y - blockSize
            if top < y then y = top end
        end
    end
    return y
end

local function spawnBlock()
    local camTop = getProperty('camGame.scroll.y') * scrollFactor
    local y = camTop - blockSize - getRandomInt(150, 350)

    local x = nil
    for _ = 1, 8 do
        local tryX
        if snapToGrid then
            local cols = math.floor((maxX - minX) / blockSize)
            tryX = minX + getRandomInt(0, cols) * blockSize
        else
            tryX = getRandomFloat(minX, maxX)
        end
        if surfaceY(tryX) > y + blockSize * 2 then
            x = tryX
            break
        end
    end
    if x == nil then return false end

    idCounter = idCounter + 1
    local tag = 'fallingBlock' .. idCounter
    makeLuaSprite(tag, blockImage, x, y)
    setGraphicSize(tag, blockSize, blockSize)
    updateHitbox(tag)
    setScrollFactor(tag, scrollFactor, scrollFactor)
    addLuaSprite(tag, frontOfChars)

    table.insert(blocks, {tag = tag, x = x, y = y, vy = 0, settled = false})
    return true
end

function onCreate()
    precacheImage(blockImage)
end

function onUpdate(elapsed)
    if clearing then
        clearAlpha = clearAlpha - elapsed / fadeTime
        if clearAlpha <= 0 then
            for i = 1, #blocks do
                removeLuaSprite(blocks[i].tag, true)
            end
            blocks = {}
            clearing = false
            clearAlpha = 1
            spawnTimer = 0
            nextSpawn = 1
        else
            for i = 1, #blocks do
                setProperty(blocks[i].tag .. '.alpha', clearAlpha)
            end
        end
        return
    end

    spawnTimer = spawnTimer + elapsed
    if spawnTimer >= nextSpawn then
        spawnTimer = 0
        nextSpawn = getRandomFloat(spawnMin, spawnMax)
        if #blocks >= maxBlocks or not spawnBlock() then
            clearing = true
            return
        end
    end

    for i = 1, #blocks do
        local b = blocks[i]
        if not b.settled then
            b.vy = b.vy + gravity * elapsed
            local newY = b.y + b.vy * elapsed
            local land = surfaceY(b.x)
            if newY >= land then
                newY = land
                b.vy = 0
                b.settled = true
            end
            b.y = newY
            setProperty(b.tag .. '.y', newY)
        end
    end
end