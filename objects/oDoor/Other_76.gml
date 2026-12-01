if (event_data[? "message"] = "sound1")
{
	audio_play_sound(sfx_character_spawn_A, 0, false);
}
else if (event_data[? "message"] = "sound2")
{
	audio_play_sound(sfx_character_spawn_B, 0, false);
}
else if (event_data[? "message"] = "sound3")
{
	audio_play_sound(sfx_character_spawn_C, 0, false);
	if (instance_exists(oPlayer))
	{
		oPlayer.setup = true;
	}
	ScreenShake(10, 20);
	with (oGame)
	{
		StartGameplayMusic();
	}
}