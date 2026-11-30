if (flash == 0)
{
	draw_sprite_ext(sprite_index, image_index, x, y + bounceY, xScale * facing, yScale, image_angle, image_blend, image_alpha);
}
else
{
	shader_set(shFlash);
	shader_set_uniform_f(uIntensity, flash);
	draw_sprite_ext(sprite_index, image_index, x, y + bounceY, xScale * facing, yScale, image_angle, image_blend, image_alpha);
	shader_reset();
}