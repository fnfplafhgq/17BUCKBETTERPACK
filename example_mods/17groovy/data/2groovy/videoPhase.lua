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
end

function onUpdatePost()
if pause then
callMethod('video2.pause')
    else
callMethod('video2.resume')
    end
end

function onCreate()
createInstance('video2', 'hxvlc.flixel.FlxVideoSprite')
end

function onStepHit()
if curStep == 1024 then
                callMethod('video2.load', {callMethodFromClass('backend.Paths', 'modFolders', {'videos/suicidal.mp4'})})
                callMethod('video2.play')
                runHaxeCode('getVar("video2").bitmap.onEndReached.add(()->getVar("video2").alpha = 0);')
                setProperty('video2.camera', instanceArg('camGame'), false, true)
                setGraphicSize('video2', 2.55, 2.55)
                setProperty('video2.x', -450)
                setProperty('video2.alpha', 0)
                doTweenAlpha('video2Alpha', 'video2', 1, 0.25, 'linear')
                setProperty('video2.y', -200)
                addInstance('video2')
end

if curStep == 1264 then
doTweenAlpha('video2Alpha', 'video2', 0, 1, 'linear')
    end
end