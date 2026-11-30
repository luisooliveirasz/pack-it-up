function CreateDust(_sprite, _x = x, _y = y)
{
	return instance_create_depth(_x, _y, depth + 1, oDust, {sprite_index: _sprite});
}