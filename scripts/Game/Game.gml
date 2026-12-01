/// Recria os dados de uma partida com os valores iniciais.
function RunReset()
{
	global.run =
	{
		paperCount: 0,
		collectedPaperIds: array_create(0),
		deaths: 0,
		timerFrames: 0,
		timerSeconds: 0,
		timerMinutes: 0
	};
}

function GameRestart()
{
	global.gamePaused = false;
	global.speedrunTimerPaused = false;
	global.run.timerFrames = 0;
	global.run.timerSeconds = 0;
	global.run.timerMinutes = 0;
	global.restarted = false;

	global.speedrunTimerAlpha = 0.0;
	global.speedrunTimerXScale = 1.0;
	global.speedrunTimerYScale = 1.0;
	global.speedrunTimerVisible = false;

	global.playerCheckpointX = -1;
	global.playerCheckpointY = -1;
	
	global.run.deaths = 0;
	global.run.collectedPaperIds = array_create(0);

	global.checkPoints = {};
	global.run.paperCount = 0;
	global.initialCutsceneFinished = false;
	
	global.titleAnim = false;
	
	audio_sound_gain(mGameplay, global.gameData.audio.master * global.gameData.audio.music, 0);
}

function GameFreeze(_frames)
{
	var t = current_time + ((_frames / 60) * 1000);
	while (current_time <= t)
	{
		// Idle loop
	}
}