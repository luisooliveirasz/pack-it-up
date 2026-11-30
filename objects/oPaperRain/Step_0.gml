if (timer > 0)
{
	--timer;
}
else
{
	CreatePaper();
	timer = time;
}