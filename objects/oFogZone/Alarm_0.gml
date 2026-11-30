if (variable_struct_exists(global.checkPoints, checkpoint.stringId))
{
	if (global.checkPoints[$ checkpoint.stringId])
	{
		instance_destroy();
	}
}