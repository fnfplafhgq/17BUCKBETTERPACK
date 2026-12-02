local playing = false

function onCreate()
    precacheSound('lorend_escena')
end
function onStepHit()
    if curStep == 1680 then
        startVideo('lorend_escena', false, true, false, true)
        --makeVideoSprite('lorendEnd', 'lorend_escena', -325, -193, 'camOther', false)
        --scaleObject('lorendEnd_video', 0.675, 0.675)
        playing = true
    end
    if curStep == 1726 then playSound('lorend_escena') end
end
function onEndSong()
    endSong()
    unlockAchievement('bodrio')
    if playing then setProperty('camGame.alpha', 0); setProperty('camHUD.alpha', 0); return Function_Stop end
end
function onUpdate(elapsed)
    if playing then
        if keyboardJustPressed('R') then
            restartSong(true)
        end
    end
end

function onDestroy()
    --removeLuaSprite("lorendEnd_video", true)
end