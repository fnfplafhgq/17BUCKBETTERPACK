function onCreate()
	setProperty('camGame.bgColor', getColorFromHex('ffffff'))
	
	makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', true)
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onEndSong()
if getAchievementScore('final') == 6 then
setAchievementScore('final', 7)
    end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onUpdate()
setProperty('healthBar.visible', false)
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 275)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
end

if v1 == 'up' then
setProperty('isCameraOnForcedPos', true)
setProperty('cameraSpeed', 100)
      doTweenX('tweenX', 'camFollow', 775, 0.01, 'quartOut')
         doTweenY('tweenY', 'camFollow', -100, 0.01, 'quartOut')
end

if v1 == 'down' then
setProperty('cameraSpeed', 1)
setProperty('isCameraOnForcedPos', true)
         doTweenY('tweenY', 'camFollow', 550, 1, 'sineInOut')
end

if v1 == 'dad' then
setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 585, 1.3, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 475, 1.3, 'sineInOut')
end

if v1 == 'dad1' then
setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 585, 0.85, 'expoOut')
         doTweenY('tweenY', 'camFollow', 475, 0.85, 'expoOut')
end
        
if v1 == 'mid' then
setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 775, 1.3, 'sineInOut')
         doTweenY('tweenY', 'camFollow', 465, 1.3, 'sineInOut')
end
        
if v1 == 'mid1' then
setProperty('isCameraOnForcedPos', true)
      doTweenX('tweenX', 'camFollow', 775, 0.85, 'expoOut')
         doTweenY('tweenY', 'camFollow', 465, 0.85, 'expoOut')
end

if v1 == 'ragDon' then
end
 
if v1 == 'fDon' then
runHaxeCode([[
getVar('donalgo').specialAnim = false;
getVar('donalgo').skipDance = false;
getVar('donalgo').alpha = 0;
setVar('donCanFlick', false);
 ]])
end

if v1 == 'shade' then
runHaxeCode([[
            var shader = new FlxRuntimeShader("
                #pragma header

                void main() {
                    gl_FragColor = flixel_texture2D(bitmap, openfl_TextureCoordv);
                    gl_FragColor.rbg *= gl_FragColor.b;
                }
            ");

            FlxG.camera.setFilters([new ShaderFilter(shader)]);
        ]])
end
    end
end