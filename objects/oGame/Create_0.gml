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
global.speedrunTimerFrames = 0;
global.speedrunTimerSeconds = 0;
global.speedrunTimerMinutes = 0;
global.checkpointSpeedrunTimerFrames = 0;
global.checkpointSpeedrunTimerSeconds = 0;
global.checkpointSpeedrunTimerMinutes = 0;
global.checkpointDeaths = 0;
global.checkpointPapersCollected = 0;
global.checkpointPapersCollectedArray = array_create(0);

global.speedrunTimerAlpha = 0.0;
global.restarted = false;
global.titleAnim = true;
global.deaths = 0;
global.speedrunTimerXScale = 1.0;
global.speedrunTimerYScale = 1.0;
global.speedrunTimerVisible = false;

global.playerCheckpointX = -1;
global.playerCheckpointY = -1;

global.checkPoints = {};

global.initialCutsceneFinished = false;

global.papersCollected = 0;

global.gameFont = font_add_sprite_ext(sFont, " ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789$￠€£¥¤+-*/÷=%‰\"'#@&_(),.;:¿?¡!\|{}<>[]§¶µ`^~©®™", true, 1);

// Low pass effect
lowPassEmitter = audio_emitter_create();
lowPassBus = audio_bus_create();

audio_emitter_bus(lowPassEmitter, lowPassBus);

// Low-pass effect
var lpEffect = audio_effect_create(AudioEffectType.LPF2);
lpEffect.cutoff = 750;
lowPassBus.effects[0] = lpEffect;

introLength = 6.076;
loopLength = 66.84;
gameplayMusic = -1;

StartGameplayMusic = function()
{
	gameplayMusic = audio_play_sound(mGameplay, true, 100);
	audio_sound_loop_start(gameplayMusic, introLength);
	audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
	audio_sound_loop(gameplayMusic, true);
	audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);
}

ApplyMusicLowPass = function()
{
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
}

RemoveMusicLowPass = function()
{
	var position = audio_sound_get_track_position(gameplayMusic);

	if (audio_is_playing(gameplayMusic))
	{
		audio_stop_sound(gameplayMusic);
	}

	gameplayMusic = audio_play_sound(mGameplay, true, 100);
	audio_sound_loop_start(gameplayMusic, introLength);
	audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
	audio_sound_loop(gameplayMusic, true);
	audio_sound_set_track_position(gameplayMusic, position);
	audio_sound_gain(gameplayMusic, global.gameData.audio.master * global.gameData.audio.music, 0);
}

papersCollected = array_create(0);