function onCreatePost()
makeLuaSprite('godRaysSpr','',-600,-300)
makeGraphic('godRaysSpr', screenWidth*5,screenHeight*5,'black')
setScrollFactor('godRaysSpr', 1, 1)
setProperty('godRaysSpr.blend', 0)
setBlendMode('godRaysSpr', 'add')
setProperty('godRaysSpr.alpha', 0.3)
addLuaSprite('godRaysSpr',true)

setSpriteShader('godRaysSpr','godlight')
setShaderFloatArray('godRaysSpr','rayColor',{1.3,1.2,0.9})
setShaderFloatArray('godRaysSpr','resolution',{screenWidth* 1.5,screenHeight})

makeLuaSprite('godRaysSprHUD','',0,0)
makeGraphic('godRaysSprHUD', screenWidth*2.25,screenHeight*2.25,'black')
setScrollFactor('godRaysSprHUD',0,0)
screenCenter('godRaysSprHUD')
setProperty('godRaysSprHUD.blend',0)
setProperty('godRaysSprHUD.alpha',0.3)
addLuaSprite('godRaysSprHUD',true)
setObjectCamera('godRaysSprHUD', 'hud')

setSpriteShader('godRaysSprHUD','godlight')
setShaderFloatArray('godRaysSprHUD','rayColor',{1.3,1.2,0.9})
setShaderFloatArray('godRaysSprHUD','resolution',{screenWidth* 1.5,screenHeight})
end

function onUpdate(e)
setShaderFloat('godRaysSpr','iTime',getSongPosition()/1000)

setShaderFloat('godRaysSprHUD','iTime',getSongPosition()/1000)
end

function onUpdatePost(e)
        setObjectOrder('godRaysSpr', getProperty('members.length'))
        setObjectOrder('godRaysSprHUD', getProperty('members.length'))
end

function onEvent(name, value1, value2)
    if name == 'godrayAlpha' then
        local targetAlpha = tonumber(value1) or 0.3
        local params = stringSplit(value2, ',')
        local duration = tonumber(params[1]) or 1
        local ease = (params[2] or 'linear'):gsub('%s', '')

        cancelTween('godRaysAlphaTween')
        
        if duration <= 0 then
            setProperty('godRaysSpr.alpha', targetAlpha)
        else
            doTweenAlpha('godRaysAlphaTween', 'godRaysSpr', targetAlpha, duration, ease)
        end
    end
end