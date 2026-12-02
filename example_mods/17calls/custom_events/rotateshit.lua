function onEvent(name, value1, value2)
	if name == 'rotateshit' then

		v1 = value1
		v2 = value2
	end
end

function onUpdate(elapsed)
if v1 == 'on' then
  setProperty("boyfriend.angle",getProperty("boyfriend.angle")+v2*elapsed)
else
setProperty("boyfriend.angle",0)
end
end

