--im lazy to put ts together with opStrumGame

local redRanges = {
    {528, 768},
    {1040, 1168},
}

local redHex = 'C00000' -- RRGGBB
local redActive = false

local function isStepInsideRange(step)
    for _, range in ipairs(redRanges) do
        if step >= range[1] and step < range[2] then
            return true
        end
    end
    return false
end

local function syncOpponentNotes(active)
    runHaxeCode([[
        var active = ]] .. tostring(active) .. [[;
        var red = 0xFF000000 | 0x]] .. redHex .. [[;

        for (n in notes.members)
        {
            if (n == null || n.mustPress || n.rgbShader == null) continue;

            var ed = n.extraData;

            // guarda a cor original uma única vez (por nota)
            if (!ed.exists('ncPainted'))
            {
                ed.set('ncR', n.rgbShader.r);
                ed.set('ncG', n.rgbShader.g);
                ed.set('ncB', n.rgbShader.b);
                ed.set('ncPainted', false);
            }

            var painted = ed.get('ncPainted');

            if (active && !painted)
            {
                n.rgbShader.r = red;
                n.rgbShader.g = red;
                n.rgbShader.b = red;
                ed.set('ncPainted', true);
            }
            else if (!active && painted)
            {
                n.rgbShader.r = ed.get('ncR');
                n.rgbShader.g = ed.get('ncG');
                n.rgbShader.b = ed.get('ncB');
                ed.set('ncPainted', false);
            }
        }
    ]])
end

function onSpawnNote(membersIndex, noteData, noteType, isSustainNote, strumTime)
    syncOpponentNotes(redActive)
end

function onStepHit()
    local shouldBeRed = isStepInsideRange(curStep)

    if shouldBeRed ~= redActive then
        redActive = shouldBeRed
        syncOpponentNotes(redActive)
    end
end