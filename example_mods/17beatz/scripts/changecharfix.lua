function onEvent(n,v1,v2)
	if (n == 'Change Character') then
		if (checkFileExists('characters/' .. tostring(v2) .. '.lua')) then
			addLuaScript('characters/' .. tostring(v2) .. '.lua', true)
		end
	end
end