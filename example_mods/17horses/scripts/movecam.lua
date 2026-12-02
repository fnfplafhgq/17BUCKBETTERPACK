camMovement, velocity, campointx, campointy, camlockx, camlocky, camon, camfuck = 15, 2, 0, 0, 0, 0, true, true

function onMoveCamera(focus)
if not camfuck or not camon then return end
campointx = getProperty('camFollow.x')
campointy = getProperty('camFollow.y')
bfturn = (focus == 'boyfriend')
camlock = false
setProperty('cameraSpeed', 1)
end

function moveCameraOnNote(direction)
camlockx = campointx + (direction == 0 and -camMovement or (direction == 3 and camMovement or 0))
camlocky = campointy + (direction == 1 and camMovement or (direction == 2 and -camMovement or 0))

runTimer('camreset', 1)
setProperty('cameraSpeed', velocity)
camlock = true
end

function goodNoteHit(_,d)
if camfuck and camon then moveCameraOnNote(d) end
end

function opponentNoteHit(_,d)
if camfuck and camon then moveCameraOnNote(d) end
end

function onTimerCompleted(t)
if not camfuck or not camon then return end
if t == 'camreset' then
camlock = false
setProperty('cameraSpeed', 1)
callMethod('camFollow.setPosition', {campointx, campointy})
end
end

function onUpdate()
if camlock and camfuck and camon then
callMethod('camFollow.setPosition', {camlockx, camlocky})
end
end

function onStepHit()
if songName == 'kevinteenbucksv2' then
if curStep == 320 or curStep == 1175 or curStep == 1792 or curStep == 2047 then
camon, camfuck, camlock = false, false, false
elseif curStep == 448 or curStep == 1280 or curStep == 1920 then
camon, camfuck, camlock = true, true, true
end
end
end