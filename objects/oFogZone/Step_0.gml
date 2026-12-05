if (IsWorldPaused())
{
	exit;
}

if (!collided)
{
	if (instance_exists(oPlayer))
	{
		if (oPlayer.stateMachine.state == PLAYER_STATE.FREE)
		{
			collided = place_meeting(x, y, oPlayer);
			if (collided)
			{
				audio_play_sound(sfx_scenario_checkpoint_room, 0, false);
			}
		}
	}
}
else
{
	alpha -= 1 / 20;
	if (alpha <= 0)
	{
		instance_destroy();
	}
}