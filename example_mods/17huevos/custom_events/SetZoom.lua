local defZoom = getProperty('defaultCamZoom')

function onEvent(n,v1,v2)
    if n == 'SetZoom' then
        local z = (v1 == '' and defZoom) or tonumber(v1) or defZoom
        local dur = 3
        local ez = 'smootherStepOut'
        
        if v2 and v2 ~= '' then
            local p = stringSplit(v2, ',')
            dur = tonumber(p[1]) or 7
            ez = p[2] or 'smootherStepOut'
        end
        
        cancelTween('zoomCam')
        if dur < 0.01 then
            setProperty('defaultCamZoom', z)
            setProperty('camGame.zoom', z)
        else
            setProperty('defaultCamZoom', z)
            doTweenZoom('zoomCam', 'camGame', z, stepCrochet * 0.001 * dur, ez)
        end
    end
end