if (flag1)
{
	--timer1;
	if (timer1 <= 0)
	{
		var balloon1 = CreateSpeechBalloon(x + 24, y - 66, "Good, you're finally here.");
		image_speed = 1;
		animate = true;
		balloon1.onDestroy = function()
		{
			var balloon2 = CreateSpeechBalloon(x + 24, y - 66, "I needed these papers for my meeting,\nI'm glad they arrived.");
			balloon2.onDestroy = function()
			{
				var balloon3 = CreateSpeechBalloon(x + 24, y - 66, "Too bad..."); // pulo
				balloon3.onDestroy = function()
				{
					sprite_index = b;
				}
				/*
					YOU'RE 3 HOURS LATE, YOU STUPID... BRAINLESS... USELESS BOX!!!! // depois do pulo
					WHERE'S MY DAMN COFFEE? YOU KNOW I NEED MY MORNING DECAF!  // depois do pulo
					YOU ARE FIRED!!!! ------ dedo apontado
					GET OUT OF MY OFFICE!! ------ dedo apontado
				*/
			}
		}
		flag1 = false;
	}
}


if (sprite_index == b)
{
	if (image_index >= image_number - 1)
	{
		sprite_index = c;
		flag2 = true;
	}
}

if (flag2)
{
	oPlayer.sprite_index = image;
	var balloon = CreateSpeechBalloon(x - 3, y - 59, "YOU'RE 3 HOURS LATE, YOU STUPID.\nBRAINLESS... USELESS BOX!!!!");
	balloon.onDestroy = function()
	{
		var balloon1 = CreateSpeechBalloon(x - 3, y - 59, "WHERE'S MY DAMN COFFEE?\nYOU KNOW I NEED MY MORNING DECAF!");
		balloon1.onDestroy = function()
		{
			sprite_index = d;
			flag3 = true;
		}
	}
	flag2 = false;
}

if (flag3)
{
	var balloon = CreateSpeechBalloon(x - 3, y - 59, "YOU ARE FIRED!!!!");
	balloon.onDestroy = function()
	{
		var balloon1 = CreateSpeechBalloon(x - 3, y - 59, "GET OUT OF MY OFFICE!!");
		balloon1.onDestroy = function()
		{
			flag4 = true;
		}
	}
	flag3 = false;
}

if (sprite_index == d)
{
	if (image_index >= image_number - 1)
	{
		image_index = image_number - 1;
	}
}

if (flag4)
{
	if (timertimer <= 0 && !instance_exists(oTransition))
	{
		RoomTransition(oLevelController.nextRoom, 480);
		global.record = oHUD.GetSpeedrunTimer();
		global.deathsrecord = global.run.deaths;
		global.papersrecord = global.run.paperCount;
		GameRestart();
	}
	--timertimer;
	if (timertimer <= 0)
	{
		--drawTimer;
		if (drawTimer <= 0)
		{
			draw = true;
			alpha = Approach(alpha, 1, 0.05);
		}
	}
}