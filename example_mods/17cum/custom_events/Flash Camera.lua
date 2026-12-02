function onEvent(n,v1,v2)
	if n == 'Flash Camera' then
		setProperty('flash.alpha',1)
		doTweenAlpha('flTw','flash',0,1,'linear')
	end
end