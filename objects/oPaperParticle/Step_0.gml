if (IsWorldPaused())
{
	exit;
}

ySpeed += 0.375;
image_alpha -= 0.01;
if (image_alpha <= 0)
{
	instance_destroy();
}

x += xSpeed;
y += ySpeed;