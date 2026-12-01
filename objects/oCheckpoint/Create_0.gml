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

// "point" é definido por instância na sala. Aqui só se testa noone, porque
// o oPoint escolhido pode ainda não ter sido criado.
if (point == noone)
{
	show_debug_message("Aviso: oCheckpoint " + stringId + " sem a variável 'point'; usando a própria posição.");
}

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
	
	var respawn = (point == noone) ? id : point;
	global.run.checkpointX = respawn.x;
	global.run.checkpointY = respawn.y;
	global.run.activatedCheckpoints[$ string(id)] = true;
	
	audio_play_sound(sfx_scenario_checkpoint_activate, 0, false);
}

JuiceScaleCreate();

uIntensity = shader_get_uniform(shFlash, "uIntensity");
flash = 0;