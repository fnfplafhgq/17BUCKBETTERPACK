function onCreate()--by AdrianSuperPlay :p
makeLuaSprite("nbg", "", 340,0)
makeGraphic('nbg', 600, 25, '000000')
setObjectCamera('nbg', 'camHud')
setProperty('nbg.alpha', 0.6)
addLuaSprite('nbg', true)

makeLuaText('miss','misses: 0',0,600,0)
setTextFont('miss','AbhayaLibre-Medium.ttf')
setTextSize('miss', 18)
addLuaText('miss', true)
end

function onRecalculateRating()
setTextString('miss','misses: '..misses)
end

function onUpdatePost()
setHealthBarColors('FF0000', '00ff00')
setProperty('nbg.y', getProperty('scoreTxt.y'))
setProperty('miss.y', getProperty('scoreTxt.y'))
end

function round(x, n) --https://stackoverflow.com/questions/18313171/lua-rounding-numbers-and-then-truncate
n = math.pow(10, n or 0)
x = x * n
if x >= 0 then x = math.floor(x + 0.5) else x = math.ceil(x - 0.5) end
return x / n
end

function onCreatePost()
setObjectOrder('nbg',getObjectOrder('Hud')+101)
setObjectOrder('miss',getObjectOrder('Hud')+102)

setProperty('timeBar.visible', false)
setProperty('timeTxt.visible', false)
end

function onStartCountdown()
setProperty('scoreTxt.visible', false)
end