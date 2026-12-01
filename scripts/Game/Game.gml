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

	RunReset();
	global.initialCutsceneFinished = false;
	
	global.titleAnim = false;
	
	audio_sound_gain(oGame.gameplayMusicAsset, global.gameData.audio.master * global.gameData.audio.music, 0);
}

/// Conclui a fase atual: mostra o resultado e segue para a próxima sala.
function FlowCompleteLevel()
{
	// Copiado antes do GameRestart, que zera os dados da partida
	var result =
	{
		time: oHUD.GetSpeedrunTimer(),
		deaths: global.run.deaths,
		papers: global.run.paperCount
	};

	RoomTransition(oLevelController.nextRoom, LEVEL_RESULT_DURATION);
	// Depth menor que o da transição, para o texto ficar por cima dela
	instance_create_depth(0, 0, -1, oLevelResult, { result: result });
	GameRestart();
}

function GameFreeze(_frames)
{
	var t = current_time + ((_frames / 60) * 1000);
	while (current_time <= t)
	{
		// Idle loop
	}
}