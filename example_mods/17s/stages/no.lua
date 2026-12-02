function onCreate()
setProperty('camGame.bgColor', getColorFromHex('ffffff'))
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onEndSong()
unlockAchievement('dad') 

if getAchievementScore('final') == 1 then
setAchievementScore('final', 2)
    end
end