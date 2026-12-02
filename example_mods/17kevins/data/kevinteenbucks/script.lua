setProperty('isCameraOnForcedPos', true)
callMethod('camFollow.setPosition', {-10, -1600})
setProperty('defaultCamZoom', 0.8)
setProperty('camGame.zoom', 0.8)

if shadersEnabled then
hue_val, bgs = 0, {'mimiColorizedBG', 'requiemColorizedBG', 'kevinColorizedBG'}

for i = 1, 3 do
setSpriteShader(bgs[i], 'hueShift')
setShaderFloat(bgs[i], 'hue', 0)
end
end

function onBeatHit()
if curBeat % 2 == 0 and shadersEnabled and luaSpriteExists('mimiColorizedBG') then                    
hue_val = hue_val + 50
for i = 1, 3 do
setShaderFloat(bgs[i], 'hue', math.rad(hue_val))
end
end
end

function onUpdatePost()
if not freezeCam then
callMethod('camFollow.setPosition', {-10, -1600})
end
end

function onSongStart()
freezeCam = true
doTweenZoom('camZoomOut', 'camGame', 0.6, 2, 'quartOut')
end

function onTweenCompleted(t)
if t== 'camZoomOut' then
setProperty('isCameraOnForcedPos', true)
doTweenY('camDownTween', 'camFollow', -300, 4.5, 'quadInOut')
doTweenZoom('camDownTweenZoom', 'camGame', 0.4, 4.5, 'quadInOut')
setProperty('defaultCamZoom', 0.4)
end
end