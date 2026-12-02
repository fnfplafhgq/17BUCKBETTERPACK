function onCreatePost()
makeLuaSprite('godRaysSpr','',0,0)
makeGraphic('godRaysSpr', screenWidth*2.25,screenHeight*2.25,'black')
setScrollFactor('godRaysSpr',0,0)
screenCenter('godRaysSpr')
setProperty('godRaysSpr.blend',0)
setProperty('godRaysSpr.alpha',0)
addLuaSprite('godRaysSpr',true)

setSpriteShader('godRaysSpr','godlight')
setShaderFloatArray('godRaysSpr','rayColor',{2,2,2})
setShaderFloatArray('godRaysSpr','resolution',{screenWidth* 1.5,screenHeight})

makeLuaSprite('godRaysSprHUD','',0,0)
makeGraphic('godRaysSprHUD', screenWidth*2.25,screenHeight*2.25,'black')
setScrollFactor('godRaysSprHUD',0,0)
screenCenter('godRaysSprHUD')
setProperty('godRaysSprHUD.blend',0)
setProperty('godRaysSprHUD.alpha',0)
addLuaSprite('godRaysSprHUD',true)
setObjectCamera('godRaysSprHUD', 'hud')

setSpriteShader('godRaysSprHUD','godlight')
setShaderFloatArray('godRaysSprHUD','rayColor',{2,2,2})
setShaderFloatArray('godRaysSprHUD','resolution',{screenWidth* 1.5,screenHeight})
end

function onUpdate(e)
setShaderFloat('godRaysSpr','iTime',getSongPosition()/1000)

setShaderFloat('godRaysSprHUD','iTime',getSongPosition()/1000)
end

function onStepHit()
if curStep == 592 then
doTweenAlpha('grsAlpha', 'godRaysSpr', 0.1, 0.5, 'linear')
doTweenAlpha('grsAlpha', 'godRaysSprHUD', 0.1, 0.5, 'linear')
elseif curStep == 848 then
doTweenAlpha('grsAlpha', 'godRaysSpr', 0, 0.5, 'linear')
doTweenAlpha('grsAlpha', 'godRaysSprHUD', 0, 0.5, 'linear')
    end
end