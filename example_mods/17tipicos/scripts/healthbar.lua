function onCreatePost()
if difficultyName == 'Pico' then
    makeLuaSprite("actualBar","Bar/BarPaco")
    setObjectCamera("actualBar","camHUD")
    scaleObject("actualBar",0.25, 0.3)
    defaultActualBarScaleX = getProperty('actualBar.scale.x')
    setProperty('actualBar.color',getColorFromHex('FFFFFF'))
    screenCenter("actualBar",'XY')
    setProperty('actualBar.x',getProperty('bar.x') + 506)
    setProperty('actualBar.y',getProperty('bar.y') + 143)
    defaultActualBarX = getProperty('actualBar.x')
    addLuaSprite('actualBar')
else
    makeLuaSprite("actualBar","Bar/Bar")
    setObjectCamera("actualBar","camHUD")
    scaleObject("actualBar",0.25, 0.3)
    defaultActualBarScaleX = getProperty('actualBar.scale.x')
    setProperty('actualBar.color',getColorFromHex('FFFFFF'))
    screenCenter("actualBar",'XY')
    setProperty('actualBar.x',getProperty('bar.x') + 506)
    setProperty('actualBar.y',getProperty('bar.y') + 143)
    defaultActualBarX = getProperty('actualBar.x')
    addLuaSprite('actualBar')
end
    makeLuaSprite("evilBar","Bar/Bar61")
    setObjectCamera("evilBar","camHUD")
    scaleObject("evilBar",0.25, 0.3)
    defaultEvilBarScaleX = getProperty('evilBar.scale.x')
    screenCenter("evilBar",'XY')
    setProperty('evilBar.x',getProperty('bar.x') - 906)
    setProperty('evilBar.y',getProperty('bar.y') + 146)
    defaultEvilBarX = getProperty('evilBar.x')
    addLuaSprite('evilBar')

    setObjectOrder('actualBar',getObjectOrder('bar')-1)
    setObjectOrder('evilBar',getObjectOrder('bar')-1)
end

function onUpdate()
    setProperty('actualBar.scale.x',getProperty('healthBar.percent')/100 * defaultActualBarScaleX)
    setProperty('actualBar.x', getProperty('bar.x') + 304 + (getProperty('healthBar.percent')/100 * defaultActualBarX / 6))

    setProperty('evilBar.scale.x',(1 -getProperty('healthBar.percent')/100) * defaultEvilBarScaleX)
    setProperty('evilBar.x',getProperty('bar.x') + 50 - (getProperty('healthBar.percent')/100 * (defaultEvilBarX / 6)))
    --setProperty('health',1)
end

function onUpdatePost()
    setProperty('actualBar.alpha',getProperty('bar.alpha'))
    setProperty('evilBar.alpha',getProperty('bar.alpha'))
    setProperty('actualBar.visible',getProperty('bar.visible'))
    setProperty('evilBar.visible',getProperty('bar.visible'))
    
    setProperty('actualBar.y',getProperty('bar.y') + 143)
    
    setProperty('evilBar.y',getProperty('bar.y') + 146)
end