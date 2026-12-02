package states;

import flixel.effects.FlxFlicker;
import flixel.graphics.FlxGraphic;
import flixel.addons.display.FlxBackdrop;
import openfl.display.BitmapData;
import openfl.geom.Rectangle;
import options.OptionsState;
import mobile.backend.TouchUtil;

enum MainMenuColumn {
	LEFT;
	CENTER;
	RIGHT;
}

/**
 * Better17BucksPack main menu.
 *
 * - Only "Freeplay" (the custom menu, song "MENU") and "Options" are shown.
 *   Story Mode, Mods, Credits, Achievements and the editors button are hidden on purpose.
 * - Everything is drawn from code (gradients, cards) so there are no new assets to go missing on mobile.
 * - Works with keyboard / gamepad (UP, DOWN, ACCEPT, BACK), mouse and touch (tap a card).
 */
class MainMenuState extends MusicBeatState
{
	public static var psychEngineVersion:String = '1.0.4'; // This is also used for Discord RPC
	public static var curSelected:Int = 0;
	public static var curColumn:MainMenuColumn = CENTER;

	// id of every visible entry (the cases handled in selectCurrent) and the text shown on its card
	final optionShit:Array<String> = ['freeplay', 'options'];
	final optionLabels:Array<String> = ['FREEPLAY', 'OPTIONS'];

	static inline var CARD_W:Int = 540;
	static inline var CARD_H:Int = 108;
	static inline var CARD_GAP:Int = 34;

	// white -> gray palette
	static inline var WHITE_TOP:Int = 0xFFFFFFFF;
	static inline var GRAY_BOTTOM:Int = 0xFFB9B9C1;
	static inline var TEXT_DARK:Int = 0xFF26262B;
	static inline var TEXT_DIM:Int = 0xFF5B5B63;

	var cards:Array<FlxSprite> = [];
	var shadows:Array<FlxSprite> = [];
	var labels:Array<FlxText> = [];
	var accents:Array<FlxSprite> = [];

	var backCard:FlxSprite;
	var backShadow:FlxSprite;
	var backLabel:FlxText;

	var grid:FlxBackdrop;
	var selectedSomethin:Bool = false;

	override function create()
	{
		super.create();

		#if MODS_ALLOWED
		Mods.pushGlobalMods();
		#end
		Mods.loadTopMod();

		#if DISCORD_ALLOWED
		// Updating Discord Rich Presence
		DiscordClient.changePresence("In the Menus", null);
		#end

		persistentUpdate = persistentDraw = true;

		// the old menu had more entries, never keep an index that doesn't exist anymore
		curSelected = Std.int(FlxMath.bound(curSelected, 0, optionShit.length - 1));
		curColumn = CENTER;

		if (FlxG.sound.music == null || !FlxG.sound.music.playing)
			FlxG.sound.playMusic(Paths.music('freakyMenu'), 0.7);

		buildBackground();
		buildTitle();
		buildCards();
		buildFooter();
		changeItem(0, false);

		#if !mobile
		FlxG.mouse.visible = true;
		#end

		addTouchPad('NONE', 'NONE');
	}

	// ---------------------------------------------------------------- visuals

	function buildBackground():Void
	{
		// main white -> gray gradient
		var base:FlxSprite = makeGradient(FlxG.width, FlxG.height, [0xFFF7F7F9, 0xFFC8C8CF, 0xFF6C6C75], true);
		base.scrollFactor.set();
		add(base);

		// optional scrolling grid (it lives in the mod folder, so it may not exist)
		var gridGraphic:FlxGraphic = Paths.image('checkeredGrid2');
		if (gridGraphic != null)
		{
			grid = new FlxBackdrop(gridGraphic);
			grid.antialiasing = ClientPrefs.data.antialiasing;
			grid.color = 0xFF8E8E96;
			grid.alpha = 0.14;
			grid.velocity.set(22, 14);
			grid.scrollFactor.set();
			add(grid);
		}

		// soft white glow on the top
		var glow:FlxSprite = makeGradient(FlxG.width, Std.int(FlxG.height * 0.45), [0xAAFFFFFF, 0x00FFFFFF], true);
		glow.scrollFactor.set();
		add(glow);

		// dark gray vignette on the bottom
		var shade:FlxSprite = makeGradient(FlxG.width, Std.int(FlxG.height * 0.3), [0x00000000, 0x55000000], true);
		shade.y = FlxG.height - shade.height;
		shade.scrollFactor.set();
		add(shade);
	}

