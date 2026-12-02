function onEvent(n,v1,v2)
    if n == 'setGlobalVar' then
        setVar(v1, v2)
    end
end