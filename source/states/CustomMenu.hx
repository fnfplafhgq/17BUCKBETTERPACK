package states;

import backend.Song;
import backend.Highscore;
import backend.Difficulty;

/**
 * Better17BucksPack: entry point of the custom "freeplay" menu.
 *
 * The menu is the song "MENU" of the mod pack (mods/data/menu/menu.lua + mods/data/menu/menu.json).
 * It replaces the base game FreeplayState: every attempt to open the FreeplayState is redirected here
 * (see MusicBeatState.switchState), and the main menu "Freeplay" button opens it directly.
 */
class CustomMenu
{
	public static inline var SONG_NAME:String = 'MENU';

	static var opening:Bool = false;

	/** true when the song that was played last is the menu song itself. */
	public static function isMenuSong():Bool
	{
		return PlayState.SONG != null
			&& PlayState.SONG.song != null
			&& Paths.formatToSongPath(PlayState.SONG.song) == Paths.formatToSongPath(SONG_NAME);
	}

	/** Loads the MENU song (the custom freeplay menu). Falls back to the main menu if it can't be loaded. */
	public static function open():Void
	{
		if (opening)
			return;
		opening = true;

		try
		{
			#if MODS_ALLOWED
			Mods.currentModDirectory = '';
			#end
			Difficulty.list = ['Easy', 'Normal', 'Hard'];

			var songLowercase:String = Paths.formatToSongPath(SONG_NAME);
			var poop:String = Highscore.formatSong(songLowercase, 1);
			Song.loadFromJson(poop, songLowercase);

			PlayState.isStoryMode = false;
			PlayState.storyDifficulty = 1;
			PlayState.storyWeek = 0;

			LoadingState.prepareToSong();
			LoadingState.loadAndSwitchState(new PlayState());
		}
		catch (e:haxe.Exception)
		{
			trace('[CustomMenu] could not load the "$SONG_NAME" song: ${e.message}');
			opening = false;
			MusicBeatState.switchState(new MainMenuState());
			return;
		}

		opening = false;
	}

	/**
	 * Something asked for the base FreeplayState.
	 * - coming from the menu song (the player left the menu)  -> main menu
	 * - coming from any other song (ended / game over / exit) -> back to the custom menu
	 */
	public static function redirectFreeplay():Void
	{
		if (isMenuSong())
			MusicBeatState.switchState(new MainMenuState());
		else
			open();
	}
}
