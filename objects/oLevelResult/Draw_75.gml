if (draw)
{
	draw_set_font(fMenu);
	draw_set_alpha(alpha);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 - 45, "Thanks for playing! :)", 0.5, 0.5, 0);
	draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 - 15, "Time: " + result.time, 0.5, 0.5, 0);
	draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 + 15, "Deaths: " + string(result.deaths), 0.5, 0.5, 0);
	draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 + 45, "Papers delivered: " + string(result.papers), 0.5, 0.5, 0);
	draw_set_halign(-1);
	draw_set_valign(-1);
	draw_set_alpha(1);
	draw_set_font(-1);
}
