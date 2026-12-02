local chromFreq = 4 --default = 2
local chromAmount = 0.65 --default = 0.65
chromatic = 0.001
local enabled = false
local activated = false

function onCreate()
    enabledShader = getPropertyFromClass('ClientPrefs','shaders')
end

function onCreatePost()
    --ChromaticZoom
        initLuaShader('ChromaticAbberationHUD')

        makeLuaSprite('chromToggle')
        setProperty('chromToggle.flipX',true)
        makeLuaSprite('chromGraphic')
        makeGraphic("chromGraphic", screenWidth+ 100, screenHeight)
        setProperty('chromGraphic.flipX',true)
        
        setSpriteShader("chromGraphic", 'chromToggle')

        makeLuaSprite('chromX',nil,0,0)
        chromToggle()
end

function onUpdate()
    if enabled then
        local chromValue = getProperty('chromX.x')
        setShaderFloat('chromToggle', "amount", chromValue)
        if chromAmount == 0 and chromValue == 0 then
            enabled = false
        end
    end
end
function onBeatHit()
    if activated and curBeat % chromFreq == 0 then
        chromBeat()
    end
end

function onEvent(name,v1,v2)
if name =='Add Camera Zoom' then
chromBeat()
end
if name =='bump' then
chromBeat()
end

if name == 'change amount chrom' then
chromAmount = v1
end
end

function onTweenCompleted(tag)
--zoomBeat
    if tag == 'chromLol' then
        setProperty('chromX.x',0)
    end
    
end

function chromBeat()
    setProperty('chromX.x',chromAmount)
    doTweenX('chromLol','chromX',0,0.35,'linear')
    enabled = true
end

function chromToggle()
    runHaxeCode([[
            var chromToggle = game.createRuntimeShader('ChromaticAbberationHUD');

            game.camGame.setFilters([new ShaderFilter(chromToggle)]);
            game.camHUD.setFilters([new ShaderFilter(chromToggle)]);
            game.getLuaObject('chromToggle').shader = chromToggle;
        ]]
    )
    activated = true
end
