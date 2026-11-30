shader_set(shTransition);
shader_set_uniform_f(uProgress, progress);
shader_set_uniform_f(uRoomChanged, roomChanged);
draw_rectangle(0, 0, room_width, room_height, false);
shader_reset();

with (oBoss)
{
	if (draw)
	{
		draw_set_font(fMenu);
		draw_set_alpha(alpha);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 - 45, "Thanks for playing! :)", 0.5, 0.5, 0);
		draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 - 15, "Time: " + global.record, 0.5, 0.5, 0);
		draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 + 15, "Deaths: " + string(global.deathsrecord), 0.5, 0.5, 0);
		draw_text_transformed(CAMERA_WIDTH * 0.5, CAMERA_HEIGHT * 0.5 + 45, "Papers delivered: " + string(global.papersrecord), 0.5, 0.5, 0);
		draw_set_halign(-1);
		draw_set_valign(-1);
		draw_set_alpha(1);
		draw_set_font(-1);
	}
}