	function buildTitle():Void
	{
		var title:FlxText = new FlxText(0, 46, FlxG.width, 'BETTER 17BUCKS PACK', 56);
		title.setFormat(Paths.font('vcr.ttf'), 56, TEXT_DARK, CENTER);
		title.scrollFactor.set();
		add(title);

		var line:FlxSprite = makeGradient(420, 6, [0xFF8A8A92, 0xFFFFFFFF, 0xFF8A8A92], false);
		line.x = (FlxG.width - line.width) / 2;
		line.y = title.y + title.height + 8;
		line.scrollFactor.set();
		add(line);
	}

	function buildCards():Void
	{
		var totalH:Int = optionShit.length * CARD_H + (optionShit.length - 1) * CARD_GAP;
		var startY:Float = ((FlxG.height - totalH) / 2) + 48;
		var baseX:Float = (FlxG.width - CARD_W) / 2;

		for (i in 0...optionShit.length)
		{
			var y:Float = startY + i * (CARD_H + CARD_GAP);

			var shadow:FlxSprite = makeCard(CARD_W, CARD_H, 28, 0xFF000000, 0xFF000000);
			shadow.alpha = 0;
			shadow.scrollFactor.set();
			add(shadow);
			shadows.push(shadow);

			var card:FlxSprite = makeCard(CARD_W, CARD_H, 28, WHITE_TOP, GRAY_BOTTOM);
			card.setPosition(baseX - 760, y);
			card.alpha = 0;
			card.scrollFactor.set();
			add(card);
			cards.push(card);

			var accent:FlxSprite = makeGradient(8, CARD_H - 44, [0xFFFFFFFF, 0xFF7C7C85], true);
			accent.scrollFactor.set();
			add(accent);
			accents.push(accent);

			var label:FlxText = new FlxText(0, 0, CARD_W, optionLabels[i], 46);
			label.setFormat(Paths.font('vcr.ttf'), 46, TEXT_DARK, CENTER);
			label.scrollFactor.set();
			add(label);
			labels.push(label);

			FlxTween.tween(card, {x: baseX, alpha: 1}, 0.55, {ease: FlxEase.cubeOut, startDelay: 0.1 * i});
		}

		// small "BACK" pill, so touch devices can leave the menu (back key / BACK control also work)
		backShadow = makeCard(176, 60, 20, 0xFF000000, 0xFF000000);
		backShadow.alpha = 0.2;
		backShadow.scrollFactor.set();
		add(backShadow);

		backCard = makeCard(176, 60, 20, WHITE_TOP, GRAY_BOTTOM);
		backCard.setPosition(FlxG.width - 176 - 30, FlxG.height - 60 - 28);
		backCard.color = 0xFFD2D2D8;
		backCard.scrollFactor.set();
		add(backCard);

		backLabel = new FlxText(0, 0, 176, 'BACK', 28);
		backLabel.setFormat(Paths.font('vcr.ttf'), 28, TEXT_DIM, CENTER);
		backLabel.scrollFactor.set();
		add(backLabel);
	}

	function buildFooter():Void
	{
		var ver:FlxText = new FlxText(16, FlxG.height - 30, 0, 'Psych Engine v' + psychEngineVersion, 16);
		ver.setFormat(Paths.font('vcr.ttf'), 16, 0xFFE9E9EE, LEFT);
		ver.scrollFactor.set();
		add(ver);
	}

