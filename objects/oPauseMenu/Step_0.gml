if (!unpaused)
{
	// Durante o Restart o menu continua animando, mas não lê comandos
	if (restarting)
	{
		MenuUpdateAnimations(menu);
	}
	else
	{
		MenuUpdate(menu);
	}

	alpha = Approach(alpha, 1, 0.1);

	if (!restarting && input_check_pressed("pause"))
	{
		Unpause();
	}
}
else
{
	alpha = Approach(alpha, 0, 0.1);
	
	if (alpha <= 0.01)
	{
		instance_destroy();
	}
}

if (audio_is_playing(sfx_box_wallslide_01))
{
	audio_stop_sound(sfx_box_wallslide_01);
}

MenuSetAlpha(menu, alpha);