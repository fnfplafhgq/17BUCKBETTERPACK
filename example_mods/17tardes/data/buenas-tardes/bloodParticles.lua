local bloodEvents = {
    {step = 929, amount = 200, x = 250, y = 440},
    {step = 932, amount = 200, x = getProperty('gf.x') +310, y = getProperty('gf.y') +400}
}

local particleCamera = 'camGame'
local minSize = 5
local maxSize = 15
local minSpeedX = -1850
local maxSpeedX = 1950
local minSpeedY = -2300
local maxSpeedY = 1400
local gravity = 3000
local minLifetime = 0.6
local maxLifetime = 1.5
local spread = 30
local colors = {'8A0303', 'A30000', 'C40000', '660000', '4D0000'}

local particleId = 0
local triggered = {}

function spawnBlood(amount, x, y)
    for i = 1, amount do
        particleId = particleId + 1
        local tag = 'bloodParticle' .. particleId
        local size = getRandomInt(minSize, maxSize)
        local lifetime = getRandomFloat(minLifetime, maxLifetime)

        makeLuaSprite(tag, nil, x + getRandomInt(-spread, spread), y + getRandomInt(-spread, spread))
        makeGraphic(tag, size, size, colors[getRandomInt(1, #colors)])
        setObjectCamera(tag, particleCamera)
        setProperty(tag .. '.velocity.x', getRandomInt(minSpeedX, maxSpeedX))
        setProperty(tag .. '.velocity.y', getRandomInt(minSpeedY, maxSpeedY))
        setProperty(tag .. '.acceleration.y', gravity)
        addLuaSprite(tag, true)
        doTweenAlpha(tag .. 'Fade', tag, 0, lifetime, 'linear')
    end
end

function onStepHit()
    for i = 1, #bloodEvents do
        local event = bloodEvents[i]
        if not triggered[i] and curStep >= event.step then
            triggered[i] = true
            spawnBlood(event.amount, event.x, event.y)
        end
    end
end

function onTweenCompleted(tag)
    local particleTag = string.match(tag, '^(bloodParticle%d+)Fade$')
    if particleTag then
        removeLuaSprite(particleTag, true)
    end
end
