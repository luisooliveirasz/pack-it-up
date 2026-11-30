function CutsceneSources(ind)
{
	switch (ind)
	{
		case 0: //First cutscene
		{
			return [
				[CsSetCameraTarget, oArchEnemy],
				[CsWait, 1],
				[CsStopSound, mDefault],
				[CsPlaySound, mArchEnemy, 1, true],
				[CsCreateSpeechBalloon, "Então é isso que te mantém\nlonge de mim?", oArchEnemy, 2.1],
				[CsSetCameraTarget, oPlayer],
				[CsCreateSpeechBalloon, "...", oPlayer, .5],
				[CsCreateSpeechBalloon, "O que você está fazendo aqui?", oPlayer, 1.6],
				[CsSetCameraTarget, oArchEnemy],
				[CsCreateSpeechBalloon, "Você sabe que não tem como\neu desaparecer por completo.", oArchEnemy, 2.7],
				[CsSetCameraTarget, oPlayer],
				[CsCreateSpeechBalloon, "Me devolva, eu preciso disso!!!", oPlayer, 2.4],
				[CsSetCameraTarget, oArchEnemy],
				[CsCreateSpeechBalloon, "Você quer?", oArchEnemy, .8],
				[CsCreateSpeechBalloon, "Vem pegar.", oArchEnemy, .9],
			];
		}
		break;
		
		case 1: //Second cutscene
		{
			return [
				[CsWait, 1],
				[CsSetCameraTarget, oArchEnemy],
				[CsCreateSpeechBalloon, "Parece que as coisas não andam\nmuito bem por aqui.", oArchEnemy, 2.4],
				[CsSetCameraTarget, oPlayer],
				[CsCreateSpeechBalloon, "...", oPlayer, .5],
				[CsSetCameraTarget, oArchEnemy],
				[CsCreateSpeechBalloon, "O que aconteceu?\nEstá com medo?", oArchEnemy, 2.3],
				[CsSetCameraTarget, oPlayer],
				[CsWait, 1],
				[CsCreateSpeechBalloon, "N-Não...", oPlayer, .8],
				[CsSetCameraTarget, oArchEnemy],
				[CsCreateSpeechBalloon, "Certo.", oArchEnemy, .8],
				[CsCreateSpeechBalloon, "Vamos fazer um jogo.", oArchEnemy, 1.2],
				[CsCreateSpeechBalloon, "Você e eu.", oArchEnemy, 1.1],
				[CsCreateSpeechBalloon, "Quer seus remédios de volta,\nnão quer?", oArchEnemy, 2.1],
				[CsSetCameraTarget, oPlayer],
				[CsCreateSpeechBalloon, "Eu não quero participar\ndesse jogo.", oPlayer, 2.1],
				[CsWait, 1],
				[CsSetCameraTarget, oArchEnemy],
				[CsCreateSpeechBalloon, "...", oArchEnemy, .5],
				[CsCreateSpeechBalloon, "Resposta errada.", oArchEnemy, 1.2],
				[CsWait, 1],
				[CsCreateSpeechBalloon, "Você estava buscando formas\nde acabar comigo.", oArchEnemy, 2.1],
				[CsCreateSpeechBalloon, "Mas agora...", oArchEnemy, 1],
				[CsCreateSpeechBalloon, "Chegou a minha vez.", oArchEnemy, 1.3],
			];
		}
		break;
		
		case 2:
		{
			return [
				[CsWait, 2],
				[CsCreateDialog, 0]
			];
		}
		break;
		
		case 3:
		{
			return [
				[CsWait, 3]
			];
		}
		break;
	}
}

function CreateCutscene(ind)
{
	with (instance_create_depth(0, 0, 0, oCutsceneController))
	{
		cutsceneInfo = CutsceneSources(ind);
		return id;
	}
}

function CsStopSound(sndID)
{
	if (audio_is_playing(sndID))
	{
		audio_stop_sound(sndID);
	}
	CsEndScene();
}

function CsPlaySound(sndID, priority, loop)
{
	with (oGame)
	{
		musicGainTarget = 1;
	}
	audio_play_sound(sndID, priority, loop);
	CsEndScene();
}

function CsCreateSpeechBalloon(text, obj, duration)
{
	if (instance_exists(obj))
	{
		if (create)
		{
			sb = instance_create_depth(obj.x, obj.y - obj.sprite_height - 2, -9999, oSpeechBubble);
			sb.text = text;
			sb.duration = duration;
			create = false;
		}
		
		if (!instance_exists(sb))
		{
			CsEndScene();
		}
	}
}

function CsSetCameraTarget(newTarget)
{
	if (instance_exists(newTarget))
	{
		CameraSetTarget(newTarget);
	}
	CsEndScene();
}

function CsCreateDialog(ind)
{
	if (create)
	{
		db = CreateTextBox(ind);
		create = false;
	}
		
	if (!instance_exists(db))
	{
		CsEndScene();
	}
}

///@param seconds
function CsWait(seconds)
{
	timer++;
	
	if (timer >= seconds * room_speed)
	{
		CsEndScene();
		timer = 0;
	}
}

///@param obj
///@param image_xscale
function CsSetObjXScale(obj, xscale)
{
	if (instance_exists(obj))
	{
		obj.facing = xscale;
	}
	CsEndScene();
}

///@param obj
///@param image_speed
function CsSetObjImageSpeed(obj, _image_speed)
{
	if (instance_exists(obj))
	{
		obj.image_speed = _image_speed;
	}
	CsEndScene();
}

///@param obj
///@param sprite
function CsSetObjSprite(obj, sprite)
{
	if (instance_exists(obj))
	{
		obj.sprite_index = sprite;
	}
	CsEndScene();
}

///@param xTo
///@param yTo
///@param obj
///@param spd
function CsMoveObj(xTo, yTo, obj, spd, relative)
{
	if (xDest == -1)
	{
		if (!relative)
		{
			xDest = xTo;
			yDest = yTo;
		}
		else
		{
			xDest = obj.x + xTo;
			yDest = obj.y + yTo;
		}
	}
	
	var xx = xDest;
	var yy = yDest;
	
	with (obj)
	{
		if (point_distance(x, y, xx, yy) > spd)
		{
			var dir = point_direction(x, y, xx, yy);
			var lengxx = lengthdir_x(spd, dir);
			var lengyy = lengthdir_y(spd, dir);
		
			x += lengxx;
			y += lengyy;
		}
		else
		{
			x = xx;
			y = yy;
			
			with (other)
			{
				xDest = -1;
				yDest = -1;
				CsEndScene();
			}
		}
	}
}

function CsEndScene(){
	scene++;
	create = true;
	
	//Destroy the cutscene at the end
	if (scene > array_length(cutsceneInfo) - 1)
	{
		instance_destroy();
	}
}

function CsSceneExecute(args){
	switch (array_length(args))
	{
		case 1: return script_execute(args[0]);
		
		case 2: return script_execute(args[0], args[1]);
		
		case 3: return script_execute(args[0], args[1], args[2]);
		
		case 4: return script_execute(args[0], args[1], args[2], args[3]);
		
		case 5: return script_execute(args[0], args[1], args[2], args[3], args[4]);
		
		case 6: return script_execute(args[0], args[1], args[2], args[3], args[4], args[5]);
		
		case 7: return script_execute(args[0], args[1], args[2], args[3], args[4], args[5], args[6]);
		
		case 8: return script_execute(args[0], args[1], args[2], args[3], args[4], args[5], args[6], args[7]);
		
		default: show_error("script_execute_array: argument count not supported!", 0);
		
	}
}

function CsEnd(){

}