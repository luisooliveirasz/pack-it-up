gameplayMusic = audio_play_sound(mGameplay, true, 100);
audio_sound_loop_start(gameplayMusic, introLength);
audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
audio_sound_loop(gameplayMusic, true);
audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);