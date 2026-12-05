display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);
surface_depth_disable(true);
surface_resize(application_surface, 960, 540);
audio_group_load(audiogroup_music);
//GameSetFullscreen(true);
audio_group_set_gain(audiogroup_music, global.gameData.audio.music * global.gameData.audio.master, 0);
audio_group_set_gain(audiogroup_default, global.gameData.audio.sfx * global.gameData.audio.master, 0);

room_goto(ROOM_START);

global.gamePaused = false;
global.speedrunTimerPaused = true;
global.restarted = false;
global.titleAnim = true;

global.initialCutsceneFinished = false;

RunReset();

global.gameFont = font_add_sprite_ext(sFont, " ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789$￠€£¥¤+-*/÷=%‰\"'#@&_(),.;:¿?¡!\|{}<>[]§¶µ`^~©®™", true, 1);

// Low pass effect
lowPassEmitter = audio_emitter_create();
lowPassBus = audio_bus_create();

audio_emitter_bus(lowPassEmitter, lowPassBus);

// Low-pass effect
var lpEffect = audio_effect_create(AudioEffectType.LPF2);
lpEffect.cutoff = 750;
lowPassBus.effects[0] = lpEffect;

// Música da fase atual. Fica guardada aqui porque o oGame é persistente e o
// oLevelController deixa de existir na troca de sala.
gameplayMusicAsset = -1;
gameplayMusicLoopStart = 0;
gameplayMusic = -1;

StartGameplayMusic = function()
{
	if (!instance_exists(oLevelController))
	{
		show_debug_message("Aviso: sala sem oLevelController; música da fase não iniciada.");
		return;
	}

	gameplayMusicAsset = oLevelController.music;
	gameplayMusicLoopStart = oLevelController.musicLoopStart;

	gameplayMusic = audio_play_sound(gameplayMusicAsset, true, 100);
	audio_sound_loop_start(gameplayMusic, gameplayMusicLoopStart);
	audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
	audio_sound_loop(gameplayMusic, true);
	audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);
}

ApplyMusicLowPass = function()
{
	if (gameplayMusicAsset == -1)
	{
		return;
	}

	var position = audio_sound_get_track_position(gameplayMusic);

	if (audio_is_playing(gameplayMusic))
	{
		audio_stop_sound(gameplayMusic);
	}

	gameplayMusic = audio_play_sound_on(oGame.lowPassEmitter, gameplayMusicAsset, true, 100);
	audio_sound_loop_start(gameplayMusic, gameplayMusicLoopStart);
	audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
	audio_sound_loop(gameplayMusic, true);
	audio_sound_set_track_position(gameplayMusic, position);
	audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);
}

RemoveMusicLowPass = function()
{
	if (gameplayMusicAsset == -1)
	{
		return;
	}

	var position = audio_sound_get_track_position(gameplayMusic);

	if (audio_is_playing(gameplayMusic))
	{
		audio_stop_sound(gameplayMusic);
	}

	gameplayMusic = audio_play_sound(gameplayMusicAsset, true, 100);
	audio_sound_loop_start(gameplayMusic, gameplayMusicLoopStart);
	audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
	audio_sound_loop(gameplayMusic, true);
	audio_sound_set_track_position(gameplayMusic, position);
	audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);
}

// Debug (só vale ao rodar pela IDE): jogador imortal. Alterna com a tecla I.
debugImmortal = false;
