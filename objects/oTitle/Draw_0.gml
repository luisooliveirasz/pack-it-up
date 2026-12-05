// A origem do sprite fica na base. Em vez de alterar o asset, o ponto de rotação e de escala
// é trocado para o centro deslocando a posição de desenho.
var _pivotDown = sprite_get_yoffset(sprite_index) - sprite_get_height(sprite_index) * 0.5;
var _centerY = y + (global.titleAnim ? yDistance : 0);
var _angle = angle + bonusAngle;

if (pivotAtCenter || !global.titleAnim)
{
	var _distance = _pivotDown * yScale;
	draw_sprite_ext(sprite_index, image_index, x + lengthdir_x(_distance, 270 + _angle), _centerY + lengthdir_y(_distance, 270 + _angle), xScale, yScale, _angle, c_white, 1);
}
else
{
	draw_sprite_ext(sprite_index, image_index, x, _centerY + _pivotDown, xScale, yScale, _angle, c_white, 1);
}
