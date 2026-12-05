//if (room == rLevel && !instance_exists(oTransition) && global.initialCutsceneFinished && !instance_exists(oPauseMenu))
//{
//	// Game pause
//	if (input_check_pressed("pause"))
//	{
//		if (!global.gamePaused)
//		{
//			global.gamePaused = true;
//			with (all)
//			{
//				gamePausedImageSpeed = image_speed;
//				image_speed = 0;
//			}
//			instance_create_depth(0, 0, 0, oPauseMenu);
//		}
//	}
//}

// O grupo de música carrega de forma assíncrona: aplica o volume quando ficar pronto
if (!musicGroupLoaded && audio_group_is_loaded(audiogroup_music))
{
	musicGroupLoaded = true;
	AudioApplyVolumes();
}

if (instance_exists(oLevelController) && !instance_exists(oTransition) && global.initialCutsceneFinished && !instance_exists(oPauseMenu))
{
	// Game pause
	if (input_check_pressed("pause"))
	{
		if (!global.gamePaused)
		{
			global.gamePaused = true;
			// Depth abaixo do dos balões de fala (-9999), para o filtro escuro cobrir tudo
			instance_create_depth(0, 0, -10000, oPauseMenu);
		}
	}
}

// Debug de imortalidade: só funciona ao rodar o jogo pela IDE
//   I -> liga/desliga (os espinhos deixam de matar o jogador)
if (GM_build_type == "run" && keyboard_check_pressed(ord("I")))
{
	debugImmortal = !debugImmortal;
	show_debug_message("Debug: imortalidade " + (debugImmortal ? "ligada" : "desligada"));
}

// Debug para adiantar o jogador na fase: só funciona ao rodar o jogo pela IDE
//   T       -> leva o jogador até o cursor do mouse
//   Page Up -> leva o jogador ao próximo checkpoint acima e o salva
if (GM_build_type == "run" && !IsWorldPaused()
	&& !instance_exists(oTransition) && instance_exists(oPlayer)
	&& oPlayer.stateMachine.state == PLAYER_STATE.FREE)
{
	var _checkpoint = noone;
	var _targetX = 0;
	var _targetY = 0;
	var _teleport = false;

	if (keyboard_check_pressed(ord("T")))
	{
		_targetX = mouse_x;
		_targetY = mouse_y;
		_teleport = true;
	}
	else if (keyboard_check_pressed(vk_pageup))
	{
		// Entre os checkpoints não salvos acima do jogador, pega o mais próximo (a fase sobe)
		var _playerY = oPlayer.y;
		var _bestY = -infinity;
		with (oCheckpoint)
		{
			if (!saved && y < _playerY && y > _bestY)
			{
				_bestY = y;
				_checkpoint = id;
			}
		}

		if (_checkpoint != noone)
		{
			var _respawn = (_checkpoint.point == noone) ? _checkpoint : _checkpoint.point;
			_targetX = _respawn.x;
			_targetY = _respawn.y;
			_teleport = true;
		}
		else
		{
			show_debug_message("Debug: nenhum checkpoint não salvo acima do jogador.");
		}
	}

	if (_teleport)
	{
		with (oPlayer)
		{
			if (place_meeting(_targetX, _targetY, pSolid))
			{
				show_debug_message("Debug: destino dentro de uma parede; teleporte cancelado.");
			}
			else
			{
				x = _targetX;
				y = _targetY;
				xSpeed = 0;
				ySpeed = 0;
				forceMoveXTimer = 0;
				jumpRememberTimer = 0;

				if (_checkpoint != noone)
				{
					_checkpoint.Save();
				}
			}
		}
	}
}