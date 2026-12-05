if (pauseBackground != -1)
{
	sprite_delete(pauseBackground);
}
// Volta ao filtro que a zona da câmera pede, e não a sempre sem filtro
with (oGame) { SetMusicMuffledByPause(false); }
WorldThaw();