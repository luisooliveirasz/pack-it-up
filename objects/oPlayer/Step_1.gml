// Scale effect
if (stateMachine.state != PLAYER_STATE.FREE)
{
	exit;
}

var _onGround = place_meeting(x, y + 1, pSolid);

if (_onGround && !onGround)
{
	xScale = 1.2;
	yScale = 0.8;
	
	PlayRandomSound(sfx_box_landing_01, sfx_box_landing_02, sfx_box_landing_03);
	CreateDust(vfx_landing);
}