	/** Linear gradient through any number of colors (vertical = top -> bottom, otherwise left -> right). */
	function makeGradient(w:Int, h:Int, colors:Array<FlxColor>, vertical:Bool = true):FlxSprite
	{
		var spr:FlxSprite = new FlxSprite().makeGraphic(w, h, FlxColor.TRANSPARENT, true);
		var bmd:BitmapData = spr.pixels;

		var steps:Int = vertical ? h : w;
		var segs:Int = colors.length - 1;
		for (i in 0...steps)
		{
			var p:Float = (steps <= 1) ? 0 : i / (steps - 1);
			var scaled:Float = p * segs;
			var idx:Int = Std.int(Math.min(Math.floor(scaled), segs - 1));
			var c:FlxColor = FlxColor.interpolate(colors[idx], colors[idx + 1], scaled - idx);
			var rect:Rectangle = vertical ? new Rectangle(0, i, w, 1) : new Rectangle(i, 0, 1, h);
			bmd.fillRect(rect, c);
		}

		spr.dirty = true;
		return spr;
	}

	/** Rounded rectangle with a vertical gradient, drawn from code. */
	function makeCard(w:Int, h:Int, radius:Int, top:FlxColor, bottom:FlxColor):FlxSprite
	{
		var spr:FlxSprite = new FlxSprite().makeGraphic(w, h, FlxColor.TRANSPARENT, true);
		var bmd:BitmapData = spr.pixels;

		for (y in 0...h)
		{
			var rowColor:FlxColor = FlxColor.interpolate(top, bottom, y / (h - 1));
			for (x in 0...w)
			{
				var a:Float = roundedAlpha(x, y, w, h, radius);
				if (a <= 0)
					continue;

				var c:FlxColor = rowColor;
				c.alphaFloat = a;
				bmd.setPixel32(x, y, c);
			}
		}

		spr.dirty = true;
		spr.antialiasing = ClientPrefs.data.antialiasing;
		return spr;
	}

	static function roundedAlpha(x:Int, y:Int, w:Int, h:Int, r:Int):Float
	{
		var cx:Float = x + 0.5;
		var cy:Float = y + 0.5;
		var dx:Float = 0;
		var dy:Float = 0;

		if (cx < r) dx = r - cx;
		else if (cx > w - r) dx = cx - (w - r);

		if (cy < r) dy = r - cy;
		else if (cy > h - r) dy = cy - (h - r);

		if (dx <= 0 || dy <= 0)
			return 1;

		var dist:Float = Math.sqrt(dx * dx + dy * dy);
		return FlxMath.bound(r - dist + 0.5, 0, 1);
	}

	// ---------------------------------------------------------------- logic

	inline function pointerOver(spr:FlxSprite):Bool
		return FlxG.mouse.overlaps(spr) || TouchUtil.overlaps(spr);

	override function update(elapsed:Float)
	{
		if (FlxG.sound.music != null && FlxG.sound.music.volume < 0.8)
			FlxG.sound.music.volume = Math.min(FlxG.sound.music.volume + 0.5 * elapsed, 0.8);

		updateLooks(elapsed);

		if (!selectedSomethin)
		{
			if (controls.UI_UP_P)
				changeItem(-1);

			if (controls.UI_DOWN_P)
				changeItem(1);

			var pressed:Bool = FlxG.mouse.justPressed || TouchUtil.justPressed;

			#if !mobile
			if (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0)
			{
				for (i in 0...cards.length)
					if (i != curSelected && FlxG.mouse.overlaps(cards[i]))
					{
						curSelected = i;
						changeItem(0);
					}
			}
			#end

			var tapped:Int = -1;
			if (pressed)
				for (i in 0...cards.length)
					if (pointerOver(cards[i]))
						tapped = i;

			if (tapped >= 0)
			{
				if (tapped != curSelected)
				{
					curSelected = tapped;
					changeItem(0, false);
				}
				selectCurrent();
			}
			else if (controls.ACCEPT)
				selectCurrent();
			else if (controls.BACK || (pressed && pointerOver(backCard)))
				goBack();
		}

		super.update(elapsed);
	}

