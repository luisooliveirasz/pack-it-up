if (IsWorldPaused())
{
	exit;
}

waveValue += waveVelocity;
waveValue %= 2 * pi;

arrowY = y - sprite_height - 3 + (sin(waveValue) * waveAmplitude);

JuiceScaleUpdate();

if (flash > 0)
{
	flash = max(0, flash - (1 / 10));
}