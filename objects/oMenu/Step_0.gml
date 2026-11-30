if (menuControl)
{
	MenuUpdate(menu);
}

if (started)
{
	if (musicIntensity <= 0)
	{
		show_debug_message("thameuszin")
		instance_destroy();
	}
	musicIntensity = Approach(musicIntensity, 0, 0.05);
	audio_sound_gain(menuMusic, musicIntensity * global.gameData.audio.master * global.gameData.audio.music, 0);
}

if (oTitle.acValue >= 1)
{
	alpha = min(alpha + 0.1, 1);
	if (alpha >= 1)
	{
		menuControl = true;
	}
}

MenuSetAlpha(menu, alpha);

if (menuMusic == -1 && audio_group_is_loaded(audiogroup_music))
{
	menuMusic = audio_play_sound(mMenu, 100, true);
	audio_sound_loop_start(menuMusic, 18.016);
	audio_sound_loop_end(menuMusic, audio_sound_length(menuMusic));
	audio_sound_loop(menuMusic, true);
}