audio_group_set_gain(audiogroup_music, global.gameData.audio.music * global.gameData.audio.master, 0);
audio_group_set_gain(audiogroup_default, global.gameData.audio.sfx * global.gameData.audio.master, 0);

if (instance_exists(oLevelController) && global.restarted)
{
	global.speedrunTimerPaused = true;
}