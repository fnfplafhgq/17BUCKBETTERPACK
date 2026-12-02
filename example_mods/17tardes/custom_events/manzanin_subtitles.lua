function onCreate()
    makeLuaText('manzasub', '', screenWidth * 0.9)
    setTextFont('manzasub', 'Thesignature.ttf')
    setObjectCamera('manzasub', 'other')
    setTextBorder('manzasub', 1.65, '000000')
    screenCenter('manzasub', 'X')
    setTextSize('manzasub', 124)
    addLuaText('manzasub', true)
end

function onEvent(n,v1,v2)
    if n == 'manzanin_subtitles' then
        setTextString('manzasub', v1)
        setProperty('manzasub.y', (downscroll and 100 or (screenHeight - 100 - getProperty('manzasub.height'))))
    end
end