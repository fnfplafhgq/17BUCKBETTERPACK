setProperty('camGame.bgColor',-1)

function b()
setPropertyFromClass('flixel.FlxG', 'camera.bgColor', getColorFromHex('000000'))
end
function onGameOver()
b()
end
function onDestroy()
b()
end

function onGameOverStart()
cameraFlash('other','ff0000',1)
end