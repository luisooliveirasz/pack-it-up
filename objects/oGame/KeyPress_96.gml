// Atalho de debug: só funciona ao rodar o jogo pela IDE
if (GM_build_type == "run" && keyboard_check_pressed(ord("X")))
{
	game_restart();
}