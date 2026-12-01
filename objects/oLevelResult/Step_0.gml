--drawTimer;
if (drawTimer <= 0)
{
	draw = true;
	alpha = Approach(alpha, 1, 0.05);
}
