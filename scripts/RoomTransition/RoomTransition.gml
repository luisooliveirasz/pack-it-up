function RoomTransition(_roomTarget, _sleepTimer = 0)
{
	return instance_create_depth(0, 0, 0, oTransition,
	{
		roomTarget: _roomTarget,
		sleepTimer: _sleepTimer
	});
}