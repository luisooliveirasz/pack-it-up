if (!global.gamePaused)
{
	if (!global.speedrunTimerPaused)
	{
		global.run.timerFrames++;

		if (global.run.timerFrames >= 60)
		{
			global.run.timerFrames = 0;
			global.run.timerSeconds++;
		}

		if (global.run.timerSeconds >= 60)
		{
			global.run.timerSeconds = 0;
			global.run.timerMinutes++;
		}
	}
}

JuiceScaleUpdate();
with (head)
{
	JuiceScaleUpdate();
}