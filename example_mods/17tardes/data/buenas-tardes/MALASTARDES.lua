local smokePos = {x = 0, y = 0}
local smokeAppear = false

local smokeIntroAppear = true

local humoListaMeme = {}
local garbage = {}

local humoIntroListaMeme = {}
local garbageIntro = {}

function onCreate()
setProperty('skipCountdown', true)

    makeLuaSprite('auto', 'fonditos/manzanin/auto', 50, -170)
    screenCenter('auto')
    scaleObject('auto', 4.2, 4.2)
    setScrollFactor('auto', 1.2, 1.2)
    setProperty('auto.alpha', 0.00001)
    addLuaSprite('auto', true)

    makeLuaSprite('humo', 'fonditos/manzanin/humo')
    addLuaSprite('humo', true)
    setScrollFactor('humo')
    setProperty('humo.alpha', 0.00001)

    makeLuaSprite('blackShit')
    makeGraphic('blackShit', 1289*2, 720*2, '000000')
    setScrollFactor('blackShit')
    screenCenter('blackShit')
    setProperty('blackShit.alpha', 0.25)
    addLuaSprite('blackShit', true)

    makeLuaSprite('spotlight', 'fonditos/manzanin/shitlight')
    setScrollFactor('spotlight', 1.1, 1.05)
    screenCenter('spotlight')
    setProperty('spotlight.x', getProperty('spotlight.x') + 50)
    setProperty('spotlight.y', -260)
    setProperty('spotlight.alpha', 0.75)
    addLuaSprite('spotlight', true)

    if shadersEnabled then
        runHaxeCode([[
            var shader = new FlxRuntimeShader("
                #pragma header

                void main() {
                    gl_FragColor = flixel_texture2D(bitmap, openfl_TextureCoordv);
                    gl_FragColor.rbg *= gl_FragColor.b;
                }
            ");

            FlxG.camera.setFilters([new ShaderFilter(shader)]);
        ]])
    end
    
    preloadImage('clap')
end

function onStepHit()
if curStep == 1 then
doTweenAlpha('camHUDAlpha', 'camHUD', 0.5, 1.5, 'expoOut')
end

if curStep == 140 then
setProperty('camHUD.alpha', 1)
end

if curStep == 640 then
doTweenAlpha('camHUDAlpha', 'camHUD', 0.5, 1.5, 'expoOut')
smokeAppear = true
end

if curStep == 672 then
doTweenAlpha('camHUDAlpha', 'camHUD', 1, 1.5, 'expoOut')
end

if curStel == 750 then
smokeAppear = false
end
 
if curStep == 1200 then
doTweenAlpha('spotAlpha', 'spotlight', 0.75, 3, 'expoOut')
doTweenAlpha('blackSAlpha', 'blackShit', 0.25, 3, 'expoOut')
smokeIntroAppear = true
doTweenAlpha('camHUDAlpha', 'camHUD', 0.5, 1.5, 'expoOut')
end
    
if curStep == 1328 then
setObjectCamera('blackShit', 'other')
setProperty('blackShit.alpha', 1)
    end
end

function onUpdatePost()
setObjectOrder('blackShit', getProperty('members.length'))
setObjectOrder('spotlight', getProperty('members.length'))

for i = 1, #humoIntroListaMeme do
setObjectOrder(humoIntroListaMeme[i][1], getProperty('members.length'))
end
end

function onCreatePost()
    setProperty('gf.alpha', 0.00001)
    setProperty('boyfriend.x', getProperty('boyfriend.x') + 50)
end

addHaxeLibrary('FunkinLua', 'psychlua')
local curKilled = 0
local curClap = 0
function onEvent(n,v1,v2)
    if n == 'clap' then
        if #humoIntroListaMeme >= 1 then
            for i = 1,#humoIntroListaMeme do
                removeLuaSprite(humoIntroListaMeme[i][1], true)
            end

            humoIntroListaMeme = {}
        end

        smokeIntroAppear = false

        if curClap % 3 == 0 then
            setProperty('spotlight.alpha', 0)
            setProperty('blackShit.alpha', 1)
        elseif curClap == 1 then
            setProperty('blackShit.alpha', 0)
            runTimer('ohio', 1/22)

            makeLuaSprite('clap1', 'fonditos/manzanin/clap', 0, screenHeight)
            setProperty('clap1.x', screenWidth - getProperty('clap1.width') - 100)
            setProperty('clap1.acceleration.y', getRandomFloat(3200, 3400))
            setProperty('clap1.velocity.y', -getRandomFloat(2100, 2350))
            setProperty('clap1.acceleration.x', getRandomFloat(-100, 100))
            setProperty('clap1.angularAcceleration', getRandomFloat(-50, 50))
            addLuaSprite('clap1', true)
            setObjectCamera('clap1', 'hud')
            setScrollFactor('clap1')
        elseif curClap == 2 then
            setProperty('blackShit.alpha', 0)
            runHaxeCode([[
                FlxG.camera.setFilters([]);
            ]])

            makeLuaSprite('clap2', 'fonditos/manzanin/clap', 100, screenHeight)
            setProperty('clap2.acceleration.y', getRandomFloat(3200, 3400))
            setProperty('clap2.velocity.y', -getRandomFloat(2100, 2350))
            setProperty('clap2.acceleration.x', getRandomFloat(-100, 100))
            setProperty('clap2.angularAcceleration', getRandomFloat(-50, 50))
            addLuaSprite('clap2', true)
            setObjectCamera('clap2', 'hud')
            setScrollFactor('clap2')
        end

        curClap = curClap + 1
    end

    if n == 'autosnas' then
        setProperty('auto.alpha', 1)
        setProperty('auto.x', 1580)
        doTweenX('autoX', 'auto', -700, 2, 'sineOut')

        setProperty('defaultCamZoom', 0.35)
    end

    if n == 'killcosmosNOpensarSI' then
        killFunc = ""
        if curKilled == 0 then 
            setVar('donSinging', false)
            setVar('visqueti', false)
            killFunc = [[
                getVar('donalgo').playAnim('muerte', true);
                getVar('donalgo').specialAnim = true;
                getVar('donalgo').skipDance = true;
                setVar('donCanFlick', true);
            ]]
        else
            killFunc = [[
                game.gf.alpha = 0;
                game.gf.visible = false;
                getVar('pensar')();
            ]]
            runTimer('backManzanin', 1)
        end
        runHaxeCode([[
            dad.playAnim('disparar', true);
            dad.specialAnim = true;
        ]]..killFunc)

        curKilled = curKilled + 1
    end
end

function onTweenCompleted(tag)
    if tag == 'autoX' then
        runTimer('wait', 0.75)
    end

    if tag == 'autoX2' then
        smokeAppear = false
    end
end

function onTimerCompleted(tag)
    if tag == 'ohio' then
        setProperty('blackShit.alpha', 1)
    end

    if tag == 'wait' then
        doTweenX('autoX2', 'auto', -4000, 2.15, 'sineIn')
        runTimer('wait2', 1.1)

        runHaxeCode([[
            getVar('donalgo').alpha = 1;
            setVar('donSinging', true);
            setVar('visqueti', true);
            game.gf.alpha = 1;

            FlxTween.tween(dad, {x: dad.x - 650, y: dad.y + 100}, 2, {ease: FlxEase.quadInOut});
        ]])

        smokeAppear = true
    end

    if tag == 'wait2' then
        setProperty('defaultCamZoom', 0.6)
    end

    if tag == 'backManzanin' then
        runHaxeCode([[
            FlxTween.tween(dad, {x: dad.x + 650, y: dad.y - 100}, 2, {ease: FlxEase.quadInOut});
        ]])
    end
end

local iTime = 0
local time = 0
local currentID = 0

function onUpdate(elapsed)
    time = time + elapsed
    iTime = iTime + elapsed
    if time >= (1/24) then
        setProperty('auto.y', -75 + (math.sin( iTime * getRandomFloat(0, 100) )*4))
        time = 0
    end

    if smokeAppear then
        carSmoke()
    end

    if smokeIntroAppear then
        introSmoke()
    end
end

function introSmoke()
    if getRandomFloat(0, 50) >= 44.5 then
        tagShit = 'nubehumo'..(currentID)
        shitToRight = getRandomBool()
        makeLuaSprite(tagShit, 'fonditos/manzanin/nubehumo', shitToRight and -1400 or 1700, getRandomFloat(500, 670))
        setProperty(tagShit..'.flipX', not shitToRight)
        scaleObject(tagShit, getRandomFloat(1.7, 2.3), getRandomFloat(1.7, 2.3))
        addLuaSprite(tagShit, true)
        setProperty(tagShit..'.velocity.x', getRandomFloat(75, 250) * (shitToRight and 1 or -1))
        setProperty(tagShit..'.velocity.y', getRandomFloat(-25, 25))
        setProperty(tagShit..'.alpha', getRandomFloat(0.45, 0.7))
        table.insert(humoIntroListaMeme, {tagShit, iTime, getProperty(tagShit..'.alpha')})
        currentID = currentID + 1
    end

    local hola = 3.9
    for v,i in pairs(humoIntroListaMeme) do
        if (iTime - i[2]) >= hola then
            setProperty(i[1]..'.alpha', math.max((1 - ((iTime - i[2] - hola) * 1.2)), 0) * i[3])
        end

        if getProperty(i[1]..'.alpha') == 0 then
            table.insert(garbageIntro, v)
        end
    end

    if #garbageIntro >= 1 then
        for i = 1,#garbageIntro do
            removeSprite(humoIntroListaMeme[garbageIntro[i]][1], true)
            table.remove(humoIntroListaMeme, garbageIntro[i])
        end
    end

    garbageIntro = {}
end

function carSmoke()
    local tagShit = 'humo'..currentID
    local ordemAuto = getObjectOrder('auto')

    makeLuaSprite(tagShit, 'fonditos/manzanin/humo', getProperty('auto.x') + 2100, getProperty('auto.y') + 100 + getRandomFloat(-50, 200))
    local the_ruidito = getRandomFloat(1.7, 2.3)
    scaleObject(tagShit, the_ruidito, the_ruidito)
    addLuaSprite(tagShit, false)
    setObjectOrder(tagShit, ordemAuto)

    setProperty(tagShit..'.velocity.x', getRandomFloat(900, 1250))
    setProperty(tagShit..'.velocity.y', getRandomFloat(-100, 100))
    setProperty(tagShit..'.acceleration.y', -getRandomFloat(200, 400))
    setProperty(tagShit..'.angularAcceleration', getRandomFloat(-150, 150))
    setProperty(tagShit..'.color', getColorFromHex('121212'))
    table.insert(humoListaMeme, {tagShit, iTime})
    currentID = currentID + 1

    for i = #humoListaMeme, 1, -1 do
        local humo = humoListaMeme[i]
        local idade = iTime - humo[2]
        if idade >= 0.5 then
            local a = math.max(0.5 + (1 - (idade * 1.2)), 0)
            if a <= 0 then
                removeLuaSprite(humo[1], true)
                table.remove(humoListaMeme, i)
            else
                setProperty(humo[1]..'.alpha', a)
            end
        end
    end
end