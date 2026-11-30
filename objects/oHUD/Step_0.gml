if (!global.gamePaused)
{
	if (!global.speedrunTimerPaused)
	{
		global.speedrunTimerFrames++;

		if (global.speedrunTimerFrames >= 60)
		{
			global.speedrunTimerFrames = 0;
			global.speedrunTimerSeconds++;
		}
	
		if (global.speedrunTimerSeconds >= 60)
		{
			global.speedrunTimerSeconds = 0;
			global.speedrunTimerMinutes++;
		}
	}
}

JuiceScaleUpdate();
with (head)
{
	JuiceScaleUpdate();
}