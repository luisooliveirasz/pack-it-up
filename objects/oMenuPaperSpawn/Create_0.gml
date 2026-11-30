alarm[0] = 120;

points = array_create(0);

for (var i = 0; i < instance_number(oPoint); i++)
{
	array_push(points, instance_find(oPoint, i));
}