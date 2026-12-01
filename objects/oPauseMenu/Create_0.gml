with (oGame)
{
	ApplyMusicLowPass();
}

displayWidth = DISPLAY_WIDTH * 2;
displayHeight = DISPLAY_HEIGHT * 2;

menuX = (displayWidth * 0.5);
menuY = (displayHeight * 0.5) - 60;

title = "Paused";
titleFont = fMenu;

titleLetterMaxYBuff = -(room_height * 0.1 + font_get_size(titleFont)) - 5;

acCurve = acPauseMenu;
acCurveChannel = animcurve_get_channel(acCurve, "y");

unpaused = false;
restarting = false;
pauseBackground = -1;

// Hard stuff
surface_set_target(application_surface);
surface_reset_target();
var sfcW  = surface_get_width(application_surface);
var sfcH = surface_get_height(application_surface);
var sfc = surface_create(sfcW, sfcH);
surface_set_target(sfc);
gpu_set_colorwriteenable(false, false, false, true);
draw_clear(c_black);
draw_rectangle_colour(0, 0, sfcW, sfcH, c_black, c_black, c_black, c_black, false);
gpu_set_colorwriteenable(true, true, true, false);
draw_surface(application_surface, 0, 0);
pauseBackground = sprite_create_from_surface(sfc, 0, 0, sfcW, sfcH, false, false, 0, 0);
surface_reset_target();
gpu_set_colorwriteenable(true,true,true,true);
surface_free(sfc);

menu = CreateMenu();

alpha = 0;

MenuSetPosition(menu, menuX, menuY);
MenuSetFont(menu, fMenu);
MenuSetElementsGapY(menu, 40);
MenuSetAlpha(menu, alpha);
MenuSetColors(menu, c_gray, c_white, c_white);
MenuSetElementsButtonGapX(menu, 12);
MenuSetPagesElementLabelX(menu, [0, 128, 128]);
MenuSetPagesElementInputX(menu, [0, 96, 100]);

MenuAddElement(menu, 0, "Continue", MENU_ELEMENT_TYPE.BUTTON, function()
{
	Unpause();
});
MenuAddElement(menu, 0, "Restart", MENU_ELEMENT_TYPE.BUTTON, function()
{
	// Evita uma segunda transição quando Enter e clique chegam no mesmo frame
	if (restarting)
	{
		return;
	}
	restarting = true;

	var transition = RoomTransition(rLevel);
	// Os dados só são zerados quando a tela já está coberta
	transition.OnTransition = function()
	{
		global.run.activatedCheckpoints = {};
		global.run.checkpointX = 480;
		global.run.checkpointY = 8176;
		global.run.paperCount = 0;
		global.run.collectedPaperIds = array_create(0);
		global.run.deaths = 0;
		global.restarted = true;
		oHUD.SpeedrunTimerReset();
		instance_destroy();
		global.gamePaused = false;
	}
});
MenuAddElement(menu, 0, "Options", MENU_ELEMENT_TYPE.BUTTON, function()
{
	MenuChangePage(menu, 1);
});
MenuAddElement(menu, 0, "Exit", MENU_ELEMENT_TYPE.BUTTON, function()
{
	game_end();
});

MenuAddElement(menu, 1, "Audio", MENU_ELEMENT_TYPE.BUTTON, function()
{
	MenuChangePage(menu, 2);
});
if (!IS_ON_WEB)
{
	var fullscreenToggle = MenuAddElement(menu, 1, "Fullscreen", MENU_ELEMENT_TYPE.TOGGLE, function(_value)
	{
		GameSetFullscreen(_value)
	}, window_get_fullscreen());
	MenuElementSetValueReader(fullscreenToggle, function()
	{
		return window_get_fullscreen();
	});
}
MenuAddElement(menu, 1, "Back", MENU_ELEMENT_TYPE.BUTTON, function()
{
	MenuChangePage(menu, 0);
});

MenuAddElement(menu, 2, "Master", MENU_ELEMENT_TYPE.SLIDER, function(_value)
{
	GameSetVolume("master", _value);
}, GameGetVolume("master"));
MenuAddElement(menu, 2, "Music", MENU_ELEMENT_TYPE.SLIDER, function(_value)
{
	GameSetVolume("music", _value);
}, GameGetVolume("music"));
MenuAddElement(menu, 2, "SFX", MENU_ELEMENT_TYPE.SLIDER, function(_value)
{
	GameSetVolume("sfx", _value);
}, GameGetVolume("sfx"));
MenuAddElement(menu, 2, "Back", MENU_ELEMENT_TYPE.BUTTON, function()
{
	MenuChangePage(menu, 1);
});

Unpause = function()
{
	global.gamePaused = false;
	unpaused = true;
}