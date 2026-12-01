musicIntensity = 1;
started = false;

menuMusic = -1;

displayWidth = DISPLAY_WIDTH * 2;
displayHeight = DISPLAY_HEIGHT * 2;

menuX = displayWidth * 0.5;
menuY = displayHeight * 0.5 + 50;

menu = CreateMenu();

alpha = 0;
menuControl = false;

MenuSetPosition(menu, menuX, menuY);
MenuSetFont(menu, fMenu);
MenuSetElementsGapY(menu, 40);
MenuSetAlpha(menu, alpha);
MenuSetColors(menu, #FFFFFF, #409BF3, #FFFFFF);
MenuSetElementsButtonGapX(menu, 12);
MenuSetPagesElementLabelX(menu, [0, 128, 128]);
MenuSetPagesElementInputX(menu, [0, 96, 100]);

MenuAddElement(menu, 0, "Start", MENU_ELEMENT_TYPE.BUTTON, function()
{
	// Evita uma segunda transição quando Enter e clique chegam no mesmo frame
	if (started)
	{
		return;
	}
	RoomTransition(FIRST_LEVEL);
	started = true;
	menuControl = false;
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