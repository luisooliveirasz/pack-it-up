shader_set(shTransition);
shader_set_uniform_f(uProgress, progress);
shader_set_uniform_f(uRoomChanged, roomChanged);
draw_rectangle(0, 0, room_width, room_height, false);
shader_reset();