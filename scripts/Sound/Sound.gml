function PlayRandomSound()
{
	var sound = argument[irandom(argument_count - 1)];
	audio_play_sound(sound, 0, false);
}