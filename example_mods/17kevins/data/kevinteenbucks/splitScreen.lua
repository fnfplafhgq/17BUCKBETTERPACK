local AUTO_START = false
local SLIDE_TIME = 0.5
local SLIDE_OUT_TIME = 0.5
local ZOOM_MULT = 1.5
local DAD_OFFSET = {-100, 0}
local BF_OFFSET = {200, -100}
local DIVIDER = false
local PANEL_W = 750
local PANEL_H = 750
local PANEL_GAP = 0
local ready = false
local slid = false

function onStepHit()
    if curStep == 800 then
        slideIn()
    end
    if curStep == 832 then
        slideOut()
    end
end

function onCreatePost()
    local config =
        'var slideDur = ' .. SLIDE_TIME .. ';\n' ..
        'var slideOutDur = ' .. SLIDE_OUT_TIME .. ';\n' ..
        'var zMult = '    .. ZOOM_MULT  .. ';\n' ..
        'var panelW = '   .. PANEL_W    .. ';\n' ..
        'var panelH = '   .. PANEL_H    .. ';\n' ..
        'var panelGap = ' .. PANEL_GAP  .. ';\n' ..
        'var dadX = '     .. DAD_OFFSET[1] .. '; var dadY = ' .. DAD_OFFSET[2] .. ';\n' ..
        'var bfX = '      .. BF_OFFSET[1]  .. '; var bfY = '  .. BF_OFFSET[2]  .. ';\n'

    runHaxeCode(config .. [=[
        var halfW = FlxG.width / 2;
        var pW = Math.min(panelW, halfW - panelGap / 2);
        var pH = Math.min(panelH, FlxG.height);
        var posY = (FlxG.height - pH) / 2;

        var startLX = -pW;
        var startRX = FlxG.width;
        var posLX = halfW - panelGap / 2 - pW;
        var posRX = halfW + panelGap / 2;

        var st = {lx: startLX, rx: startRX, on: false};

        var camL = new FlxCamera(0, Std.int(posY), Std.int(pW), Std.int(pH));
        var camR = new FlxCamera(0, Std.int(posY), Std.int(pW), Std.int(pH));
        camL.bgColor = game.camGame.bgColor;
        camR.bgColor = game.camGame.bgColor;
        camL.visible = false;
        camR.visible = false;
        camL.alpha = 0.1;
        camR.alpha = 0.1;

        FlxG.cameras.remove(game.camHUD, false);
        FlxG.cameras.remove(game.camOther, false);
        FlxG.cameras.add(camL, false);
        FlxG.cameras.add(camR, false);
        FlxG.cameras.add(game.camHUD, false);
        FlxG.cameras.add(game.camOther, false);

        FlxG.cameras.setDefaultDrawTarget(camL, true);
        FlxG.cameras.setDefaultDrawTarget(camR, true);
        FlxG.cameras.setDefaultDrawTarget(game.camGame, true);

        for (obj in game.members)
        {
            if (obj == null) continue;
            var cams = obj.cameras;
            if (cams != null && cams.indexOf(game.camGame) != -1)
                obj.cameras = [game.camGame, camL, camR];
        }

        function placeCam(cam, cx, targetX, targetY)
        {
            var x0 = Math.max(0, cx);
            var w = Math.min(FlxG.width, cx + pW) - x0;
            if (w < 1)
            {
                cam.visible = false;
                return;
            }

            cam.visible = true;
            cam.x = x0;
            cam.width = Std.int(w);

            var sxc = x0 + cam.width / 2;
            var worldX = targetX + (sxc - cx - pW / 2) / cam.zoom;
            cam.scroll.x = worldX - cam.width / 2;
            cam.scroll.y = targetY - cam.height / 2;
        }

        function splitUpdate()
        {
            if (!st.on) return;

            var z = game.camGame.zoom * zMult;
            camL.zoom = z;
            camR.zoom = z;

            var d = game.dad;
            if (d != null)
                placeCam(camL, st.lx, d.x + d.width * 0.5 + d.cameraPosition[0] + dadX, d.y + d.height * 0.5 + d.cameraPosition[1] + dadY);

            var b = game.boyfriend;
            if (b != null)
                placeCam(camR, st.rx, b.x + b.width * 0.5 - b.cameraPosition[0] + bfX, b.y + b.height * 0.5 + b.cameraPosition[1] + bfY);
        }

        function splitSlideIn()
        {
            FlxTween.cancelTweensOf(st);
            FlxTween.cancelTweensOf(camL);
            FlxTween.cancelTweensOf(camR);

            st.lx = startLX;
            st.rx = startRX;
            st.on = true;
            camL.alpha = 0;
            camR.alpha = 0;
            splitUpdate();

            FlxTween.tween(st, {lx: posLX, rx: posRX}, slideDur, {ease: FlxEase.quartOut});
            FlxTween.tween(camL, {alpha: 1}, 0.01, {ease: FlxEase.quartOut});
            FlxTween.tween(camR, {alpha: 1}, 0.01, {ease: FlxEase.quadOut});
        }
        
        function splitSlideOut()
        {
    FlxTween.cancelTweensOf(st);
    FlxTween.cancelTweensOf(camL);
    FlxTween.cancelTweensOf(camR);

    FlxTween.tween(st, {lx: startLX, rx: startRX}, slideOutDur, {ease: FlxEase.quadOut});
}
    ]=])

    if DIVIDER then
        local divH = math.min(PANEL_H, screenHeight)
        makeLuaSprite('splitDivider', nil, screenWidth / 2, (screenHeight - divH))
        makeGraphic('splitDivider', 4, divH, 'FFFFFF')
        setObjectCamera('splitDivider', 'other')
        setProperty('splitDivider.alpha', 0)
        addLuaSprite('splitDivider', true)
    end

    ready = true
end

function slideIn()
    if not ready or slid then return end
    slid = true
    runHaxeFunction('splitSlideIn')
    if DIVIDER then
        runTimer('splitDividerShow', SLIDE_TIME)
    end
end

function slideOut()
    if not ready or not slid then return end
    slid = false
    runHaxeFunction('splitSlideOut')
    if DIVIDER then
        cancelTimer('splitDividerShow')
        doTweenAlpha('splitDividerFade', 'splitDivider', 0, 0.25, 'linear')
    end
end

function onCountdownStarted()
    if AUTO_START then slideIn() end
end

function onSongStart()
    if AUTO_START then slideIn() end
end

function onTimerCompleted(tag)
    if tag == 'splitDividerShow' then
        doTweenAlpha('splitDividerFade', 'splitDivider', 1, 0.25, 'linear')
    end
end

function onUpdatePost(elapsed)
    if ready then
        runHaxeFunction('splitUpdate')
    end
end