image_speed = 0;

timer1 = 60;
flag1 = false;

flag2 = false;
flag3 = false;

function CreateSpeechBalloon(_x, _y, _text)
{
	var sb = instance_create_depth(_x, _y, -9999, oSpeechBubble);
	sb.text = _text;
	return sb;
}

animate = false;

flag4 = false;
timertimer = 30;
drawTimer = 60;
draw = false;
alpha = 0;