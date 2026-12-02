/*
 * Copyright (C) 2025 Mobile Porting Team
 *
 * Permission is hereby granted, free of charge, to any person obtaining a
 * copy of this software and associated documentation files (the "Software"),
 * to deal in the Software without restriction, including without limitation
 * the rights to use, copy, modify, merge, publish, distribute, sublicense,
 * and/or sell copies of the Software, and to permit persons to whom the
 * Software is furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
 * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
 * DEALINGS IN THE SOFTWARE.
 */

package mobile.backend;

import haxe.ds.Map;
import haxe.Json;
import haxe.io.Path;
import openfl.utils.Assets;
import flixel.util.FlxSave;

/**
 * ...
 * @author: Karim Akra
 *
 * Better17BucksPack: the D-Pad / extra-action maps now start with built-in defaults, so
 * `The touchPad dpadMode "UP_DOWN" doesn't exist` can no longer happen, even when
 * MobileData.init() did not run yet or the JSON files were not copied to storage.
 */
class MobileData
{
	public static var actionModes:Map<String, TouchButtonsData> = new Map();
	public static var dpadModes:Map<String, TouchButtonsData> = createDefaultDPadModes();
	public static var extraActions:Map<String, ExtraActions> = createDefaultExtraActions();

	public static var mode(get, set):Int;
	public static var forcedMode:Null<Int>;
	public static var save:FlxSave;

	public static function init()
	{
		if (save == null)
		{
			save = new FlxSave();
			save.bind('MobileControls', CoolUtil.getSavePath());
		}

		readDirectory(Paths.getSharedPath('mobile/DPadModes'), dpadModes);
		readDirectory(Paths.getSharedPath('mobile/ActionModes'), actionModes);
		#if MODS_ALLOWED
		try
		{
			for (folder in Mods.directoriesWithFile(Paths.getSharedPath(), 'mobile/'))
			{
				readDirectory(Path.join([folder, 'DPadModes']), dpadModes);
				readDirectory(Path.join([folder, 'ActionModes']), actionModes);
			}
		}
		catch (e:Dynamic)
			trace('[MobileData] could not read mod touchpad modes: $e');
		#end

		for (data in ExtraActions.createAll())
			extraActions.set(data.getName(), data);
	}

	public static function setTouchPadCustom(touchPad:TouchPad):Void
	{
		if (save.data.buttons == null)
		{
			save.data.buttons = new Array();
			for (buttons in touchPad)
				save.data.buttons.push(FlxPoint.get(buttons.x, buttons.y));
		}
		else
		{
			var tempCount:Int = 0;
			for (buttons in touchPad)
			{
				save.data.buttons[tempCount] = FlxPoint.get(buttons.x, buttons.y);
				tempCount++;
			}
		}

		save.flush();
	}

	public static function getTouchPadCustom(touchPad:TouchPad):TouchPad
	{
		var tempCount:Int = 0;

		if (save.data.buttons == null)
			return touchPad;

		for (buttons in touchPad)
		{
			if (save.data.buttons[tempCount] != null)
			{
				buttons.x = save.data.buttons[tempCount].x;
				buttons.y = save.data.buttons[tempCount].y;
			}
			tempCount++;
		}

		return touchPad;
	}

	public static function setButtonsColors(buttonsInstance:Dynamic):Dynamic
	{
		// Dynamic Controls Color
		var data:Dynamic;
		if (ClientPrefs.data.dynamicColors)
			data = ClientPrefs.data;
		else
			data = ClientPrefs.defaultData;

		for (i => button in [
			buttonsInstance.buttonLeft,
			buttonsInstance.buttonDown,
			buttonsInstance.buttonUp,
			buttonsInstance.buttonRight])
		{
			button.color = data.arrowRGB[i][0];
			button.label.color = data.arrowRGB[i][0];
			button.label.updateColorTransform();
		}

		return buttonsInstance;
	}

