--Create with TieGuo's Lua Stage Editor
function onCreate()
makeLuaSprite('pc', 'pc', -110, -390)
addLuaSprite('pc', false)
scaleObject('pc', 0.5, 0.6)
setScrollFactor('pc', 1, 1)

makeAnimatedLuaSprite('anim', 'anim', 170, 10)
addLuaSprite('anim', false)
addAnimationByPrefix('anim', 'anim', 'anim', 24, true)
scaleObject('anim', 0.5, 0.6)
setScrollFactor('anim', 1, 1)
end