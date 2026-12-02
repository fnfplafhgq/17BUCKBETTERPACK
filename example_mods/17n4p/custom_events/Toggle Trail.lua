
local on = {
    dad = false, bf = false
}
function rgbToHex(array)
	return string.format('%.2x%.2x%.2x', array[1], array[2], array[3])
end
function getIconColor(chr)
	return getColorFromHex(rgbToHex(getProperty(chr .. ".healthColorArray")))
end

function onEvent(n, v1, v2)
    if n == 'Toggle Trail' then
        if v1 == 'dad' then on.dad = not on.dad end
        if v1 == 'bf' or v1 == 'boyfriend' then on.bf = not on.bf end
    end
end

local id = 0
local idd = 0
function goodNoteHit(m, d, t ,s)
    if on.bf and not s then
        id = id+1
        local tag = '_bfTrail'..id
        makeAnimatedLuaSprite(tag, getProperty('boyfriend.imageFile'))
        addLuaSprite(tag)
        setObjectOrder(tag, getObjectOrder('boyfriendGroup')-1)
        setProperty(tag..'.scale.x', getProperty('boyfriend.scale.x')); setProperty(tag..'.scale.y', getProperty('boyfriend.scale.y'))
        setProperty(tag..'.x', getProperty('boyfriend.x')); setProperty(tag..'.y', getProperty('boyfriend.y'))
        setProperty(tag..'.offset.x', getProperty('boyfriend.offset.x')); setProperty(tag..'.offset.y', getProperty('boyfriend.offset.y'))
        setProperty(tag..'.flipX', getProperty('boyfriend.flipX'))
        setProperty(tag..'.color', getIconColor('boyfriend'))
        setProperty(tag..'.animation.frameName', getProperty('boyfriend.animation.frameName'))
        setProperty(tag..'.velocity.y', -200)
        setProperty(tag..'.acceleration.y', -150)
        setProperty(tag..'.alpha', 0.25)
        --setBlendMode(tag, 'add')
        doTweenAlpha('bftrailOut/'..id, tag, 0, 0.75)
        runHaxeCode([[
            game.getLuaObject("]].. tag ..[[").cameras = game.boyfriend.cameras;
        ]])
    end
end
function opponentNoteHit(m, d, t ,s)
    if on.dad and not s then
        idd = idd+1
        local tag = '_dadTrail'..idd
        makeAnimatedLuaSprite(tag, getProperty('dad.imageFile'))
        addLuaSprite(tag)
        setObjectOrder(tag, getObjectOrder('dadGroup')-1)
        setProperty(tag..'.scale.x', getProperty('dad.scale.x')); setProperty(tag..'.scale.y', getProperty('dad.scale.y'))
        setProperty(tag..'.x', getProperty('dad.x')); setProperty(tag..'.y', getProperty('dad.y'))
        setProperty(tag..'.offset.x', getProperty('dad.offset.x')); setProperty(tag..'.offset.y', getProperty('dad.offset.y'))
        setProperty(tag..'.flipX', getProperty('dad.flipX'))
        setProperty(tag..'.color', getIconColor('dad'))
        setProperty(tag..'.animation.frameName', getProperty('dad.animation.frameName'))
        setProperty(tag..'.velocity.y', -200)
        setProperty(tag..'.acceleration.y', -150)
        setProperty(tag..'.alpha', 0.25)
        --setBlendMode(tag, 'add')
        doTweenAlpha('dadtrailOut/'..idd, tag, 0, 0.75)
        runHaxeCode([[
            game.getLuaObject("]].. tag ..[[").cameras = game.dad.cameras;
        ]])
    end
end

--[[
function onUpdate(elapsed)
    for i = 1, id do
        setProperty('_bfTrail'..i..'.animation.frameName', getProperty('boyfriend.animation.frameName'))
        setProperty('_bfTrail'..i..'.offset.x', getProperty('boyfriend.offset.x'))
        setProperty('_bfTrail'..i..'.offset.y', getProperty('boyfriend.offset.y'))
    end
    for i = 1, idd do
        setProperty('_dadTrail'..i..'.animation.frameName', getProperty('dad.animation.frameName'))
        setProperty('_dadTrail'..i..'.offset.x', getProperty('dad.offset.x'))
        setProperty('_dadTrail'..i..'.offset.y', getProperty('dad.offset.y'))
    end
end
]]

function onTweenCompleted(tag)
    if stringStartsWith(tag, 'bftrailOut') then
        tag = stringSplit(tag, '/')
        removeLuaSprite('_bfTrail'..tag[2])
    end
    if stringStartsWith(tag, 'dadtrailOut') then
        tag = stringSplit(tag, '/')
        removeLuaSprite('_dadTrail'..tag[2])
    end
end