makeLuaSprite('blackBG', nil, -100, -3000)
makeGraphic('blackBG', 1, 1, '000000') 
setScrollFactor('blackBG', 0, 0)
scaleObject('blackBG', 1980*2.5, 720*3.5,false)
addLuaSprite('blackBG', true)
setProperty('blackBG.alpha',0)

makeLuaSprite('kevinColorizedBG','songs/kevinteenbucks/kevinColorizedBG', 388, -42)
scaleObject('kevinColorizedBG', 1.56, 1.77)
setScrollFactor('kevinColorizedBG', 0, 0)
addLuaSprite('kevinColorizedBG', true)
setProperty('kevinColorizedBG.alpha', 0.875)
setProperty('kevinColorizedBG.visible',false)

makeLuaSprite('mimiColorizedBG', 'songs/kevinteenbucks/mimiColorizedBG', -160, -41)
scaleObject('mimiColorizedBG', 1.57, 1.77)
setScrollFactor('mimiColorizedBG', 0, 0)
addLuaSprite('mimiColorizedBG', true)
setProperty('mimiColorizedBG.alpha', 0.875)
setProperty('mimiColorizedBG.visible',false)

makeLuaSprite('requiemColorizedBG','songs/kevinteenbucks/requiemColorizedBG', 934, -41)
scaleObject('requiemColorizedBG', 1.57, 1.77)
setScrollFactor('requiemColorizedBG', 0, 0)
addLuaSprite('requiemColorizedBG', true)
setProperty('requiemColorizedBG.alpha', 0.875)
setProperty('requiemColorizedBG.visible',false)

makeLuaSprite('cutsceneOverlayevent',nil, -950, -40)
makeGraphic('cutsceneOverlayevent', 1, 1) 
setBlendMode('cutsceneOverlayevent', 'add')
addLuaSprite('cutsceneOverlayevent', true)
scaleObject('cutsceneOverlayevent', 1920*2.5, 300*2.5)
setScrollFactor('cutsceneOverlayevent', 0, 0)
setProperty('cutsceneOverlayevent.visible', false)

makeAnimatedLuaSprite('kevinColorized', 'songs/kevinteenbucks/kevinColorized')
addAnimationByPrefix('kevinColorized', 'idle', 'idle', 4, true)
addLuaSprite('kevinColorized', true)
scaleObject('kevinColorized', 1.65, 1.65) 
setProperty('kevinColorized.visible',false)
setScrollFactor('kevinColorized', 0, 0)
screenCenter('kevinColorized') 
callMethod('kevinColorized.setPosition', {getProperty('kevinColorized.x') - 5, getProperty('kevinColorized.y') + 30})

makeAnimatedLuaSprite('requiemColorized', 'songs/kevinteenbucks/requiemColorized')
addAnimationByPrefix('requiemColorized', 'idle', 'idle', 4, true)
scaleObject('requiemColorized', 1.65, 1.65)
screenCenter('requiemColorized') 
callMethod('requiemColorized.setPosition', {getProperty('requiemColorized.x') + 496, getProperty('requiemColorized.y') + 30}) 
addLuaSprite('requiemColorized', true)
setProperty('requiemColorized.visible',false)
setScrollFactor('requiemColorized', 0, 0)

makeAnimatedLuaSprite('mimiColorized', 'songs/kevinteenbucks/mimiColorized')
addAnimationByPrefix('mimiColorized', 'idle', 'idle', 4, true)

addLuaSprite('mimiColorized', true)
screenCenter('mimiColorized') 
callMethod('mimiColorized.setPosition', {getProperty('mimiColorized.x') - 585, getProperty('mimiColorized.y') - 115}) 
scaleObject('mimiColorized', 1.65, 1.65) 
setProperty('mimiColorized.visible',false)
setScrollFactor('mimiColorized', 0, 0)

for i = 0, 3 do
m = getProperty('singAnimations['..i..']')
addAnimationByPrefix('mimiColorized',m,m, 12, false)
addAnimationByPrefix('requiemColorized',m,m, 12, false)
addAnimationByPrefix('kevinColorized',m,m, 12, false)
end

