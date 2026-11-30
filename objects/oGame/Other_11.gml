var position = audio_sound_get_track_position(gameplayMusic);

if (audio_is_playing(gameplayMusic))
{
	audio_stop_sound(gameplayMusic);
}

gameplayMusic = audio_play_sound_on(oGame.lowPassEmitter, mGameplay, true, 100);
audio_sound_loop_start(gameplayMusic, introLength);
audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
audio_sound_loop(gameplayMusic, true);
audio_sound_set_track_position(gameplayMusic, position);
audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);
