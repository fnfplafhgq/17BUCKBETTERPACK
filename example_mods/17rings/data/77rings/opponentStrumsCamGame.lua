offset = 125

local hzRanges = {
	{528, 768},
	{1040, 1168}
}
local hzScale = 1
local hzX = 1920
local hzY = 215
local hzGap = 175
local hzSpeed = 2
local hzDirection = 180
local hzActive = false

bfOrder = 0
dadOrder = 0

function inHorizontalRange(step)
	for _, range in ipairs(hzRanges) do
		if step >= range[1] and step < range[2] then
			return true
		end
	end
	return false
end

function onCreatePost()
setProperty('songSpeedType', 'multiplicative')

	bfOrder = getObjectOrder('boyfriendGroup')
	dadOrder = getObjectOrder('dadGroup')

	runHaxeCode([[
		for (strum in opponentStrums)
		{
			strum.cameras = [camGame];
			strum.scrollFactor.set(1,1);
		}

		for (note in unspawnNotes)
		{
			if (!note.mustPress)
			{
				note.cameras = [camGame];
				note.scrollFactor.set(1,1);
			}
		};
	]])
end

function onCreate()
	setProperty('skipArrowStartTween', true)
	runTimer('start',0.01)
end

function onSpawnNote(id, noteData, noteType, isSustainNote, strumTime)
	if isSustainNote then return end
	runHaxeCode("var n = notes.members[" .. id .. "]; if (n != null) { notes.remove(n, true); notes.add(n); }")
end

function setStrumsNormal()
	for i =0,3 do
		setPropertyFromGroup('strumLineNotes',i,'x', 100 + i*offset)
		if downscroll then
			setPropertyFromGroup('strumLineNotes',i,'y',850)
		else
			setPropertyFromGroup('strumLineNotes',i,'y', 90 + i*10)
		end
		setPropertyFromGroup('strumLineNotes',i,'scale.x',0.8)
		setPropertyFromGroup('strumLineNotes',i,'scale.y',0.8)
	end
end

function setHorizontal(on)
	hzActive = on

	for i =0,3 do
		if on then
			setPropertyFromGroup('strumLineNotes',i,'direction',hzDirection)
			setPropertyFromGroup('strumLineNotes',i,'downScroll',false)
			setPropertyFromGroup('strumLineNotes',i,'sustainReduce',false)
			setPropertyFromGroup('strumLineNotes',i,'x',hzX)
			setPropertyFromGroup('strumLineNotes',i,'y',hzY + i*hzGap)
			setPropertyFromGroup('strumLineNotes',i,'scale.x',hzScale)
			setPropertyFromGroup('strumLineNotes',i,'scale.y',hzScale)
		else
			setPropertyFromGroup('strumLineNotes',i,'direction',90)
			setPropertyFromGroup('strumLineNotes',i,'downScroll',downscroll)
			setPropertyFromGroup('strumLineNotes',i,'sustainReduce',true)
		end
	end

	if not on then
		setStrumsNormal()
	end

	local code = [[
		var on = ]] .. tostring(on) .. [[;
		var bigScale = ]] .. hzScale .. [[;
		var normalScale = 0.8;
		var bigSpeed = ]] .. hzSpeed .. [[;
		var dir = ]] .. hzDirection .. [[;

		var list = [];
		for (n in unspawnNotes) if (!n.mustPress) list.push(n);
		for (n in notes.members) if (n != null && !n.mustPress) list.push(n);

		for (note in list)
		{
			var ed = note.extraData;
			var isEnd = note.isSustainNote && note.animation.curAnim != null && note.animation.curAnim.name.indexOf('end') != -1;

			if (on)
			{
				if (ed.exists('hzOffX')) continue;

				ed.set('hzOffX', note.offsetX);
				ed.set('hzOffY', note.offsetY);
				ed.set('hzAngle', note.angle);
				ed.set('hzCopyAngle', note.copyAngle);
				ed.set('hzFlipY', note.flipY);
				ed.set('hzWidth', note.width);
				ed.set('hzSpeed', note.multSpeed);

				var oldScale = note.scale.x;
				note.scale.x = bigScale;
				if (!note.isSustainNote) note.scale.y = bigScale;
				else if (isEnd) note.scale.y *= bigScale / oldScale;

				note.multSpeed = bigSpeed;
				note.flipY = false;

				if (!note.isSustainNote)
				{
					note.copyAngle = false;
					note.angle = 0;
				}
				else
				{
					var strum = opponentStrums.members[note.noteData];
					var len = note.frameHeight * note.scale.y;
					note.angle = dir - 90;
					note.offsetX = strum.width / 2 - len / 2 - note.width / 2;
					note.offsetY = strum.height / 2 - note.height / 2 - note.correctionOffset;
				}
			}
			else
			{
				if (!ed.exists('hzOffX')) continue;

				var oldScale = note.scale.x;
				note.scale.x = normalScale;
				if (!note.isSustainNote) note.scale.y = normalScale;
				else if (isEnd) note.scale.y *= normalScale / oldScale;

				note.multSpeed = ed.get('hzSpeed');
				note.flipY = ed.get('hzFlipY');
				note.angle = ed.get('hzAngle');
				note.copyAngle = ed.get('hzCopyAngle');
				note.offsetX = ed.get('hzOffX') + (ed.get('hzWidth') - note.width) / 2;
				note.offsetY = ed.get('hzOffY');

				ed.remove('hzOffX');
				ed.remove('hzOffY');
				ed.remove('hzAngle');
				ed.remove('hzCopyAngle');
				ed.remove('hzFlipY');
				ed.remove('hzWidth');
				ed.remove('hzSpeed');
			}
		}
	]]

	runHaxeCode(code)
end

function onStepHit()
	if inHorizontalRange(curStep) then
		if not hzActive then
			setHorizontal(true)
			setObjectOrder('boyfriendGroup', 1000)
			setObjectOrder('dadGroup', 1000)
		end
	elseif hzActive then
		setHorizontal(false)
		setObjectOrder('boyfriendGroup', bfOrder)
		setObjectOrder('dadGroup', dadOrder)
	end
end

function onTimerCompleted(tag)
	if tag == 'start' then
		setStrumsNormal()

		runHaxeCode([[
			for (note in unspawnNotes)
			{
				if (note.mustPress) continue;

				var oldScale = note.scale.x;
				note.scale.x = 0.8;

				if (!note.isSustainNote)
				{
					note.scale.y = 0.8;
				}
				else if (note.animation.curAnim != null && note.animation.curAnim.name.indexOf('end') != -1)
				{
					note.scale.y *= 0.8 / oldScale;
				}
			}
		]])
	end
end