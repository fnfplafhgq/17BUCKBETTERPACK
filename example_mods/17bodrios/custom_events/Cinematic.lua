
function onCreate()
    makeLuaSprite('bar1'); makeLuaSprite('bar2')
    makeGraphic('bar1', screenWidth, 1, '000000')
    makeGraphic('bar2', screenWidth, 1, '000000')
    setProperty('bar2.y', screenHeight); setProperty('bar2.flipY', true)
    setProperty('bar1.scale.y', 0); setProperty('bar2.scale.y', 0)
    setObjectCamera('bar1', 'camHUD'); setObjectCamera('bar2', 'camHUD')
    addLuaSprite('bar1'); addLuaSprite('bar2')
end

function onEvent(n, v1, v2)
    if n == 'Cinematic' then
        v1 = (v1 == "" and 0 or tonumber(v1))
        v2 = (v2 == "" and 0.75 or tonumber(v2))
        doTweenY('bar1Scale', 'bar1.scale', v1, v2, 'quadOut')
        doTweenY('bar2Scale', 'bar2.scale', v1, v2, 'quadOut')
    end
end