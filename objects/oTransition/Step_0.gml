if (!roomChanged)
{
	progress = min(1, progress + progressSpeed);
	if (progress >= 1)
	{
		if (sleepTimer > 0)
		{
			--sleepTimer;
		}
		else
		{
			room_goto(roomTarget);
			roomChanged = true;
			OnTransition();
		}
	}
}
else
{
	progress = max(0, progress - progressSpeed);
	if (progress <= 0)
	{
		instance_destroy();
	}
}