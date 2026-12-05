if (IsWorldPaused())
{
	exit;
}

// Scale effect
var _onGround = place_meeting(x, y + 1, pSolid);

if (_onGround && !onGround)
{
	xScale = 1.2;
	yScale = 0.8;
}