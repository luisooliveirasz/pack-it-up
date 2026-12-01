image_angle += 0.5;

siner += 1;
siner %= 360;

xBuff = dsin(siner) * 15;
//yBuff = dsin(siner) * 15;

if (y > room_height + 32)
{
	instance_destroy();
}