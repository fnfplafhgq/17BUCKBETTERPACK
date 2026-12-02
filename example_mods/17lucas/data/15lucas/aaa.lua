
local pohsan = false

function onCreatePost()
    makeLuaSprite('porky', 'porky', 450, 185)
    addLuaSprite('porky')
   setProperty('funkyzoom;camGame.x', 0.7)
end

local a = 0
local sinSpeed, sinPower = 1, 1
function onUpdatePost(elapsed)
    if not pohsan then
        a = a+elapsed
        setProperty('porky.scale.x', math.sin(a*sinSpeed)*sinPower)
        setProperty('porky.scale.y', math.cos(a*sinSpeed)*sinPower)
        setProperty('porky.x', 450 + math.cos(a*sinSpeed)*sinPower*20)
        setProperty('porky.y', math.abs(185 + math.sin(a*sinSpeed*2)*sinPower*20))
        setProperty('porky.angle', a*15)
    else
        a = a+elapsed*100
        setProperty('porky.scale.x', (math.sin(a*sinSpeed)*sinPower))
        setProperty('porky.scale.y', (math.cos(a*sinSpeed)*sinPower))
        setProperty('porky.angle', a*10)
        setProperty('porky.x', 450 + math.cos(a*sinSpeed)*sinPower*20)
        setProperty('porky.y', math.abs(185 + math.sin(a*sinSpeed*2)*sinPower*20))
        setProperty('dad.scale.x', math.sin(a*sinSpeed)*sinPower)
        setProperty('dad.scale.y', math.cos(a*sinSpeed)*sinPower)
        setProperty('dad.angle', a*10)
        setProperty('boyfriend.scale.x', math.sin(a*sinSpeed)*sinPower)
        setProperty('boyfriend.scale.y', math.cos(a*sinSpeed)*sinPower)
        setProperty('boyfriend.angle', a*10)
    end
end

function onStepHit()
    if curStep == 736 then
        pohsan = true
    end
end