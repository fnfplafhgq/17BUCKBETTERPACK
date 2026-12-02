luaDebugMode=true
function setObjectCamera(sprite, cam)
    if cam == 'hud' then
        cam = 'camHUD'
    elseif cam == 'other' then
        cam = 'camOther'
    elseif cam == 'game' then
        cam = 'camGame'
    end
    setProperty(sprite .. '.camera', instanceArg(cam), false, true)
end

pause = false
function onPause()
pause = true
if not callMethod('variables.exists', {'video2'}) then return end
    callMethod('video2.pause')
    if callMethodFromClass('flixel.FlxG', 'signals.focusLost.has', {instanceArg('video2.pause')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusLost.remove', {instanceArg('video2.pause')})
end
    if callMethodFromClass('flixel.FlxG', 'signals.focusGained.has', {instanceArg('video2.resume')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusGained.remove', {instanceArg('video2.resume')})
    end
    
    if not callMethod('variables.exists', {'video3'}) then return end
    callMethod('video3.pause')
    if callMethodFromClass('flixel.FlxG', 'signals.focusLost.has', {instanceArg('video3.pause')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusLost.remove', {instanceArg('video3.pause')})
end
    if callMethodFromClass('flixel.FlxG', 'signals.focusGained.has', {instanceArg('video3.resume')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusGained.remove', {instanceArg('video3.resume')})
    end
end

function onResume()
pause = false
if not callMethod('variables.exists', {'video2'}) then return end
    callMethod('video2.resume')
if not callMethodFromClass('flixel.FlxG', 'signals.focusLost.has', {instanceArg('video2.pause')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusLost.add', {instanceArg('video2.pause')})
end
 if not callMethodFromClass('flixel.FlxG', 'signals.focusGained.has', {instanceArg('video2.resume')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusGained.add', {instanceArg('video2.resume')})
    end
    
    if not callMethod('variables.exists', {'video3'}) then return end
    callMethod('video3.resume')
if not callMethodFromClass('flixel.FlxG', 'signals.focusLost.has', {instanceArg('video3.pause')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusLost.add', {instanceArg('video3.pause')})
end
 if not callMethodFromClass('flixel.FlxG', 'signals.focusGained.has', {instanceArg('video3.resume')}) then
        callMethodFromClass('flixel.FlxG', 'signals.focusGained.add', {instanceArg('video3.resume')})
    end
end

function onUpdatePost()
if pause then
callMethod('video2.pause')
callMethod('video3.pause')
    else
callMethod('video2.resume')
callMethod('video3.resume')
    end
end

function onCreate()
createInstance('video2', 'hxvlc.flixel.FlxVideoSprite')
createInstance('video3', 'hxvlc.flixel.FlxVideoSprite')
end

function onStepHit()
if curStep == 300 then
                callMethod('video2.load', {callMethodFromClass('backend.Paths', 'modFolders', {'videos/Orbeatz_BG.mp4'})})
                callMethod('video2.play')
                runHaxeCode('getVar("video2").bitmap.onEndReached.add(()->getVar("video2").alpha = 0);')
                setProperty('video2.camera', instanceArg('camGame'), false, true)
                setGraphicSize('video2', 7,7)
                setProperty('video2.x', 300)
                setProperty('video2.alpha', 0)
                setProperty('video2.y',100)
                addInstance('video2')
end

if curStep == 320 then
setProperty('video2.alpha', 1)
end

if curStep == 1468 then
                callMethod('video3.load', {callMethodFromClass('backend.Paths', 'modFolders', {'videos/batidao.mp4'})})
                callMethod('video3.play')
                runHaxeCode('getVar("video3").bitmap.onEndReached.add(()->getVar("video3").alpha = 0);')
                setProperty('video3.camera', instanceArg('camGame'), false, true)
                setGraphicSize('video3', 3, 3)
                setProperty('video3.x', 0)
                setProperty('video3.alpha', 1)
                setProperty('video3.y', 100)
                addInstance('video3')
end

if curStep == 1600 then
setProperty('video3.alpha', 0)
    end
end

function onBeatHit()
if curBeat > 80 and curBeat < 144 or curBeat > 368 and curBeat < 400 then
triggerEvent('Add Camera Zoom', '0.075', '0.075')
setProperty('dad.y', 150)
setProperty('boyfriend.y', 100)
doTweenY('dadbop', 'dad', 87 , 0.3, 'quartOut')
doTweenY('bfbop', 'boyfriend', 45, 0.3, 'quartOut')
end

if curBeat == 144 then
setProperty('dad.y', 87)
setProperty('boyfriend.y', 45)
    end
end