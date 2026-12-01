if (instance_exists(target))
{
	with (target)
	{
		var newZone = instance_place(x, y, oCameraZone);
		if (instance_exists(newZone) && newZone != other.zone && global.initialCutsceneFinished)
		{
			if (newZone.muffleMusic)
			{
				with (oGame)
				{
					ApplyMusicLowPass();
				}
			}
			else
			{
				with (oGame)
				{
					RemoveMusicLowPass();
				}
			}
		}
		// Fora de todas as zonas, a câmera mantém a última zona válida
		if (instance_exists(newZone))
		{
			other.zone = newZone;
		}
	}
	
	if (target.stateMachine.state == PLAYER_STATE.FREE || target.stateMachine.state == PLAYER_STATE.SPAWN)
	{
		if (instance_exists(zone))
		{
			xTo = (zone.bbox_left + zone.bbox_right) * 0.5;
		}
		yTo = target.y - 50;
	}
}

if (!global.gamePaused && !instance_exists(oPauseMenu))
{
	x += (xTo - x) / 12;
	y += (yTo - y) / 12;
}

var shakeX = random_range(-shakeRemain, shakeRemain);
var shakeY = random_range(-shakeRemain, shakeRemain);
		
if (shakeTime > 0)
{
	shakeRemain = max(0, shakeRemain - ((1.0 / shakeTime) * shakeMagnitude));
}

x = clamp(x, CAMERA_WIDTH * 0.5, room_width - (CAMERA_WIDTH * 0.5));
y = clamp(y, CAMERA_HEIGHT * 0.5, room_height - (CAMERA_HEIGHT * 0.5));

x += shakeX;
y += shakeY;

camera_set_view_pos(view_camera[0], x - (CAMERA_WIDTH * 0.5), y - (CAMERA_HEIGHT * 0.5));
