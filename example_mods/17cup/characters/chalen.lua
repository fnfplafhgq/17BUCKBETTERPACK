function onCreatePost()
setScrollFactor('gf', 0.8, 0.8)
setProperty('gf.visible', true)
end

function onCreate()
makeLuaSprite('wod', 'stages/wod', 640, 450)
addLuaSprite('wod', false)
scaleObject('wod', 0.8, 0.8)
setScrollFactor('wod', 0.75, 0.75)

scaleObject('gf', 0.8, 0.8)
setProperty('gf.x', getProperty('wod.x') - 45)
setProperty('gf.y', getProperty('wod.y') - 330)
end