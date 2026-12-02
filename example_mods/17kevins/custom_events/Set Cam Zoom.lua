function onEvent(n,v1,v2)
if n=='Set Cam Zoom' then
if v2 == '' then
setProperty('camGame.zoom',v1)
setProperty('defaultCamZoom',v1)
else
startTween(v1,'game',{defaultCamZoom = v1}, v2, {ease = 'sineInOut'})
end
end
end