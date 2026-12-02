frame = 0
shake = 0

eat = -9999
pInd = 0

grabX = {}
grabY = {}

dead = false

function onCreate() 

setProperty('camGame.bgColor', getColorFromHex('ffffff'))

    makeLuaSprite('bar', 'Bar/17cumbar', 235, 495)
    setObjectCamera('bar', 'camHUD')
    addLuaSprite('bar', false)
    
    setProperty('skipCountdown', true)

	makeLuaSprite('cave','minecraft', 250,100)
	scaleObject('cave',4,4)
	addLuaSprite('cave',false)
	setScrollFactor('cave',0.6,0.6)

	makeAnimatedLuaSprite('chickJ', 'chickJ', 510, 400)
	addAnimationByPrefix('chickJ', 'idle', 'polla idle', 24, false)
	scaleObject('chickJ', 0.6, 0.6)
	setScrollFactor('chickJ', 0.7, 0.7)
	addLuaSprite('chickJ', false)

	for i=0,49,1 do
		makeLuaSprite('cok'..i,'cok'..(i%6+1), 1050,650)
		addLuaSprite('cok'..i,true)
		setProperty('cok'..i..'.scale.x',0)
		setProperty('cok'..i..'.scale.y',0)
		grabX[i] = 0
		grabY[i] = 0
	end

	makeLuaSprite('cook','Cook', 1050,570)
	scaleObject('cook',2,2)
	addLuaSprite('cook',true);
end

function onUpdate(elapsed)
setProperty('healthBar.visible', false)

	eat = eat + elapsed*20
	if eat > 3.1415926535897932384626433832795 then
		eat = eat - 3.1415926535897932384626433832795
	end
	
	if eat >= 0 then
		setProperty('cook.y',620-math.sin(eat)*20)
		setProperty('cook.alpha',1)
	else
		setProperty('cook.y',620-eat*30)
		setProperty('cook.alpha',1+eat*0.5)
	end

	if dead == true then
		setProperty('dad.origin.y',600)
setProperty('boyfriend.origin.y',850)
setProperty('chickJ.origin.y',500)
		setProperty('dad.angle',getProperty('dad.angle')+(-90-getProperty('dad.angle'))*(0.2*(elapsed*60)))
		setProperty('chickJ.angle',getProperty('chickJ.angle')+(90-getProperty('chickJ.angle'))*(0.2*(elapsed*60)))
		setProperty('boyfriend.angle',getProperty('boyfriend.angle')+(90-getProperty('boyfriend.angle'))*(0.2*(elapsed*60)))
		setProperty('dad.color',0xFF0000)
setProperty('boyfriend.color',0xFF0000)
setProperty('chickJ.color',0xFF0000)
	end
	--particulas
	if eat >= 0 then
		setProperty('cok'..pInd..'.x',1140)
		setProperty('cok'..pInd..'.y',690)
		setProperty('cok'..pInd..'.scale.x',1)
		setProperty('cok'..pInd..'.scale.y',1)
		grabX[pInd] = math.random(-3,3)*100
		grabY[pInd] = math.random(-3,-1)*100
	else
		setProperty('cok'..pInd..'.scale.x',0)
		setProperty('cok'..pInd..'.scale.y',0)
	end
	pInd = (pInd+1)%50;

	for i=0,49,1 do
		if getProperty('cok'..i..'.scale.x') == 1 then
			setProperty('cok'..i..'.x',getProperty('cok'..i..'.x')+grabX[i]*elapsed)
			setProperty('cok'..i..'.y',getProperty('cok'..i..'.y')+grabY[i]*elapsed)
			grabY[i] = grabY[i]+elapsed*800
		end
	end
end

function onCreatePost()
if downscroll then
setProperty('bar.y', -60)
    end
end

function onBeatHit()
	if curBeat == 8 or curBeat == 12 then
		eat = -2;
		for i=0,49,1 do
			setProperty('cok'..i..'.scale.x',0)
			setProperty('cok'..i..'.scale.y',0)
		end
	end
	if curBeat == 16 then
		eat = -999999
	end
	if curBeat == 192 then
		dead = true
	end

	if curBeat % 2 == 0 then
		objectPlayAnimation('chickJ', 'idle')
	end
end

function onGameOver()
setProperty('camGame.bgColor', getColorFromHex('000000'))
end

function onEvent(n,v1,v2)
if n == 'Set GF Speed' then
if v1 == 'dadCam' then
         setProperty('isCameraOnForcedPos', true)
         setProperty('cameraSpeed', 10)
         doTweenX('tweenX', 'camFollow', 400, 0.25, 'quadInOut')
         doTweenY('tweenY', 'camFollow', 550, 0.25, 'quadInOut')
         triggerEvent('Set Cam Zoom Tween', '0.6', '0.25, quadInOut')
elseif v1 == 'b' then
setProperty('isCameraOnForcedPos', false)
setProperty('cameraSpeed', 3)
        end
    end
end

function onUpdatePost()
setProperty('iconP1.x', getProperty('bar.x') + 385)
setProperty('iconP1.y', getProperty('bar.y') + 75)

setProperty('iconP2.x', getProperty('bar.x') + 280)
setProperty('iconP2.y', getProperty('bar.y') + 75)
end