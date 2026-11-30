if (timer <= 0)
{
	if (acValue >= 1)
	{
		sprite_set_offset(sprite_index, sprite_xoffset, sprite_height * 0.5);
		newOffset = true;
		
		bonusSineVelocity = Approach(bonusSineVelocity, pi * 0.0045, pi * 0.000125);
		bonusSineValue += bonusSineVelocity;
		bonusSineValue %= 2 * pi;
		bonusAngle = sin(bonusSineValue) * 2.5;
	}
	
	JuiceScaleUpdate();

	acValue += (1 / (acTime * 60));
	yDistance = animcurve_channel_evaluate(acChannel, acValue) * -100;
	angle = lerp(angle, 0, 0.15);
}
else
{
	--timer;
}