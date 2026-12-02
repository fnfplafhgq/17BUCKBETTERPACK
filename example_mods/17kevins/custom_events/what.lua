function onEvent(n)
if n=='playVideo' then
startVideo('midsong_2',false,true)
setScrollFactor('videoCutscene', 0, 0)
setObjectOrder('videoCutscene')
setObjectCamera('videoCutscene','hud')
end
end