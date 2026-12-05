// Aviso do debug de imortalidade (só aparece ligado, e só rodando pela IDE)
if (debugImmortal)
{
	draw_set_font(fDialog);
	draw_text_transformed(8, 3, "IMORTAL", 0.5, 0.5, 0);
	draw_set_font(-1);
}
