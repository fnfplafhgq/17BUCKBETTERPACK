-- Script: notas_ciclo.lua
-- Coloque em mods/scripts/

local offsets = {}     -- Posições originais das notas
local currentNote = 0  -- Índice da nota atual que vai se mover
local direction = 1    -- 1 = subindo, -1 = descendo

function onCreatePost()
    -- Guarda posição original Y de cada nota
    for i = 0, 7 do
        offsets[i] = getPropertyFromGroup('strumLineNotes', i, 'y')
    end
end

function onStepHit()
if curStep == 500 then
currentNote = 0
end

if curStep > 464 and curStep < 480 or curStep > 528 and curStep < 544 then
    local offsetAmount = 40 -- pixels de movimento
    local speed = 0.15      -- velocidade do tween

    -- Move a nota atual
noteTweenY('noteMove'..currentNote, currentNote, offsets[currentNote] - (offsetAmount * direction), speed, 'sineOut')

    -- Próxima batida: volta a nota para o lugar
    runTimer('resetNote'..currentNote, speed, 1)

    -- Passa para a próxima nota
    currentNote = currentNote + 1
    if currentNote > 7 then
        currentNote = 0
        -- Inverte direção quando todas fizeram o movimento
        direction = direction * -1
        end
    end
end

function onTimerCompleted(tag)
    -- Quando o timer acaba, volta a nota para a posição original
    for i = 0, 7 do
        if tag == 'resetNote'..i then
            noteTweenY('noteReset'..i, i, offsets[i], 0.2, 'sineInOut')
        end
    end
end
