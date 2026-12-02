local addedEvents = {}
local function fxEvent(n, n1, n2)
    if not addedEvents[n] then
        addedEvents[n] = true
        addLuaScript('events/'..n)
    end
    triggerEvent(n, n1, n2)
    --debugPrint('triggered event: '..n)
end

function onCreate()
    precacheImage('lorenboombox')
    precacheImage('thunder')
    addCharacterToList('lorendd2', 'dad')
end
--addHaxeLibrary('BitmapData', 'openfl.display')

function onStepHit()
    if curStep == 904 then
        playAnim('dad', 'risita', true)
        setProperty('dad.specialAnim', true)
    end
    if curStep == 912 then
        --setProperty('whitebg.color', getColorFromHex('565656'))
        triggerEvent('Set GF Speed', 'flash', '1')
        setProperty('bar.alpha', 0)
        setProperty('iconP1.alpha', 0)
        setProperty('iconP2.alpha', 0)
        triggerEvent('Change Character', 'dad', 'lorendd2')

        makeAnimatedLuaSprite('thunder', 'thunder', ((getCharacterX('dad') + getCharacterX('boyfriend'))/2) + 400, ((getCharacterY('dad') + getCharacterY('boyfriend'))/2) - 225)
        addAnimationByPrefix('thunder', 'idle', 'thunder', 24, true)
        playAnim('thunder', 'idle', true)
        addLuaSprite('thunder', true)
        scaleObject('thunder',1.5,1.5)
        setScrollFactor('thunder', 0, 0)

        makeAnimatedLuaSprite('boombox', 'lorenboombox', getCharacterX('dad')-25, getCharacterY('dad')+375)
        addAnimationByPrefix('boombox', 'beat', 'boombox beat', 24)
        playAnim('boombox', 'beat', true)
        addLuaSprite('boombox', true)
        setProperty('boombox.alpha', 1)

        fxEvent('fc_setvalue', 'Lock', 'true')
        fxEvent('fc_snapfocus', 450, 75)
        
        triggerEvent('Change Character', 'bf', 'kboyfG')
        setProperty('boyfriend.x', getProperty('boyfriend.x') + 350)
        setProperty('boyfriend.y', getProperty('boyfriend.y') - 125)
        --playAnim('boyfriend', 'idle', true)

        setObjectOrder('dadGroup', getObjectOrder('thunder')+1)
        setObjectOrder('boombox', getObjectOrder('dadGroup')+1)
        setObjectOrder('boyfriendGroup', getObjectOrder('thunder')-1)
    end
    if curStep == 1424 then
        removeLuaSprite('thunder', true)
        removeLuaSprite('boombox', true)
        --setProperty('whitebg.color', getColorFromHex('ffffff'))
        triggerEvent('Change Character', 'bf', 'kboyf')
        triggerEvent('Change Character', 'dad', 'lorendd')
        --playAnim('boyfriend', 'idle', true)
        fxEvent('fc_setvalue', 'Lock', 'false')
        fxEvent('fc_snapfocus', 'dad')
        setObjectOrder('dadGroup', 0)

        triggerEvent('Set GF Speed', 'flash', '1')
        setProperty('bar.alpha', 1)
        setProperty('iconP1.alpha', 1)
        setProperty('iconP2.alpha', 1)
    end
end

function onBeatHit()
    if luaSpriteExists('boombox') then
        playAnim('boombox', 'beat', true)
    end
end