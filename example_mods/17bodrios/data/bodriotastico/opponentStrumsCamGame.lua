if middlescroll then return end

offset = 125
sustainAlpha = 0.5 -- opacidade das notas longas do oponente (0 a 1)

hudSections = {
	{907, 1424},
}

tweenOutTime = 0.4
tweenInTime  = 0.6
tweenOutEase = 'quadIn'
tweenInEase  = 'backOut'

local strumsOnHud = false
local targetHud = false
local moving = false
local ready = false
local def = {}
local gameY = {-150, -140, -130, -120}

function onCreatePost()
	for i = 0,3 do
		def[i] = {
			x = getPropertyFromGroup('strumLineNotes', i, 'x'),
			sx = getPropertyFromGroup('strumLineNotes', i, 'scale.x'),
			sy = getPropertyFromGroup('strumLineNotes', i, 'scale.y'),
		}
	end
	setNotesAndCam(false)
end

function onCreate()
	runTimer('start', 0.01)
end

function onUpdatePost()
	if not strumsOnHud then
		for i = 0,3 do
			setPropertyFromGroup('strumLineNotes', i, 'alpha', 0.5)
		end
	end
end

function onSpawnNote(id, noteData, noteType, isSustainNote, strumTime)
	if isSustainNote then return end
	runHaxeCode("var n = notes.members[" .. id .. "]; if (n != null) { notes.remove(n, true); notes.add(n); }")
end

function onTimerCompleted(tag)
	if tag == 'start' then
		setStrumLayout(false, false)
		ready = true
	end
end

function onStepHit()
	if not ready or moving then return end

	local wantHud = false
	for _, s in ipairs(hudSections) do
		if curStep >= s[1] and curStep < s[2] then
			wantHud = true
			break
		end
	end

	if wantHud ~= strumsOnHud then
		startTransition(wantHud)
	end
end

function startTransition(hud)
	moving = true
	targetHud = hud
	local y = offscreenY(strumsOnHud)
	for i = 0,3 do
		noteTweenY('oppOut' .. i, i, y, tweenOutTime, tweenOutEase)
	end
end

function onTweenCompleted(tag)
	if tag == 'oppOut3' then
		strumsOnHud = targetHud
		setNotesAndCam(targetHud)
		setStrumLayout(targetHud, true)
		for i = 0,3 do
			noteTweenY('oppIn' .. i, i, targetY(targetHud, i), tweenInTime, tweenInEase)
		end
	elseif tag == 'oppIn3' then
		moving = false
	end
end

function targetY(hud, i)
	if hud then
		-- no camHUD as notas do oponente descem (downscroll), então a strum fica embaixo
		return screenHeight - 150
	end
	return gameY[i + 1]
end

function offscreenY(hud)
	if hud then
		return screenHeight + 150
	end
	local zoom = getProperty('camGame.zoom')
	return getProperty('camGame.scroll.y') + screenHeight * (0.5 + 0.5 / zoom) + 150
end

function setNotesAndCam(hud)
	runHaxeCode([[
		var toHud = ]] .. tostring(hud) .. [[;
		var cam = toHud ? camHUD : camGame;

		for (strum in opponentStrums)
		{
			strum.cameras = [cam];
			strum.scrollFactor.set(1,1);
			strum.downScroll = toHud; // camHUD = downscroll | camGame = upscroll
		}

		// notas que ainda não nasceram + notas que já estão na tela
		var list = [];
		for (n in unspawnNotes) list.push(n);
		for (n in notes) list.push(n);

		for (note in list)
		{
			if (!note.mustPress)
			{
				// guarda a escala original uma única vez
				if (!note.extraData.exists('origScaleX'))
				{
					note.extraData.set('origScaleX', note.scale.x);
					note.extraData.set('origScaleY', note.scale.y);
					note.extraData.set('origCorr', note.correctionOffset);
				}

				note.cameras = [cam];
				note.scrollFactor.set(1,1);
				if (note.isSustainNote)
				{
					note.flipY = toHud;
					// a engine só zera o correctionOffset das sustains quando o downscroll global está ativo;
					// como aqui o downscroll é por strum, zeramos manualmente (e restauramos ao voltar)
					note.correctionOffset = toHud ? 0 : note.extraData.get('origCorr');
					note.multAlpha = ]] .. tostring(sustainAlpha) .. [[;
				}

				var ox = note.extraData.get('origScaleX');
				var oy = note.extraData.get('origScaleY');
				var sx = toHud ? ox : 0.8;

				note.scale.x = sx;

				if (!note.isSustainNote)
				{
					note.scale.y = toHud ? oy : 0.8;
				}
				else if (note.animation.curAnim != null && note.animation.curAnim.name.indexOf('end') != -1)
				{
					note.scale.y = oy * sx / ox;
				}
			}
		}
	]])
end

function setStrumLayout(hud, startOffscreen)
	for i = 0,3 do
		if hud then
			setPropertyFromGroup('strumLineNotes', i, 'x', def[i].x)
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', def[i].sx)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', def[i].sy)
			setPropertyFromGroup('strumLineNotes', i, 'alpha', middlescroll and 0.35 or 1)
		else
			setPropertyFromGroup('strumLineNotes', i, 'x', -320 + i * offset)
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', 0.8)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', 0.8)
		end

		if startOffscreen then
			setPropertyFromGroup('strumLineNotes', i, 'y', offscreenY(hud))
		else
			setPropertyFromGroup('strumLineNotes', i, 'y', targetY(hud, i))
		end
	end
end