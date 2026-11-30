if (!global.initialCutsceneFinished && event_data[? "message"] == "spawnGO")
{
	instance_create_depth(x, bbox_top - 20, depth - 1, oGO);
	global.speedrunTimerPaused = false;
}

if (event_data[? "message"] == "spawnGO")
{
	global.speedrunTimerPaused = false;
}

if (stateMachine.state != PLAYER_STATE.FREE)
{
	exit;
}

if ((!global.gamePaused && !instance_exists(oPauseMenu)) && event_data[? "message"] = "footstep")
{
	PlayRandomSound(sfx_box_walk_01, sfx_box_walk_02, sfx_box_walk_03);
	CreateDust(vfx_puff);
}