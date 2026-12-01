global.gameData =
{
	audio:
	{
		master: 0.7,
		music: 1,
		sfx: 1
	},
	graphics:
	{
		fullscreen: false
	}
};

function GameSetVolume(_busName, _volume)
{
	global.gameData.audio[$ _busName] = _volume;
	switch (_busName)
	{
		case "music":
		{
			audio_group_set_gain(audiogroup_music, global.gameData.audio.music * global.gameData.audio.master, 0);
		}
		break;
		
		case "sfx":
		{
			audio_group_set_gain(audiogroup_default, global.gameData.audio.sfx * global.gameData.audio.master, 0);
		}
		break;
		
		case "master":
		{
			audio_group_set_gain(audiogroup_music, global.gameData.audio.music * global.gameData.audio.master, 0);
			audio_group_set_gain(audiogroup_default, global.gameData.audio.sfx * global.gameData.audio.master, 0);
		}
		break;
	}
}

function GameGetVolume(_busName)
{
	return global.gameData.audio[$ _busName];
}

function GameSetFullscreen(_fullscreen)
{
	global.gameData.graphics.fullscreen = _fullscreen;
	window_set_fullscreen(_fullscreen);
}

function GameToggleFullscreen()
{
	// Inverte o estado real da janela, que também pode mudar por Alt+Enter
	GameSetFullscreen(!window_get_fullscreen());
}