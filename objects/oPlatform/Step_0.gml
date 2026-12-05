if (IsWorldPaused())
{
	exit;
}

if (!blocked && instance_exists(oPlayer))
{
	if (y - 1 == oPlayer.y)
	{
		oPlayer.y--;
	}
	else if (y < oPlayer.y)
	{
		sprite_index = -1;
	}
	else
	{
		sprite_index = sPlatform;
		blocked = true;
	}
}