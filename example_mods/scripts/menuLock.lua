local leaving = false

addHaxeLibrary('Controls', 'backend')

function menuLock_goToMenu(save)
    if leaving then return end
    leaving = true
    if save then
        callMethodFromClass('backend.Highscore', 'saveScore', {songName, score, difficulty, rating})
    end

    setPropertyFromClass('backend.Mods', 'currentModDirectory', '')
    setPropertyFromClass('backend.Difficulty', 'list', {'Easy', 'Normal', 'Hard'})
    loadSong('MENU', 1)
end

function onEndSong()
    if songName ~= 'MENU' and songPath ~= 'orbeatz' then
        menuLock_goToMenu(true)
        return Function_Stop
    end
end

local function unhook()
    runHaxeCode([[
        var f = getVar('menuLockUpdate');
        if (f != null) FlxG.signals.preUpdate.remove(f);
    ]])
end

function onPause()
    runHaxeCode([[
        var old = getVar('menuLockUpdate');
        if (old != null) FlxG.signals.preUpdate.remove(old);

        setVar('menuLockUpdate', function() {
            var sub = FlxG.state.subState;
            if (sub != null && sub.curSelected != null && sub.menuItems[sub.curSelected] == "Exit to menu" && Controls.instance.ACCEPT) {
                FlxG.signals.preUpdate.remove(getVar('menuLockUpdate'));
                PlayState.instance.callOnLuas('menuLock_goToMenu', [false]);
            }
        });
        FlxG.signals.preUpdate.add(getVar('menuLockUpdate'));
    ]])
end

function onResume()
    unhook()
end

function onDestroy()
    unhook()
end