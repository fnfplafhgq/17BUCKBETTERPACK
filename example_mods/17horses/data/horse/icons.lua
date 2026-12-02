setProperty('iconP1.visible', false)
setProperty('iconP2.visible', false)

makeAnimatedLuaSprite('iconP1anim', 'icons/icon-growl')
addAnimationByPrefix('iconP1anim', 'normal', 'idle', 24, true)
addAnimationByPrefix('iconP1anim', 'losing', 'losing', 24, true)
setObjectCamera('iconP1anim', 'hud')
addLuaSprite('iconP1anim', true)
setProperty('iconP1anim.flipX', true)

makeAnimatedLuaSprite('iconP2anim', 'icons/icon-skullkid')
addAnimationByPrefix('iconP2anim', 'normal', 'idle', 24, true)
addAnimationByPrefix('iconP2anim', 'losing', 'losing', 24, true)
setObjectCamera('iconP2anim', 'hud')
addLuaSprite('iconP2anim', true)

iconY = downscroll and 2 or 550
function onUpdate()
for i = 1, 2 do
animKey = 'iconP'..i..'anim'
origKey = 'iconP'..i

callMethod(animKey..'.setPosition', {getProperty(origKey..'.x'), iconY})
scaleObject(animKey, getProperty(origKey..'.scale.x')-.3, getProperty(origKey..'.scale.y')-.3, false)
end

playAnim('iconP1anim', getHealth()<0.4 and 'losing' or 'normal', true)
playAnim('iconP2anim', getHealth()>1.6 and 'losing' or 'normal', true)
end