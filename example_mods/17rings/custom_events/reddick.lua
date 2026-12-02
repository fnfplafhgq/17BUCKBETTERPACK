function onCreate()
makeLuaSprite('flashRed', 'red', -700, -300)
addLuaSprite('flashRed', false);
setLuaSpriteScrollFactor('flashRed',0,0)
setProperty('flashRed.scale.x',20)
setProperty('flashRed.scale.y',20)
setProperty('flashRed.alpha',0)
end

function onEvent(n,v1,v2)
if n == 'reddick' then
setProperty('flashRed.alpha',1)
doTweenAlpha('flTw','flashRed',0,v1,'linear')
	end
end