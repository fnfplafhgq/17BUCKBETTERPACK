
function onCreate()
    makeLuaSprite('void')
    makeGraphic('void', screenWidth, screenHeight, '000000')
    setObjectCamera('void', 'other')
    addLuaSprite('void')
    setProperty("void.alpha", 0.0001)

    makeAnimatedLuaSprite("gotosleep", 'stages/n-4-p/gotosleep', 300, 50)
    setObjectCamera("gotosleep", 'other')
    scaleObject("gotosleep", 2, 2)
    addAnimationByPrefix("gotosleep", "idle", "idle", 20, false)
    addLuaSprite("gotosleep", true)
    setProperty("gotosleep.alpha", 0.0001)

    makeAnimatedLuaSprite("po2", 'stages/n-4-p/po2', 0, 0)
    setObjectCamera("po2", 'hud')
    scaleObject("po2", 2.8, 2.8)
    screenCenter("po2")
    addAnimationByPrefix("po2", "idle", "idle", 18, false)
    addLuaSprite("po2")
    setProperty("po2.alpha", 0.0001)
end

function onStepHit()
    if curStep == 140 then
        setProperty('void.alpha', 1)
        doTweenAlpha('gotosleepAlpha', 'gotosleep', 1, 0.25, 'linear')
        playAnim("gotosleep", "idle", true)
    end
    if curStep == 160 then
        setProperty('void.alpha', 0.0001)
        removeLuaSprite('gotosleep', true)
    end
    if curStep == 1318 then
        setProperty('void.alpha', 1)
        setObjectCamera("void", 'hud')
        setProperty('po2.alpha', 1)
        playAnim("po2", "idle", true)
        setProperty('gf.alpha', 0)

        makeAnimatedLuaSprite('pohsanmuerto', 'characters/pohsanboo', getCharacterX('gf')-425, getCharacterY('gf')+85)
        scaleObject('pohsanmuerto', getProperty('gf.scale.x'), getProperty('gf.scale.y'))
        addAnimationByPrefix('pohsanmuerto', 'idle', 'dead', 12, true)
        addLuaSprite('pohsanmuerto')
        --if shadersEnabled then
            runHaxeCode([[
                game.getLuaObject('pohsanmuerto').cameras = [getVar('camChar')];
            ]])
        --end
    end
    if curStep == 1338 then
        removeLuaSprite("po2", true)
        doTweenAlpha('no mas void', 'void', 0, 1)
    end
end

function onDestroy()
    --removeLuaSprite("muerte_video", true)
end
