//if (room == rLevel && !instance_exists(oTransition) && global.initialCutsceneFinished && !instance_exists(oPauseMenu))
//{
//	// Game pause
//	if (input_check_pressed("pause"))
//	{
//		if (!global.gamePaused)
//		{
//			global.gamePaused = true;
//			with (all)
//			{
//				gamePausedImageSpeed = image_speed;
//				image_speed = 0;
//			}
//			instance_create_depth(0, 0, 0, oPauseMenu);
//		}
//	}
//}

if (instance_exists(oLevelController) && !instance_exists(oTransition) && global.initialCutsceneFinished && !instance_exists(oPauseMenu))
{
	// Game pause
	if (input_check_pressed("pause"))
	{
		if (!global.gamePaused)
		{
			global.gamePaused = true;
			instance_create_depth(0, 0, 0, oPauseMenu);
		}
	}
}