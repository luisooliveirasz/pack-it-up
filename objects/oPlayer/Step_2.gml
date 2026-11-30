if (global.gamePaused || instance_exists(oPauseMenu))
{
	exit;
}

var speedSign;
	
var xCollision = collidable ? instance_place(x + xSpeed, y, pSolid) : noone;
	
if (xCollision != noone)
{
	xCollisionCallback(-sign(xSpeed), xCollision);
	x = xSpeed > 0 ? xCollision.bbox_left + (x - bbox_right) : xCollision.bbox_right + (x - bbox_left);
	xSpeed = 0;
}

x += xSpeed;
	
var yCollision = collidable ? instance_place(x, y + ySpeed, pSolid) : noone;
	
if (yCollision != noone)
{
	yCollisionCallback(-sign(ySpeed));
	y = ySpeed > 0 ? yCollision.bbox_top + (y - bbox_bottom) : yCollision.bbox_bottom + (y - bbox_top);
	ySpeed = 0;
}

y += ySpeed;
	
xScaleSpeed = lerp(xScaleSpeed, xScaleValue - xScale, SCALE_CATCHUP_SPEED);
yScaleSpeed = lerp(yScaleSpeed, yScaleValue - yScale, SCALE_CATCHUP_SPEED);

xScale += xScaleSpeed;
yScale += yScaleSpeed;