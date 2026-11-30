image_angle += abs(ySpeed);
y += ySpeed;
x += xSpeed;
xSpeed = Approach(xSpeed, 0, 0.05);
ySpeed += 0.25;