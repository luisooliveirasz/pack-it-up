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
		timerMinutes: 0,
		checkpointX: -1,
		checkpointY: -1,
		activatedCheckpoints: {}
	};
}

function GameRestart()
{
	global.gamePaused = false;
	global.speedrunTimerPaused = false;
	global.restarted = false;

	global.speedrunTimerAlpha = 0.0;
	global.speedrunTimerXScale = 1.0;
	global.speedrunTimerYScale = 1.0;
	global.speedrunTimerVisible = false;

	RunReset();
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