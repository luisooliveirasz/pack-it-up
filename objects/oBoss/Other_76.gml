if (event_data[? "message"] == "flaag")
{
	flag3 = true;
}
else if (event_data[? "message"] == "shake")
{
	ScreenShake(5, 10);
	audio_play_sound(sfx_boss_point, 0, false);
}
else if (event_data[? "message"] == "blah")
{
	audio_play_sound(sfx_box_getup, 0, false);
}