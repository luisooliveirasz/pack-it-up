time = 180;
timer = time;

CreatePaper = function()
{
	var posX = random_range(32, room_width - 32);
	var posY = -32;
	
	instance_create_depth(posX, posY, depth + irandom_range(-10, 10), oMenuPaper)
}