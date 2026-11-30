function ScreenShake(_magnitude, _time)
{
	with (oCamera)
	{
		if (_magnitude > shakeRemain)
		{
			shakeMagnitude = _magnitude;
			shakeRemain = _magnitude;
			shakeTime = _time;
		}
	}
}