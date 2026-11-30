saved = false;

stringId = string(id);

if (!variable_struct_exists(global.checkPoints, stringId))
{
	global.checkPoints[$ stringId] = false;
}
else
{
	if (global.checkPoints[$ stringId])
	{
		saved = true;
	}
}

arrowX = x;
arrowY = y;

waveVelocity = pi * 0.01;
waveAmplitude = 3;
waveValue = 0;

Save = function()
{
	if (saved || global.checkPoints[$ string(id)])
	{
		return;
	}
	
	saved = true;
	instance_create_depth(arrowX, arrowY - 9, depth - 1, oCheckpointArrowAnimation);
	
	xScale = 1.4;
	yScale = 0.6;
	flash = 1;
	
	global.playerCheckpointX = point.x;
	global.playerCheckpointY = point.y;
	global.checkPoints[$ string(id)] = true;
	
	audio_play_sound(sfx_scenario_checkpoint_activate, 0, false);
}

JuiceScaleCreate();

uIntensity = shader_get_uniform(shFlash, "uIntensity");
flash = 0;