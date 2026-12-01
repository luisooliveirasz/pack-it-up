// Inherit the parent event
event_inherited();

if (global.initialCutsceneFinished && global.run.checkpointX != -1)
{
	x = global.run.checkpointX;
	y = global.run.checkpointY;
}

sprite =
{
	spawn: sPlayerSpawn,
	run: sPlayerRun,
	jumpUp: sPlayerJumpUp,
	jumpFall: sPlayerJumpFall,
	doubleJump: sPlayerDoubleJump,
	wallSlide: sPlayerWallSlide,
	death: sPlayerDeath
}

xMoveDirection = 1;
xMove = 0;

runSpeed = 2.25;
runAcceleration = 0.125;
runDeceleration = 0.4;

maxJumps = 2;
jumps = maxJumps;
maxWallJumps = 1;
wallJumps = maxWallJumps;
jumpIsDoubleJump = false;

jumpGraceTime = 8;
jumpGraceTimer = 0;
jumpSpeed = -7.9;
jumpHBoost = 0.25;
jumpRememberTime = 12;
jumpRememberTimer = 0;

wallSlideTime = 3;
wallSlideTimer = 0;
wallSlideDustInterval = 10;
wallSlideDustTimer = 0;
wallJumpForceTime = 10;
wallSlideDir = 0;
wallJumpHSpeed = runSpeed + (jumpHBoost * 2);
onWall = false;

forceMoveXTimer = 0;
forceMoveX = 0;

keyRight = false;
keyLeft = false;
keyJump = false;
keyJumpPressed = false;
onGround = false;

dead = false;
deadTime = 55;
deadTimer = 0;
deadDirection = 0;

bounceMaxAmplitude = 24;
bounceValue = 0;
bounceDecay = 0.6;
bounceXVelocity = 2.25;
bounceY = 0;
maxBounces = 1;
bounces = maxBounces;
setup = false;

flash = 0;

jumped = false;

stateMachine = new StateMachine(PLAYER_STATE.NUMBER, global.initialCutsceneFinished ? PLAYER_STATE.SPAWN : PLAYER_STATE.BOUNCE);

uIntensity = shader_get_uniform(shFlash, "uIntensity");

collidable = false;

#region st machine functions

Jump = function()
{
	jumpGraceTimer = 0;
	jumpRememberTimer = 0;
	xSpeed += jumpHBoost * xMove;
	ySpeed = jumpSpeed;
	
	xScale = 0.8;
	yScale = 1.2;
	
	--jumps;
	
	if (jumps == 0)
	{
		jumpIsDoubleJump = true;
		image_index = 0;
		PlayRandomSound(sfx_box_doublejump_01, sfx_box_doublejump_02, sfx_box_doublejump_03)
		CreateDust(vfx_doubleJump);
	}
	else
	{
		jumpIsDoubleJump = false;
		PlayRandomSound(sfx_box_jump_01, sfx_box_jump_02, sfx_box_jump_03, sfx_box_jump_04);
		if (onGround)
		{
			var dust = CreateDust(vfx_jump);
			dust.image_xscale *= facing;
		}
	}
}

GetClimbWall = function()
{
	var wall = instance_place(x + 1, y, pSolid);
	if (wall == noone)
	{
		wall = instance_place(x - 1, y, pSolid);
	}
	return wall;
}

CheckClimbState = function()
{
	if (onGround || keyJumpPressed)
	{
		return false;
	}
	
	var wall = GetClimbWall();
	return (wall != noone);
}

CheckWallJump = function()
{
	if (onGround || !keyJumpPressed || wallJumps <= 0)
	{
		return;
	}
	
	var collision = instance_place(x + 1, y, pSolid);
	if (collision != noone)
	{
		xMoveDirection = Isign(x - collision.x, -1);
		facing = xMoveDirection;
		WallJump(xMoveDirection);
	}
	
	collision = instance_place(x - 1, y, pSolid);
	if (collision != noone)
	{
		xMoveDirection = Isign(x - collision.x, 1);
		facing = xMoveDirection;
		WallJump(xMoveDirection);
	}
}

