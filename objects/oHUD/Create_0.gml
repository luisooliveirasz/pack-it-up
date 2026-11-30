ZerosFill = function(str, num)
{
	// Convert to string
	str = string(str);
	
	while (string_length(str) < num)
	{
		str = string_insert("0", str, 1);
	}
	
	return str;
}

global.record = "";
global.deathsrecord = 0;
global.papersrecord = 0;

SpeedrunTimerReset = function()
{
	global.speedrunTimerFrames = 0;
	global.speedrunTimerSeconds = 0;
	global.speedrunTimerMinutes = 0;
}

SpeedrunTimerSetScale = function(xscale, yscale)
{
	with (oGame)
	{
		speedrunTimerXScale = xscale;
		speedrunTimerYScale = yscale;
	}
}

GetSpeedrunTimer = function()
{
	var minutes = ZerosFill(global.speedrunTimerMinutes, 2);
	var seconds = ZerosFill(global.speedrunTimerSeconds, 2);
	var frames = ZerosFill(global.speedrunTimerFrames, 2);
	return minutes + ":" + seconds + ":" + frames;
}

JuiceScaleCreate();
head = {};
with (head)
{
	JuiceScaleCreate();
}