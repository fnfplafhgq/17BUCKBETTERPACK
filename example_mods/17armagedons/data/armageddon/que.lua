
function onCreate()
    makeLuaSprite('dusty', 'stages/armageddon/dusty', -450, 225)
    setScrollFactor('dusty', 0.65, 0.65)
    addLuaSprite('dusty')

    makeAnimatedLuaSprite('4cent', 'stages/armageddon/angf', 150, 75)
    addAnimationByPrefix('4cent', "idle", "angf", 24, true)
    setScrollFactor('4cent', 0.65,0.65)
    scaleObject("4cent", 1.4, 1.4)
    addLuaSprite('4cent')
end
local que = 0
local sinPower, sinSpeed = 100, 1
function onUpdate(elapsed)
    que = que+elapsed
    setProperty('dusty.offset.y', math.abs(math.sin(que*sinSpeed)*sinPower))
end