WallJump = function(_direction)
{
	jumpGraceTimer = 0;
    wallSlideTimer = wallSlideTime;
    wallBoostTimer = 0;
    if (xMove != 0)
    {
        forceMoveX = _direction;
        forceMoveXTimer = wallJumpForceTime;
    }

    xSpeed = wallJumpHSpeed * _direction;
    ySpeed = jumpSpeed;
	
	--wallJumps;
	
	xScale = 0.8;
	yScale = 1.2;
	
	jumpIsDoubleJump = false;
	
	if (_direction == 1)
	{
		var dust = CreateDust(vfx_wallJump, bbox_left, (bbox_top + bbox_bottom) * 0.5);
		dust.image_xscale *= -1;
	}
	else
	{
		CreateDust(vfx_wallJump, bbox_right, (bbox_top + bbox_bottom) * 0.5);
	}
	
	PlayRandomSound(sfx_box_jump_01, sfx_box_jump_02, sfx_box_jump_03, sfx_box_jump_04);
}

#endregion
volume = 1;
stateMachine.AddState(PLAYER_STATE.FINAL,
function()
{
	volume = max(volume - 0.05, 0);
	audio_sound_gain(oGame.gameplayMusicAsset, volume * global.gameData.audio.master * global.gameData.audio.music, 0)
	if (volume == 0)
	{
		audio_stop_sound(oGame.gameplayMusicAsset);
	}
	if (point11.x - x <= runSpeed)
	{
		if (oBoss.timer1 > 0)
		{
			oBoss.flag1 = true;
		}
		if (sprite_index != image)
		{
			sprite_index = sPlayerRun;
		}
		image_speed = 0;
		image_index = 2;
		xSpeed = Approach(xSpeed, 0, 0.1);
		ySpeed = Approach(ySpeed, 7, 0.5);
	}
	else
	{
	ySpeed = Approach(ySpeed, 7, 0.5);
	
	if (onGround)
	{
		sprite_index = sprite.run;
	}
	else
	{
	if (ySpeed < 0)
	{
		sprite_index = sprite.jumpUp;
	}
		else
		{
			sprite_index = sprite.jumpFall;
			if (image_index >= image_number - 1)
			{
				image_index = image_number - 1;
			}
		}
	}
	}
},
function()
{
	global.speedrunTimerPaused = true;

	xSpeed = runSpeed;
});

stateMachine.AddState(PLAYER_STATE.BOUNCE,
function()
{
	if (setup)
	{
		image_alpha = 1;
		if (bounceXVelocity <= 0)
		{
			if (instance_exists(oStartPoint))
			{
				global.run.checkpointX = oStartPoint.x;
				global.run.checkpointY = oStartPoint.y;
			}
			return PLAYER_STATE.SPAWN;
		}
		sprite_index = sPlayerNoFace;
		bounceValue += pi * 0.035;
		x += bounceXVelocity;
		bounceXVelocity = Approach(bounceXVelocity, 0, 0.02)
		bounceY = -(abs(sin(bounceValue))) * bounceMaxAmplitude;
	
		if (bounceMaxAmplitude > 0)
		{
			if (bounceValue >= pi)
			{
				bounceValue %= pi;
				if (bounces == 0)
				{
					bounceMaxAmplitude = 0;
					xScale = 1.2;
					yScale = 0.8;
				}
				else
				{
					--bounces;
					bounceMaxAmplitude *= bounceDecay;
					xScale = 1.2;
					yScale = 0.8;
				}
				CreateDust(vfx_puff);
			}
		}
		else
		{
			if (alarm_get(0) == -1)
			{
				alarm[0] = 10;
			}
		}
	}
	else
	{
		image_alpha = 0;
	}
});

stateMachine.AddState(PLAYER_STATE.SPAWN,
function()
{
	sprite_index = sprite.spawn;
	if (image_index >= image_number - 1)
	{
		collidable = true;
		global.initialCutsceneFinished = true;
		return PLAYER_STATE.FREE;
	}
});

