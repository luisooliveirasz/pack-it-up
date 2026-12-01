if (array_contains(global.run.collectedPaperIds, id))
{
	instance_destroy();
	exit;
}