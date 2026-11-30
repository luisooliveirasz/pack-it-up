draw_sprite_ext(pauseBackground, 0, camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), 0.5, 0.5, 0, c_white, 1);

draw_set_alpha(0.75 * alpha);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(alpha);

draw_set_alpha(1);
draw_set_color(c_white);