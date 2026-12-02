if songPath == 'huevo' or songPath == 'knockback' or songPath == 'negruras' or songPath == '17cum' or songPath == '2groovy' or songPath == 'ringtone' or songPath == '15lucas' or songPath == 'kevinteenbucks' then return end

local revealSteps = {
	['nether'] = 121,
	['yonerhead'] = 180,
	['sunset'] = 263,
	['77rings'] = 71,
	['cortibound'] = 182,
	['armageddon'] = 123,
    ['p1nkd4mncute'] = 320,
    ['typicali'] = 181,
    ['california'] = 243,
    ['thughead'] = 377,
    ['diesisiete'] = 0,
    ['buenas-tardes'] = 58,
    ['n-4-p'] = 213,
    ['orbeatz'] = 121,
    ['joner'] = 183,
}
local defaultRevealStep = 1
local revealStep = defaultRevealStep

local strumDelay = 0.07
local riseOffset = 50
local overshoot = 10
local riseTime = 0.15
local settleTime = 0.15

local triggered = false
local started = {false, false, false, false}
local baseY = {0, 0, 0, 0}

function onCreatePost()
    revealStep = revealSteps[songPath] or defaultRevealStep
    for i = 0, 3 do
        setPropertyFromGroup('playerStrums', i, 'alpha', 0)
    end
end

function onUpdatePost(elapsed)
    for i = 0, 3 do
        if not started[i + 1] then
            setPropertyFromGroup('playerStrums', i, 'alpha', 0)
        end
    end
end

function onStepHit()
    if not triggered and curStep >= revealStep then
        triggered = true
     if songPath == 'diesisiete' then
        for i = 0, 3 do
            runTimer('revealStrumSiete' .. i, strumDelay * i + 0.01)
          end
     else
     for i = 0, 3 do
            runTimer('revealStrum' .. i, strumDelay * i + 0.01)
            end
        end
    end
end

function onTimerCompleted(tag)
    for i = 0, 3 do
        if tag == 'revealStrum' .. i then
            started[i + 1] = true
            baseY[i + 1] = getPropertyFromGroup('playerStrums', i, 'y')
            setPropertyFromGroup('playerStrums', i, 'y', baseY[i + 1] + riseOffset)
            setPropertyFromGroup('playerStrums', i, 'alpha', 0)
            noteTweenAlpha('revealAlpha' .. i, i + 4, 1, riseTime + strumDelay, 'quadOut')
            noteTweenY('revealRise' .. i, i + 4, baseY[i + 1] - overshoot, riseTime, 'quintOut')
        end
        
        if tag == 'revealStrumSiete' .. i then
            started[i + 1] = true
            baseY[i + 1] = getPropertyFromGroup('playerStrums', i, 'y')
            setPropertyFromGroup('playerStrums', i, 'y', baseY[i + 1] + riseOffset)
            setPropertyFromGroup('playerStrums', i, 'alpha', 0)
            noteTweenAlpha('revealAlpha' .. i, i + 4, 0.65, riseTime + strumDelay, 'quadOut')
            noteTweenY('revealRise' .. i, i + 4, baseY[i + 1] - overshoot, riseTime, 'quintOut')
        end
    end
end

function onTweenCompleted(tag)
    for i = 0, 3 do
        if tag == 'revealRise' .. i then
            noteTweenY('revealSettle' .. i, i + 4, baseY[i + 1], settleTime, 'quadOut')
        end
    end
end