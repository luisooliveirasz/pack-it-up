shader_set(shFlash);
shader_set_uniform_f(uIntensity, flash);
draw_sprite_ext(sprite_index, image_index, x, y, xScale, yScale, 0, c_white, 1);
shader_reset();

if (!saved)
{
	draw_sprite(sCheckpointArrow, 0, arrowX, arrowY);
}