makeLuaSprite('cutsceneOverlayBottom',nil, -250, -250)
makeGraphic('cutsceneOverlayBottom',1, 1) 
setBlendMode('cutsceneOverlayBottom', 'add')
setProperty('cutsceneOverlayBottom.alpha', 0)
addLuaSprite('cutsceneOverlayBottom', true) 
scaleObject('cutsceneOverlayBottom', 1280*1.5, 720*1.5)
setScrollFactor('cutsceneOverlayBottom', 0, 0)

makeLuaSprite('cutsceneBarTop',nil, -180, -600)
makeGraphic('cutsceneBarTop', 1, 1, '000000') 
addLuaSprite('cutsceneBarTop', true)
setScrollFactor('cutsceneBarTop', 0, 0)
setProperty('cutsceneBarTop.visible',false)
scaleObject('cutsceneBarTop', 1280*1.5, 199*1.5)

makeLuaSprite('cutsceneBarBottom', nil, -180, 920)
makeGraphic('cutsceneBarBottom',1, 1, '000000') 
addLuaSprite('cutsceneBarBottom', true)
setScrollFactor('cutsceneBarBottom', 0, 0)
setProperty('cutsceneBarBottom.visible',false)
scaleObject('cutsceneBarBottom', 1280*1.5, 199*1.5)

makeLuaSprite('cutsceneOverlayTop', nil, -950, -650)
makeGraphic('cutsceneOverlayTop', 1,1) 
setBlendMode('cutsceneOverlayTop', 'add')
setProperty('cutsceneOverlayTop.alpha', 0)
addLuaSprite('cutsceneOverlayTop', true)
scaleObject('cutsceneOverlayTop', 1920*2.5, 1080*2.5)
setScrollFactor('cutsceneOverlayTop', 0, 0)

makeLuaSprite('blackBG1',nil, -1000, -1000)
makeGraphic('blackBG1', 1, 1, '000000') 
setProperty('blackBG1.alpha', 0)
setScrollFactor('blackBG1', 0, 0)
scaleObject('blackBG1', 1920*2.5, 1080*2.5)
addLuaSprite('blackBG1', true)

currentKevinAnim, currentRequiemAnim = '', ''
function onUpdatePost(elapsed)
setObjectOrder('blackBG1', getProperty('members.length'))

if luaSpriteExists('mimiColorized') then
dadAnim = getProperty('dad.animation.name')
if dadAnim then
newDadAnim = 'idle'
for _, dir in pairs({'LEFT', 'DOWN', 'UP', 'RIGHT'}) do
if string.find(dadAnim, 'sing'..dir) then
newDadAnim = 'sing'..dir
end
end

if currentKevinAnim ~= newDadAnim then
playAnim('kevinColorized', newDadAnim, newDadAnim == 'idle')
currentKevinAnim = newDadAnim
end
end

gfAnim = getProperty('gf.animation.name')
if gfAnim then
newGfAnim = 'idle'
for _, dir in pairs({'LEFT', 'DOWN', 'UP', 'RIGHT'}) do
if string.find(gfAnim, 'sing'..dir) then
newGfAnim = 'sing'..dir
end
end

if currentRequiemAnim ~= newGfAnim then
playAnim('requiemColorized', newGfAnim, newGfAnim == 'idle')
currentRequiemAnim = newGfAnim
end
end
end
end

function opponentNoteHit(_,d,n,s)
if s and not luaSpriteExists('mimiColorized') then return end
anim = getProperty('singAnimations')[d + 1]
if n ~= 'GF Sing' and n~= 'mimi' then
playAnim('kevinColorized', anim, true)
setProperty('kevinColorized.animation.finished', false)
runTimer('kevinIdle', 0.5)

elseif n == 'mimi' then
playAnim('mimiColorized', anim, true)
setProperty('mimiColorized.animation.finished', false)
runTimer('mimiIdle', 0.5)

elseif n == 'GF Sing' then
playAnim('requiemColorized', anim, true)
setProperty('requiemColorized.animation.finished', false)
runTimer('requiemIdle', 0.5)
end
end

function onTimerCompleted(t)
if t == 'mimiIdle' then
playAnim('mimiColorized', 'idle', true)
elseif t == 'kevinIdle' then
playAnim('kevinColorized', 'idle', true)
elseif t == 'requiemIdle' then
playAnim('requiemColorized', 'idle', true)
end
end