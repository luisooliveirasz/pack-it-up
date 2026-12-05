if (IsWorldPaused())
{
	exit;
}

if (collected)
{
	instance_destroy();
	exit;
}

var siner1 = sin(waveValue);
var siner2 = sin(waveValue * 2);

y = ystart - floorDistance + (siner1 * waveMaxAmplitude);
image_angle = siner2 * 5;

waveValue += waveVelocity;
waveValue %= 2 * pi;