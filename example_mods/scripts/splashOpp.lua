if songPath == 'joner' then return end --no.

local splashChance = 65

local splashOffsets = {
    {x = -120, y = -120},
    {x = -110, y = -110},
    {x = -100, y = -100},
    {x = -90, y = -90}
}

function goodNoteHitPre(membersIndex, noteData, noteType, isSustainNote)
    if isSustainNote then
        return
    end

    runHaxeCode([[
        for (splash in game.grpNoteSplashes.members) {
            if (splash != null && !splash.alive) {
                splash.cameras = [game.camHUD];
            }
        }
    ]])
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
if isSustainNote then return end
    
if noteType == 'char_jean' or noteType == 'mimi' or getPropertyFromGroup('notes', membersIndex, 'gfNote') then return end

if not getRandomBool(splashChance) then return end

    local offset = splashOffsets[noteData + 1]
    if offset == nil then
        return
    end

    runHaxeCode([[
        var targetNote = game.notes.members[noteIndex];

        if (targetNote != null && !targetNote.mustPress) {
            var before = [];
            for (splash in game.grpNoteSplashes.members) {
                if (splash != null && splash.alive) {
                    before.push(splash);
                }
            }

            game.spawnNoteSplashOnNote(targetNote);

            var strum = game.opponentStrums.members[laneData];

            for (splash in game.grpNoteSplashes.members) {
                if (splash != null && splash.alive && before.indexOf(splash) == -1) {
                    try { splash.babyArrow = null; } catch(e:Dynamic) {}

                    if (strum != null) {
                        splash.cameras = strum.cameras;
                        splash.x = strum.x + offsetX;
                        splash.y = strum.y + offsetY;

                        splash.alpha = strum.alpha;
                    }
                }
            }
        }
    ]], {noteIndex = membersIndex, laneData = noteData, offsetX = offset.x, offsetY = offset.y})
end