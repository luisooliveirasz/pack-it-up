if (stateMachine.state == PLAYER_STATE.FREE)
{
	keyJump = input_check("jump");
	keyJumpPressed = input_check_pressed("jump");
}
else
{
	keyJump = false;
	keyJumpPressed = false;
}

onGround = place_meeting(x, y + 1, pSolid);

if (!global.gamePaused && !instance_exists(oPauseMenu))
{
	stateMachine.Update();
}

if (flash > 0)
{
	flash = Approach(flash, 0, 1 / 10);
}

if (stateMachine.state != PLAYER_STATE.FREE)
{
	if (audio_is_playing(sfx_box_wallslide_01))
	{
		audio_stop_sound(sfx_box_wallslide_01);
	}
}
