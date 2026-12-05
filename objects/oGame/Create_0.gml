display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);
surface_depth_disable(true);
surface_resize(application_surface, 960, 540);
audio_group_load(audiogroup_music);
//GameSetFullscreen(true);
AudioApplyVolumes();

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
// O volume do usuário fica só no grupo de áudio (AudioApplyVolumes). O ganho da
// instância é o fade (0 a 1) vezes a mixagem fixa MUSIC_GAMEPLAY_MIX.
gameplayMusicAsset = -1;
gameplayMusicLoopStart = 0;
gameplayMusic = -1;
gameplayMusicFade = 1;

// Filtro "abafado" da música da fase. Dois pedidos independentes o controlam (a zona da
// câmera e o menu de pausa): o filtro fica ligado enquanto qualquer um deles estiver ligado.
musicMuffled = false;
musicMuffledByZone = false;
musicMuffledByPause = false;

// O grupo de música carrega de forma assíncrona; o Step aplica o volume quando ele ficar pronto
musicGroupLoaded = false;

// Toca a música da fase (no emissor com filtro, se pedido) e configura o loop.
// _position < 0 começa do início.
PlayGameplayMusic = function(_filtered, _position)
{
	if (_filtered)
	{
		gameplayMusic = audio_play_sound_on(lowPassEmitter, gameplayMusicAsset, true, 100);
	}
	else
	{
		gameplayMusic = audio_play_sound(gameplayMusicAsset, 100, true);
	}

	audio_sound_loop_start(gameplayMusic, gameplayMusicLoopStart);
	audio_sound_loop_end(gameplayMusic, audio_sound_length(gameplayMusic));
	audio_sound_loop(gameplayMusic, true);
	if (_position >= 0)
	{
		audio_sound_set_track_position(gameplayMusic, _position);
	}
	audio_sound_gain(gameplayMusic, gameplayMusicFade * MUSIC_GAMEPLAY_MIX, 0);
}

StartGameplayMusic = function()
{
	if (!instance_exists(oLevelController))
	{
		show_debug_message("Aviso: sala sem oLevelController; música da fase não iniciada.");
		return;
	}

	gameplayMusicAsset = oLevelController.music;
	gameplayMusicLoopStart = oLevelController.musicLoopStart;
	gameplayMusicFade = 1;
	// A música sempre começa sem filtro; a câmera liga de novo ao entrar numa zona abafada
	musicMuffled = false;
	musicMuffledByZone = false;
	musicMuffledByPause = false;

	PlayGameplayMusic(false, -1);
}

// Troca a instância tocando, preservando a posição da faixa
SwapGameplayMusic = function(_filtered)
{
	// Sem música tocando (parada pelo final ou pela saída), não há o que trocar
	if (gameplayMusicAsset == -1 || !audio_is_playing(gameplayMusic))
	{
		return;
	}

	var position = audio_sound_get_track_position(gameplayMusic);

	if (audio_is_playing(gameplayMusic))
	{
		audio_stop_sound(gameplayMusic);
	}

	PlayGameplayMusic(_filtered, position);
}

UpdateMusicMuffle = function()
{
	var wanted = musicMuffledByZone || musicMuffledByPause;

	if (wanted == musicMuffled)
	{
		return;
	}

	musicMuffled = wanted;
	SwapGameplayMusic(wanted);
}

SetMusicMuffledByZone = function(_muffled)
{
	musicMuffledByZone = _muffled;
	UpdateMusicMuffle();
}

SetMusicMuffledByPause = function(_muffled)
{
	musicMuffledByPause = _muffled;
	UpdateMusicMuffle();
}

// Fade da música da fase (1 = normal, 0 = parada). Atua só na instância tocando,
// sem alterar o ganho do asset.
SetGameplayMusicFade = function(_fade)
{
	gameplayMusicFade = _fade;

	if (_fade <= 0)
	{
		StopGameplayMusic();
		return;
	}

	if (audio_is_playing(gameplayMusic))
	{
		audio_sound_gain(gameplayMusic, _fade * MUSIC_GAMEPLAY_MIX, 0);
	}
}

StopGameplayMusic = function()
{
	if (gameplayMusicAsset != -1)
	{
		audio_stop_sound(gameplayMusicAsset);
	}
}

// Debug (só vale ao rodar pela IDE): jogador imortal. Alterna com a tecla I.
debugImmortal = false;
