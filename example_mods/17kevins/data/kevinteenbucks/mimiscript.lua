createInstance('main', 'objects.Character', {-1210, -560, 'mimi', false})
addInstance('main')
setObjectOrder('main',getObjectOrder('dadGroup')+1)
function onBeatHit()
if curBeat % getProperty('main.danceEveryNumBeats') == 0 and not stringStartsWith(getProperty('main.animation.name'), 'sing') and not getProperty('main.stunned') then
callMethod('main.dance')
end
end

function opponentNoteHit(_, a, n)
if n== 'mimi' then
playAnim('main', getProperty('singAnimations')[a+1], true)
setProperty('main.holdTimer', 0)
end
end