	/** Smooth scale / color of the cards and keeps shadow, accent and text glued to their card. */
	function updateLooks(elapsed:Float):Void
	{
		var t:Float = FlxMath.bound(elapsed * 14, 0, 1);

		for (i in 0...cards.length)
		{
			var card:FlxSprite = cards[i];
			var selected:Bool = (i == curSelected);

			var target:Float = selected ? 1.06 : 1.0;
			var s:Float = card.scale.x + (target - card.scale.x) * t;
			card.scale.set(s, s);

			var shadow:FlxSprite = shadows[i];
			shadow.scale.set(s, s);
			shadow.setPosition(card.x, card.y + 10);
			shadow.alpha = card.alpha * (selected ? 0.3 : 0.18);

			var label:FlxText = labels[i];
			label.scale.set(s, s);
			label.setPosition(card.x + (card.width - label.width) / 2, card.y + (card.height - label.height) / 2);
			label.alpha = card.alpha;

			var accent:FlxSprite = accents[i];
			accent.setPosition(card.x + 26, card.y + (card.height - accent.height) / 2);
			accent.alpha = card.alpha * (selected ? 1 : 0.35);
		}

		var backHover:Bool = pointerOver(backCard);
		backCard.color = backHover ? 0xFFFFFFFF : 0xFFD2D2D8;
		backShadow.setPosition(backCard.x, backCard.y + 7);
		backLabel.setPosition(backCard.x + (backCard.width - backLabel.width) / 2, backCard.y + (backCard.height - backLabel.height) / 2);
	}

	function changeItem(change:Int = 0, playSound:Bool = true):Void
	{
		if (change != 0)
			curColumn = CENTER;

		curSelected = FlxMath.wrap(curSelected + change, 0, optionShit.length - 1);

		if (playSound)
			FlxG.sound.play(Paths.sound('scrollMenu'));

		for (i in 0...cards.length)
		{
			var selected:Bool = (i == curSelected);
			cards[i].color = selected ? 0xFFFFFFFF : 0xFFBDBDC4;
			labels[i].color = selected ? TEXT_DARK : TEXT_DIM;
		}
	}

	function goBack():Void
	{
		selectedSomethin = true;
		FlxG.mouse.visible = false;
		FlxG.sound.play(Paths.sound('cancelMenu'));
		MusicBeatState.switchState(new TitleState());
	}

	function selectCurrent():Void
	{
		FlxG.sound.play(Paths.sound('confirmMenu'));
		selectedSomethin = true;
		FlxG.mouse.visible = false;

		if (ClientPrefs.data.flashing)
			FlxG.camera.flash(0x66FFFFFF, 0.5);

		var option:String = optionShit[curSelected];
		var item:FlxSprite = cards[curSelected];

		for (i in 0...cards.length)
			if (i != curSelected)
				FlxTween.tween(cards[i], {alpha: 0}, 0.4, {ease: FlxEase.quadOut});

		FlxFlicker.flicker(labels[curSelected], 1, 0.06, false, false);
		FlxFlicker.flicker(item, 1, 0.06, false, false, function(flick:FlxFlicker)
		{
			switch (option)
			{
				case 'freeplay':
					// the base game Freeplay was replaced by the custom menu (song "MENU")
					CustomMenu.open();
				case 'options':
					MusicBeatState.switchState(new OptionsState());
					OptionsState.onPlayState = false;
					if (PlayState.SONG != null)
					{
						PlayState.SONG.arrowSkin = null;
						PlayState.SONG.splashSkin = null;
						PlayState.stageUI = 'normal';
					}
				default:
					trace('Menu Item ${option} doesn\'t do anything');
					selectedSomethin = false;
					item.visible = true;
					labels[curSelected].visible = true;
			}
		});
	}
}
