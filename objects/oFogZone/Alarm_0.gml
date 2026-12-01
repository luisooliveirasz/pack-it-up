if (variable_struct_exists(global.run.activatedCheckpoints, checkpoint.stringId))
{
	if (global.run.activatedCheckpoints[$ checkpoint.stringId])
	{
		instance_destroy();
	}
}