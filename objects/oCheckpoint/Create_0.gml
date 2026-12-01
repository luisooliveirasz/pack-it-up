saved = false;

stringId = string(id);

if (!variable_struct_exists(global.run.activatedCheckpoints, stringId))
{
	global.run.activatedCheckpoints[$ stringId] = false;
}
else
{
	if (global.run.activatedCheckpoints[$ stringId])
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
	if (saved || global.run.activatedCheckpoints[$ string(id)])
	{
		return;
	}
	
	saved = true;
	instance_create_depth(arrowX, arrowY - 9, depth - 1, oCheckpointArrowAnimation);
	
	xScale = 1.4;
	yScale = 0.6;
	flash = 1;
	
	global.run.checkpointX = point.x;
	global.run.checkpointY = point.y;
	global.run.activatedCheckpoints[$ string(id)] = true;
	
	audio_play_sound(sfx_scenario_checkpoint_activate, 0, false);
}

JuiceScaleCreate();

uIntensity = shader_get_uniform(shFlash, "uIntensity");
flash = 0;