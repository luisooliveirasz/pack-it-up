// Saída genérica: conclui a fase quando o jogador encosta nela.
// Pode ser redimensionada no editor de salas.
if (other.stateMachine.state != PLAYER_STATE.FREE) exit;

audio_stop_sound(oGame.gameplayMusicAsset);
// O som de deslizar na parede é em loop e continuaria tocando sem o jogador
audio_stop_sound(sfx_box_wallslide_01);

// Sem o jogador, nada mais acontece na fase durante o resultado
// (e a saída não dispara de novo)
instance_destroy(other);

FlowCompleteLevel();