	public static function readDirectory(folder:String, map:Dynamic)
	{
		folder = folder.contains(':') ? folder.split(':')[1] : folder;

		#if MODS_ALLOWED
		// The file was not copied to the storage (yet)? Read the copy that is embedded in the app instead.
		if (!FileSystem.exists(folder) || !FileSystem.isDirectory(folder))
		{
			if (folder.startsWith('assets/'))
				readEmbeddedDirectory(folder, map);
			return;
		}
		#end

		var files:Array<String> = [];
		try
		{
			files = Paths.readDirectory(folder);
		}
		catch (e:Dynamic)
		{
			trace('[MobileData] could not read "$folder": $e');
			#if MODS_ALLOWED
			if (folder.startsWith('assets/'))
				readEmbeddedDirectory(folder, map);
			#end
			return;
		}

		for (file in files)
		{
			var fileWithNoLib:String = file.contains(':') ? file.split(':')[1] : file;
			if (Path.extension(fileWithNoLib) != 'json')
				continue;

			try
			{
				file = Path.join([folder, Path.withoutDirectory(file)]);
				var str = #if MODS_ALLOWED File.getContent(file) #else Assets.getText(file) #end;
				var json:TouchButtonsData = cast Json.parse(str);
				var mapKey:String = Path.withoutDirectory(Path.withoutExtension(fileWithNoLib));
				map.set(mapKey, json);
			}
			catch (e:Dynamic)
				trace('[MobileData] invalid touchpad mode "$file": $e');
		}
	}

	static function readEmbeddedDirectory(folder:String, map:Dynamic):Void
	{
		try
		{
			var prefix:String = Path.addTrailingSlash(folder);
			for (asset in Assets.list())
			{
				if (!asset.startsWith(prefix) || Path.extension(asset) != 'json')
					continue;

				var str:String = Assets.getText(asset);
				if (str == null || str.length < 1)
					continue;

				var json:TouchButtonsData = cast Json.parse(str);
				map.set(Path.withoutDirectory(Path.withoutExtension(asset)), json);
			}
		}
		catch (e:Dynamic)
			trace('[MobileData] could not read embedded "$folder": $e');
	}

	static function createDefaultExtraActions():Map<String, ExtraActions>
	{
		var map:Map<String, ExtraActions> = new Map();
		map.set('NONE', ExtraActions.NONE);
		map.set('SINGLE', ExtraActions.SINGLE);
		map.set('DOUBLE', ExtraActions.DOUBLE);
		return map;
	}

	// Same layouts as assets/shared/mobile/DPadModes/*.json (those files override these when they are found).
	static function createDefaultDPadModes():Map<String, TouchButtonsData>
	{
		var map:Map<String, TouchButtonsData> = new Map();

		map.set('UP_DOWN', {
			buttons: [
				{button: 'buttonUp', graphic: 'up', x: 0, y: 472, color: '0xFF12FA05'},
				{button: 'buttonDown', graphic: 'down', x: 0, y: 596, color: '0xFF00FFFF'}
			]
		});

		map.set('LEFT_RIGHT', {
			buttons: [
				{button: 'buttonLeft', graphic: 'left', x: 0, y: 587, color: '0xFFC24B99'},
				{button: 'buttonRight', graphic: 'right', x: 127, y: 587, color: '0xFFF9393F'}
			]
		});

		map.set('LEFT_FULL', {
			buttons: [
				{button: 'buttonUp', graphic: 'up', x: 98, y: 405, color: '0xFF12FA05'},
				{button: 'buttonLeft', graphic: 'left', x: 0, y: 500, color: '0xFFC24B99'},
				{button: 'buttonRight', graphic: 'right', x: 196, y: 500, color: '0xFFF9393F'},
				{button: 'buttonDown', graphic: 'down', x: 98, y: 596, color: '0xFF00FFFF'}
			]
		});

		map.set('RIGHT_FULL', {
			buttons: [
				{button: 'buttonUp', graphic: 'up', x: 1022, y: 314, color: '0xFF12FA05'},
				{button: 'buttonLeft', graphic: 'left', x: 896, y: 413, color: '0xFFC24B99'},
				{button: 'buttonRight', graphic: 'right', x: 1148, y: 413, color: '0xFFF9393F'},
				{button: 'buttonDown', graphic: 'down', x: 1022, y: 521, color: '0xFF00FFFF'}
			]
		});

		return map;
	}

	static function set_mode(mode:Int = 3)
	{
		save.data.mobileControlsMode = mode;
		save.flush();
		return mode;
	}

	static function get_mode():Int
	{
		if (forcedMode != null)
			return forcedMode;

		if (save == null)
			return 3;

		if (save.data.mobileControlsMode == null)
		{
			save.data.mobileControlsMode = 3;
			save.flush();
		}

		return save.data.mobileControlsMode;
	}
}

typedef TouchButtonsData =
{
	buttons:Array<ButtonsData>
}

typedef ButtonsData =
{
	button:String, // what TouchButton should be used, must be a valid TouchButton var from TouchPad as a string.
	graphic:String, // the graphic of the button, usually can be located in the TouchPad xml .
	x:Float, // the button's X position on screen.
	y:Float, // the button's Y position on screen.
	color:String // the button color, default color is white.
}

enum ExtraActions
{
	SINGLE;
	DOUBLE;
	NONE;
}