stateMachine.AddState(PLAYER_STATE.FREE,
function()
{
	onWall = CheckClimbState();
	var inputH = !onWall ? xMoveDirection : 0;
	
    if (forceMoveXTimer > 0)
    {
        --forceMoveXTimer;
        moveX = forceMoveX;
    }
    else
    {
        xMove = inputH * runSpeed;
    }
	
	if (abs(xSpeed) > runSpeed && sign(xSpeed) == inputH)
	{
	    xSpeed = Approach(xSpeed, xMove, runDeceleration);
	}
	else
	{
	    xSpeed = Approach(xSpeed, xMove, runAcceleration);
	}
	
    if (wallSlideDir != 0)
    {
        wallSlideTimer = max(wallSlideTimer - 1, 0);
        wallSlideDir = 0;
    }
	
	if (jumps > 0)
	{
		jumpGraceTimer = jumpGraceTime;
	}

	if (onGround)
	{
		sprite_index = sprite.run;
		jumps = maxJumps;
		wallJumps = maxWallJumps;
		jumpIsDoubleJump = false;
	}
	else if (jumpGraceTimer > 0)
	{
		jumpGraceTimer--;
	}

	if (jumpRememberTimer > 0)
	{
		jumpRememberTimer--;
	}

	//Jump
	if (keyJumpPressed)
	{
		jumpRememberTimer = jumpRememberTime;
	}

	if (jumpRememberTimer > 0 && jumpGraceTimer > 0)
	{
		Jump();
	}
	
	// Wall jump
	if (CheckWallJump())
	{
		WallJump();
	}

	if (!onGround)
	{
		if (!CheckClimbState())
		{
			var mult = (abs(ySpeed) < 0.2 && keyJump ? 0.5 : 1.0);

			ySpeed = Approach(ySpeed, 7, 0.5 * mult);
		}
		else
		{
			ySpeed = 0.8;
			ySpeed = Approach(ySpeed, 7, 0.035);
			ySpeed = clamp(ySpeed, 0, 7);
		}
		
		if (!onWall)
		{
			if (!jumpIsDoubleJump)
			{
				if (ySpeed < 0)
				{
					sprite_index = sprite.jumpUp;
				}
				else
				{
					sprite_index = sprite.jumpFall;
					if (image_index >= image_number - 1)
					{
						image_index = image_number - 1;
					}
				}
			}
			else
			{
				sprite_index = sprite.doubleJump;
			}
			
			if (audio_is_playing(sfx_box_wallslide_01))
			{
				audio_stop_sound(sfx_box_wallslide_01);
			}
		}
		else
		{
			jumps = maxJumps;
			jumpIsDoubleJump = false;
			sprite_index = sprite.wallSlide;
			var wall = GetClimbWall();
			if (wall != noone)
			{
				facing = sign(x - wall.x);
			}
			
			if (wallSlideDustTimer <= 0)
			{
				if (facing == 1)
				{
					CreateDust(vfx_puff, bbox_left);
				}
				else
				{
					CreateDust(vfx_puff, bbox_right);
				}
				wallSlideDustTimer = wallSlideDustInterval;
			}
			else
			{
				--wallSlideDustTimer;
			}
			
			if (!global.gamePaused && !instance_exists(oPauseMenu))
			{
				if (!audio_is_playing(sfx_box_wallslide_01))
				{
					audio_play_sound(sfx_box_wallslide_01, 0, true);
				}
			}
		}
	}
	else
	{
		if (audio_is_playing(sfx_box_wallslide_01))
		{
			audio_stop_sound(sfx_box_wallslide_01);
		}
	}
});

stateMachine.AddState(PLAYER_STATE.DEAD,
function()
{
	ySpeed = Approach(ySpeed, 7, 0.35);
	image_angle += -deadDirection * 7;
	
	if (deadTimer <= 0)
	{
		room_restart();
	}
	if (deadTimer % 4 == 0)
	{
		instance_create_depth(x, y, depth - 1, oPaperParticle);
	}
	--deadTimer;
}, function()
{
	deadTimer = deadTime;
});

xCollisionCallback = function(_direction, _collision)
{
	runAcceleration = 0.25;
	xMoveDirection = Isign(x - _collision.x, xMoveDirection);
	facing = xMoveDirection;
}

yCollisionCallback = function(_direction)
{
	if (_direction == 1)
	{
		CreateDust(vfx_bonk, x, bbox_top);
		xScale = 1.2;
		yScale = 0.8;
		PlayRandomSound(sfx_character_bonk_01, sfx_character_bonk_02, sfx_character_bonk_03);
	}
}

Die = function(_by)
{
	global.restarted = false;
	sprite_index = sprite.death;
	collidable = false;
	dead = true;
	++global.run.deaths;
	stateMachine.SetState(PLAYER_STATE.DEAD);
	deadDirection = sign(x - _by.x);
	xSpeed = deadDirection * 6;
	ySpeed = -10;
	xScale = 1.3;
	yScale = 0.7;
	
	ScreenShake(10, 20);
	GameFreeze(2);
	
	var sound = choose(sfx_box_death_01, sfx_box_death_02, sfx_box_death_03);
	audio_play_sound(sound, 0, false);
	
	flash = 1;
	xScale = 1.2;
	yScale = 1.2;
	with (oHUD)
	{
		with (head)
		{
			xScale = 1.2;
			yScale = 1.2;
		}
	}
}

CollectPaper = function()
{
	++global.run.paperCount;
}