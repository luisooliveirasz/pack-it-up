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

/// Verdadeiro enquanto o jogo está pausado, inclusive no fade do menu de pausa
/// (o menu só some depois de despausar). Use em todo objeto com lógica de jogo.
function IsWorldPaused()
{
	return global.gamePaused || instance_exists(oPauseMenu);
}

/// Congela o mundo na pausa: guarda e zera o image_speed e os alarmes pendentes das
/// instâncias de jogo. Cada instância guarda o próprio estado, que WorldThaw devolve.
/// Ficam de fora as instâncias que precisam continuar rodando durante a pausa.
function WorldFreeze()
{
	with (all)
	{
		if (object_index == oGame || object_index == oPauseMenu || object_index == oTransition || object_index == oCamera)
		{
			continue;
		}

		var _savedAlarms = undefined;
		for (var i = 0; i < 12; ++i)
		{
			if (alarm[i] > 0)
			{
				if (_savedAlarms == undefined)
				{
					_savedAlarms = array_create(12, -1);
				}
				_savedAlarms[i] = alarm[i];
				alarm[i] = -1;
			}
		}

		if (image_speed != 0 || _savedAlarms != undefined)
		{
			worldFreezeState = { imageSpeed: image_speed, alarms: _savedAlarms };
			image_speed = 0;
		}
	}
}

/// Devolve o image_speed e os alarmes que WorldFreeze guardou
function WorldThaw()
{
	with (all)
	{
		if (!variable_instance_exists(id, "worldFreezeState") || !is_struct(worldFreezeState))
		{
			continue;
		}

		image_speed = worldFreezeState.imageSpeed;

		if (worldFreezeState.alarms != undefined)
		{
			for (var i = 0; i < 12; ++i)
			{
				if (worldFreezeState.alarms[i] > 0 && alarm[i] < 0)
				{
					alarm[i] = worldFreezeState.alarms[i];
				}
			}
		}

		worldFreezeState = undefined;
	}
}

function GameRestart()
{
	global.gamePaused = false;
	global.speedrunTimerPaused = false;
	global.restarted = false;

	RunReset();
	global.initialCutsceneFinished = false;
	
	global.titleAnim = false;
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