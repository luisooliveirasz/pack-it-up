// Partida sem checkpoint depois da introdução (reinício pelo menu de pausa):
// nasce no ponto inicial. Aqui todas as instâncias da sala já existem.
if (global.initialCutsceneFinished && global.run.checkpointX == -1 && instance_exists(oStartPoint))
{
	global.run.checkpointX = oStartPoint.x;
	global.run.checkpointY = oStartPoint.y;
	x = global.run.checkpointX;
	y = global.run.checkpointY;
}
